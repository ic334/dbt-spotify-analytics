#!/usr/bin/env python3
"""
Reads the built dbt marts from the DuckDB file and writes dashboard/data.js,
which the dashboard loads directly (no server or fetch needed).

Run from the repo root AFTER `dbt run`:

    python docs/build_dashboard_data.py            # uses ./spotify.duckdb
    python docs/build_dashboard_data.py path.duckdb

Requires only the `duckdb` Python package (pip install duckdb).
"""
import duckdb, json, math, sys, pathlib
from decimal import Decimal

DB = sys.argv[1] if len(sys.argv) > 1 else "spotify.duckdb"
OUT = pathlib.Path(__file__).parent / "data.js"

con = duckdb.connect(DB, read_only=True)


def schema_of(table):
    r = con.execute(
        "select table_schema from information_schema.tables where table_name = ? "
        "order by (table_schema = 'main') desc limit 1",
        [table],
    ).fetchone()
    return r[0] if r else "main"


def query(table, cols="*", extra=""):
    s = schema_of(table)
    cur = con.execute(f'select {cols} from "{s}"."{table}" {extra}')
    names = [d[0] for d in cur.description]
    return [dict(zip(names, row)) for row in cur.fetchall()]


def clean(o):
    if isinstance(o, dict):
        return {k: clean(v) for k, v in o.items()}
    if isinstance(o, list):
        return [clean(x) for x in o]
    if isinstance(o, Decimal):
        return float(o)
    if isinstance(o, float) and math.isnan(o):
        return None
    return o


data = {
    "_sample": False,
    "genre_profile": query("rpt_genre_profile"),
    "artist_leaderboard": query("rpt_artist_leaderboard", extra="order by avg_popularity desc limit 15"),
    "popularity_by_year": query("rpt_popularity_by_year"),
    "energy_by_genre": query("rpt_energy_by_genre"),
    "scatter": query("fct_tracks", cols="genre_label, danceability, valence", extra="using sample 500 rows"),
}

OUT.write_text("window.DASHBOARD_DATA = " + json.dumps(clean(data), indent=2) + ";\n")
print(f"Wrote {OUT}")
print(f"  genres: {len(data['genre_profile'])} | years: {len(data['popularity_by_year'])} "
      f"| artists: {len(data['artist_leaderboard'])} | scatter pts: {len(data['scatter'])}")
