#!/usr/bin/env python3
"""Load db/*.sql into SQLite and write docs/index.html and docs/leaders.html.

Standard library only. A mistake in the SQL stops the build with an error.
"""
import sqlite3
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PAGES = {
    "trainer": ("index.html", "Find help and people on campus",
                "Offices you can walk into, trainers from nine regions you can contact, and places around the world."),
    "leader": ("leaders.html", "Gym leader and staff map",
               "Everything on the trainer map, plus offices that serve employees."),
}
REGIONS = ["Kanto", "Johto", "Hoenn", "Sinnoh", "Unova", "Kalos", "Alola", "Galar", "Paldea"]
OTHER = {"trainer": ("leaders.html", "Gym leader and staff page"), "leader": ("index.html", "Trainer page")}


def load():
    db = sqlite3.connect(":memory:")
    db.row_factory = sqlite3.Row
    for name in ("schema.sql", "data.sql", "people.sql"):
        db.executescript((ROOT / "db" / name).read_text(encoding="utf-8"))
    return db


def e(value):
    return escape(str(value), quote=True)


def words(*parts):
    """Search text. Rooms are stored both ways, so G-10 and G10 each match."""
    return e(" ".join(p + (" " + p.replace("-", "") if "-" in p else "") for p in parts if p).lower())


def rows(pairs):
    return "<dl>" + "".join(f"<div><dt>{t}</dt><dd>{d}</dd></div>" for t, d in pairs if d) + "</dl>"


def phone(number):
    return number and f'<a href="tel:{number.replace("-", "")}">{number}</a>'


def mail(address):
    return address and f'<a href="mailto:{e(address)}">{e(address)}</a>'


# Original 11 by 11 pixel badges. "service" is for everyone who works at a desk.
BADGES = {
    "service": ("#c9241e", "...........|.....#.....|...#####...|..#######..|..#######..|..#######..|..#######..|.#########.|...........|.....#.....|..........."),
    "d-arts": ("#c2326a", "...........|...#####...|..#######..|.##.##.###.|.#########.|.#.#####.#.|.#########.|.##.###....|..#####....|...###.....|..........."),
    "d-business": ("#58687a", "...........|....###....|....#.#....|.#########.|.#########.|.####.####.|...........|.#########.|.#########.|.#########.|..........."),
    "d-comm": ("#8a6a00", "...........|.#########.|.#########.|.#.##.##.#.|.#########.|.#########.|...###.....|...##......|...#.......|...........|..........."),
    "d-english": ("#5f4b8b", "...........|.####.####.|.#..#.#..#.|.####.####.|.#..#.#..#.|.####.####.|.#..#.#..#.|.####.####.|.....#.....|...........|..........."),
    "d-health": ("#a32a24", "...........|..##...##..|.####.####.|.#########.|.#########.|..#######..|...#####...|....###....|.....#.....|...........|..........."),
    "d-humanities": ("#80642c", "...........|.....#.....|...#####...|.#########.|...........|..#.#.#.#..|..#.#.#.#..|..#.#.#.#..|...........|.#########.|..........."),
    "d-math": ("#2f6fc4", "...........|.....#.....|.....#.....|...#####...|.....#.....|.....#.....|...........|...........|...#####...|...........|..........."),
    "d-science": ("#3a7d2c", "...........|...#####...|....#.#....|....#.#....|....#.#....|...#...#...|..#.....#..|..#######..|.#########.|.#########.|..........."),
}


def badge(office_id):
    color, grid = BADGES.get(office_id, BADGES["service"])
    dots = "".join(f"M{x} {y}h1v1h-1z" for y, row in enumerate(grid.split("|")) for x, dot in enumerate(row) if dot == "#")
    return (f'<svg class="badge" viewBox="-2 -2 15 15" aria-hidden="true" shape-rendering="crispEdges">'
            f'<path fill="{color}" d="M0-2h11v1h1v1h1v11h-1v1h-1v1H0v-1h-1v-1h-1V0h1v-1h1z"/><path fill="#fff" d="{dots}"/></svg>')


def person(p, building_id):
    facts = [p["room"] and f'Room {e(p["room"])}', e(p["region"]) + (f' region, with {e(p["partner"])}' if p["partner"] else " region"), mail(p["email"])]
    return (f'<li data-building="{building_id or ""}" data-text="{words(p["name"], p["title"], p["room"], p["region"], p["partner"])}">{badge(p["office_id"])}'
            f'<div><b>{e(p["name"])}</b><br>{e(p["title"])}<br>' + "<br>".join(f for f in facts if f) + "</div></li>")


def office_card(o, people, needs, names):
    if o["building_id"]:
        where = (f'<button type="button" class="place" data-go="{o["building_id"]}">{e(o["building_name"])}</button>'
                 + (f', room {e(o["room"])}' if o["room"] else ""))
    else:
        where = '<span class="tag">Location not confirmed yet</span>'
    first = [p for p in people if o["kind"] == "service" or p["is_chair"]]
    more = [p for p in people if p not in first]
    who = "".join(person(p, o["building_id"]) for p in first)
    who = f'<ul class="people">{who}</ul>' if who else ""
    if more:
        who += (f'<details><summary>{len(more)} more faculty</summary><ul class="people">'
                + "".join(person(p, o["building_id"]) for p in more) + "</ul></details>")
    chip = f'<span class="chip" style="background:{o["color"]}"></span>' if o["color"] else ""
    tag = "" if o["trainer_visible"] else '<span class="tag">Staff only</span>'
    summary = f'<p>{e(o["summary"])}</p>' if o["kind"] == "service" else ""
    text = words(o["name"], o["summary"], o["building_name"], o["room"], *(names[n] for n in needs))
    return (f'<article data-needs="{" ".join(needs)}" data-building="{o["building_id"] or ""}" data-text="{text}">'
            f'<h3>{chip}{e(o["name"])}</h3>{tag}{summary}'
            + rows([("Where", where), ("Phone", phone(o["phone"])), ("Email", mail(o["email"])), ("Hours", o["hours"] and e(o["hours"]))])
            + who + "</article>")


def campus_help_card(o, needs, names):
    """Short version of an office for the "Find help by need" part of the page."""
    where = f'<button type="button" class="place" data-go="{o["building_id"]}">{e(o["building_name"])}</button>, room {e(o["room"])}'
    return (f'<article data-needs="{" ".join(needs)}" data-text="{words(o["name"], o["summary"], *(names[n] for n in needs))}">'
            f'<h3>{e(o["name"])}</h3><p>{e(o["summary"])}</p>' + rows([("Where", where), ("Phone", phone(o["phone"]))]) + "</article>")


def community_card(c, needs, names):
    tag = "" if c["confirmed"] else '<span class="tag">Details not confirmed yet</span>'
    text = words(c["name"], c["summary"], c["town"], c["region"], *(names[n] for n in needs))
    return (f'<article data-needs="{" ".join(needs)}" data-region="{e(c["region"] or "")}" data-text="{text}"><h3>{e(c["name"])}</h3>{tag}<p>{e(c["summary"])}</p>'
            + rows([("Where", e(", ".join(t for t in (c["town"], c["region"]) if t))), ("Phone", phone(c["phone"])), ("Welcomes", c["welcomes"] and e(c["welcomes"]))])
            + "</article>")


def rect(x, y, w, h, cls="", fill=""):
    return (f'<rect x="{x}" y="{y}" width="{w}" height="{h}"' + (f' class="{cls}"' if cls else "")
            + (f' fill="{fill}"' if fill else "") + "/>")


def building_svg(b, count):
    """A front-on house: stepped roof, wall, windows, door, and a sign under it."""
    x, y, w, h = b["x"], b["y"], b["w"], b["h"]
    roof = 28
    out = [rect(x + 4, y + h, w, 4, "shade"), rect(x, y + roof, w, h - roof, "wall")]
    for wy in range(y + roof + 5, y + h - 12, 16):
        middle = wy + 16 < y + h - 12     # upper floors get a window where the door would be
        out += [rect(wx, wy, 9, 8, "glass") for wx in range(x + 8, x + w - 12, 16)
                if middle or abs(wx + 4 - (x + w / 2)) > 14]
    out += [rect(x + 8, y, w - 16, 4, fill=b["roof"]), rect(x + 4, y + 4, w - 8, 4, fill=b["roof"]),
            rect(x - 4, y + 8, w + 8, roof - 8, fill=b["roof"]), rect(x - 4, y + 15, w + 8, 2, "tile"),
            rect(x - 4, y + roof - 4, w + 8, 4, "eave"), rect(x + w / 2 - 6, y + h - 14, 12, 14, "door")]
    sign = max(len(b["label"]) * 7.6 + 12, 44)
    cx = x + w / 2
    out.append(f'<rect class="sign" x="{cx - sign / 2:.1f}" y="{y + h + 4}" width="{sign:.1f}" height="19"/>'
               f'<text x="{cx}" y="{y + h + 18.5}">{e(b["label"])}</text>'
               f'<g class="pin" transform="translate({cx} {y + 4})"><path d="M0 0L-7-10V-18L-4-22H4L7-18V-10Z"/><circle cy="-14" r="3"/></g>')
    noun = "listing" if count == 1 else "listings"
    return (f'<g class="building" tabindex="0" role="button" aria-pressed="false" data-building="{b["id"]}" data-far="{b["far"]}" '
            f'data-name="{e(b["name"])}" aria-label="{e(b["name"])}, {count} {noun}">' + "".join(out) + "</g>")


def build():
    db = load()
    template = (ROOT / "template.html").read_text(encoding="utf-8")
    needs = db.execute("SELECT * FROM needs ORDER BY sort").fetchall()
    names = {n["id"]: n["name"] for n in needs}

    def linked(table, column, key):
        return [r[0] for r in db.execute(f"SELECT need_id FROM {table} WHERE {column} = ?", (key,))]

    community = "".join(community_card(c, linked("community_needs", "community_id", c["id"]), names)
                        for c in db.execute("SELECT * FROM public_community ORDER BY confirmed DESC, name"))
    for audience, (filename, title, intro) in PAGES.items():
        cards, counts, campus_help = {"service": [], "department": []}, {}, []
        for o in db.execute(f"SELECT o.*, b.name AS building_name FROM {audience}_offices o "
                            "LEFT JOIN buildings b ON b.id = o.building_id ORDER BY o.name"):
            people = db.execute(f"SELECT * FROM {audience}_people WHERE office_id = ? ORDER BY id", (o["id"],)).fetchall()
            office_needs = linked("office_needs", "office_id", o["id"])
            cards[o["kind"]].append(office_card(o, people, office_needs, names))
            if office_needs:
                campus_help.append(campus_help_card(o, office_needs, names))
            counts[o["building_id"]] = counts.get(o["building_id"], 0) + 1
        link, label = OTHER[audience]
        page = template
        for key, value in {
            "TITLE": e(title), "INTRO": e(intro), "OTHER": f'<a href="{link}">{label}</a>',
            "NEEDS": "".join(f'<button type="button" id="need-{n["id"]}" data-need="{n["id"]}" aria-pressed="false">{e(n["name"])}</button>' for n in needs),
            "REGIONS": "".join(f'<button type="button" data-region="{r}" aria-pressed="false">{r}</button>' for r in REGIONS),
            "BUILDINGS": "".join(f'<li><button type="button" class="place" data-go="{b["id"]}">{e(b["name"])}</button></li>'
                                 for b in db.execute("SELECT * FROM buildings ORDER BY name") if counts.get(b["id"])),
            "CAMPUS_HELP": "".join(campus_help),
            "MAP": "".join(building_svg(b, counts.get(b["id"], 0)) for b in db.execute("SELECT * FROM buildings ORDER BY y")),
            "OFFICES": "".join(cards["service"]), "DEPARTMENTS": "".join(cards["department"]), "COMMUNITY": community,
        }.items():
            page = page.replace("{{" + key + "}}", value)
        out = ROOT / "docs" / filename
        out.parent.mkdir(exist_ok=True)
        out.write_text(page, encoding="utf-8")
        print(f"{filename}: {len(cards['service'])} offices, {len(cards['department'])} departments")




if __name__ == "__main__":
    build()
