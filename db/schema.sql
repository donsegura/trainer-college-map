-- Tables, and the views that decide what each page may read.
PRAGMA foreign_keys = ON;

CREATE TABLE needs (id TEXT PRIMARY KEY, name TEXT NOT NULL, sort INTEGER NOT NULL);

CREATE TABLE buildings (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  label TEXT NOT NULL,          -- short name on the map sign
  x INTEGER NOT NULL, y INTEGER NOT NULL, w INTEGER NOT NULL, h INTEGER NOT NULL,
  roof TEXT NOT NULL,           -- roof color
  far INTEGER NOT NULL CHECK (far IN (0, 1)) -- 1 = only on the zoomed-out map
);

CREATE TABLE offices (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  kind TEXT NOT NULL CHECK (kind IN ('service', 'department')),
  summary TEXT NOT NULL,
  building_id TEXT REFERENCES buildings(id),   -- NULL = location unknown
  room TEXT, phone TEXT, email TEXT, hours TEXT,
  color TEXT,                   -- departments only
  trainer_visible INTEGER NOT NULL CHECK (trainer_visible IN (0, 1))
);

CREATE TABLE people (
  id INTEGER PRIMARY KEY,
  office_id TEXT NOT NULL REFERENCES offices(id),
  name TEXT NOT NULL, title TEXT NOT NULL,
  region TEXT NOT NULL,
  partner TEXT,                 -- the Pokémon they work with
  room TEXT, email TEXT,
  is_chair INTEGER NOT NULL DEFAULT 0 CHECK (is_chair IN (0, 1)),
  trainer_visible INTEGER NOT NULL DEFAULT 1 CHECK (trainer_visible IN (0, 1))
);

CREATE TABLE office_needs (
  office_id TEXT NOT NULL REFERENCES offices(id),
  need_id TEXT NOT NULL REFERENCES needs(id),
  PRIMARY KEY (office_id, need_id)
);

CREATE TABLE community (        -- places off campus
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL, summary TEXT NOT NULL,
  town TEXT, region TEXT, phone TEXT, welcomes TEXT,
  confirmed INTEGER NOT NULL CHECK (confirmed IN (0, 1)),
  published INTEGER NOT NULL CHECK (published IN (0, 1))
);

CREATE TABLE community_needs (
  community_id TEXT NOT NULL REFERENCES community(id),
  need_id TEXT NOT NULL REFERENCES needs(id),
  PRIMARY KEY (community_id, need_id)
);

-- The trainer page reads ONLY the trainer_* and public_community views, so a
-- staff-only row is never written into that file. Hiding it with CSS would
-- leave it readable in the page source.
CREATE VIEW trainer_offices AS SELECT * FROM offices WHERE trainer_visible = 1;
CREATE VIEW trainer_people AS
  SELECT p.* FROM people p JOIN trainer_offices o ON o.id = p.office_id
  WHERE p.trainer_visible = 1;
CREATE VIEW leader_offices AS SELECT * FROM offices;
CREATE VIEW leader_people AS SELECT * FROM people;
CREATE VIEW public_community AS SELECT * FROM community WHERE published = 1;
