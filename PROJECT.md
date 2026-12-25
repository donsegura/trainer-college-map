# About this project

By Jamil ([donsegura](https://github.com/donsegura)).

## Why it exists

I'm a student at Raritan Valley Community College (RVCC) in New Jersey, and a fellow with its Department of Institutional Engagement (DOIE) and Service Learning. My fellowship project is the **Campus Resource Hub**, a working title for an interactive map and resource list.

The problem it addresses: a student who needs help often has to go from person to person to find the right office. The hub puts the answers in one place. It connects students with offices and faculty on campus, and with organizations nearby for needs that range from clothing to shelter.

In my project overview I wrote that it is important to me because everyone should have accessibility and be comfortable.

**This repository is the portfolio version of that work.** The real hub lists real people, phone numbers and community organizations. I wanted to show the design and the code without putting those details in a demo, so I rebuilt it around a made-up Pokémon school, Global Trainer College. It is not an official RVCC page.

## Why it looks like this

- **The map comes first.** Clicking a building shows its offices and the people in them. That is the part I found most useful, so it sits at the top.
- **Needs and regions have their own section below.** Someone who needs a meal or a place to stay may not care which building it is in. Keeping the two apart is easier to follow. Regions stand in for the counties in the real hub.
- **Seven needs.** The real hub has housing, food, clothing, financial help, mental health, interpersonal violence and sexual health. This version has seven lighter ones that suit a game world.
- **Two pages.** Trainers see only the offices they can visit and the people they can contact. Staff get a second page with everything. The real hub works the same way for students and employees.
- **Nine Pokémon regions.** I first had one region, then widened it to all nine. Where a trainer has a known job or interest, their role follows it: Burgh, a painter, teaches painting, and Lenora, who runs a museum, teaches archaeology.
- **Badges instead of characters.** An earlier version used Pokémon artwork, which is copyrighted. Fan art has the same problem, plus the artist's own rights. For this public copy I chose original pixel badges, one for each department and one for people who work at a desk. The marker on the map is a plain pin for the same reason.
- **Pixel-art campus in red, white and black.** The buildings are drawn from squares, like an early Pokémon game. The real hub uses the college's own colors.
- **Readable by everyone.** The map works with a keyboard, there are light and dark versions, and the page fits a phone.

## What is in it

- 13 buildings, 24 offices open to trainers, 4 for staff only, and 8 departments.
- 142 trainers and staff. 139 of them appear on the trainer page.
- 15 places around the world, sorted by need and region. A 16th is kept in the database as unpublished, to show that the page leaves it out.
- Every phone number uses the range reserved for fiction (555-01xx), and every email ends in `.example`, so none of them reach a real person.

## How it was made

| When | What happened |
| --- | --- |
| Fall 2026 | Fellowship starts. I set the goal, the needs and the plan with my supervisors, and began collecting resources with campus staff. |
| December 25, 2026 | First version of the real hub, then the first Pokémon version, with one region. |
| December 25, 2026 | Widened to nine regions and matched to the real hub's offices and departments. |
| December 25, 2026 | Public copy made without character art. |
| December 25, 2026 | Layout changed so the map comes first and help by need is separate. |

**Who did what.** I set the purpose, chose the theme, the scale, the art and the layout, and gave feedback between versions. Claude, an AI assistant, wrote the first version of the code and the fictional text, drew the map, and ran the tests, from my direction. The commits credit us both.

From here we share the coding. Each task is an [issue on GitHub](https://github.com/donsegura/trainer-college-map/issues): I write the ones assigned to me, Claude takes the harder ones, and Claude reviews my changes before they go live.

## How the code works

1. `db/schema.sql` defines the tables: needs, buildings, offices, people and places. It also defines views, which are saved searches that decide what each page may read.
2. `db/data.sql` and `db/people.sql` hold the content. Changing a person or an office means editing one line here.
3. `build.py` loads the SQL into SQLite, a small database that comes with Python. It turns each row into HTML and draws the buildings from their position and size in the database.
4. `template.html` is the page itself: the HTML, the CSS and a short script. The script runs the map and the help section as two separate parts, so using one never changes the other.
5. The finished pages go into `docs/`. They are plain files, so any web host can serve them, with no server or database running.

**Keeping staff details private.** The trainer page reads only from views that leave out staff-only rows. Those rows are never written into the file, so they can't be found in the page source either. The staff page has no login here, because everything in it is fictional.

**Tests.** `tests/check.mjs` opens the pages in a real browser. It checks that the map fits the first screen, buildings and filters show the right results, search finds people by name, room and region, keyboard control works, nothing is too wide for a phone, and no staff-only detail is on the trainer page. GitHub runs it on every change.

## Limits and next steps

- The pages change only when someone edits the SQL and runs `build.py`. A form for editing would help people who don't write code.
- A real staff page would need a login.
- The real hub is still in progress, with early spring 2027 as its target.

## Credits

Unofficial fan project, not affiliated with or endorsed by Nintendo, Creatures Inc., GAME FREAK or The Pokémon Company. Pokémon and its character names are their trademarks. All drawings are original, and no Pokémon artwork, sprites or logos are used.
