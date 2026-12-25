# Global Trainer College map

An interactive campus map and directory for a made-up Pokémon trainer college, with trainers from nine regions. Click a building or search to see its offices and people. Below the map, a separate section finds help by need and region.

**[Open the live site](https://donsegura.github.io/trainer-college-map/)**

By Jamil ([donsegura](https://github.com/donsegura)). This is the portfolio version of the Campus Resource Hub, my fellowship project at Raritan Valley Community College. The hub helps students find offices, faculty and community help in one place. This version swaps the real people and contacts for fictional ones.

[PROJECT.md](PROJECT.md) has the reason for the project, why it looks like this, and a full record of how it was made.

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
