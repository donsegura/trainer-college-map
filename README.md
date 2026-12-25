# Global Trainer College map

An interactive campus map and directory for a made-up Pokémon trainer college, with trainers from nine regions. Click a building, choose what you need, or search by trainer, region, partner Pokémon or room.

Built with HTML, CSS and SQL, plus a small script for the map and search. No framework and nothing to install.

## How it works

- `db/schema.sql`: the tables, and the views that decide what trainers may see.
- `db/data.sql`, `db/people.sql`: campus, offices, trainers and places around the world.
- `template.html`: the page's HTML, CSS and script.
- `build.py`: loads the SQL into SQLite and writes two finished pages to `docs/`.

Staff-only rows never reach the trainer page. It is built from SQL views that leave them out, so they are not in the page source either. The staff page has no login, because this is a demo with fictional data.

## Run it

```bash
python3 build.py
```

Then open `docs/index.html`. To run the browser tests, install Playwright and run `node tests/check.mjs`.

## Credits

Unofficial fan project, not affiliated with or endorsed by Nintendo, Creatures Inc., GAME FREAK or The Pokémon Company. Pokémon and its character names are their trademarks. It contains no Pokémon artwork, sprites or logos. The campus map and the badges are original pixel drawings made for this project, written as code in `build.py` and `template.html`.
