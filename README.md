# Spotify Audio Analytics — dbt + DuckDB

A small, production-shaped analytics engineering project that models ~30,000 Spotify
tracks into a clean star schema you can query for insight. Built with **dbt** on
**DuckDB**, so it runs end to end on your laptop with no cloud warehouse and no
credentials.

Built by **Isaac Cervantes** ([portfolio](https://ic334.github.io) · [LinkedIn](https://www.linkedin.com/in/isaac-cervantes)) to demonstrate the transformation layer of the modern data stack: sources, staging, tested models, a dimensional mart, documentation, and lineage.

---

## What this project shows

- **Sourcing** raw data with zero manual load — DuckDB reads the public CSV straight from a URL.
- **Staging** models that clean, cast, rename, and de-duplicate to one row per track.
- An **intermediate** layer that enriches records with surrogate keys and derived fields.
- A **dimensional mart** (`fct_tracks`, `dim_artists`, `dim_genres`) modeled as a star schema.
- **Data quality tests**: uniqueness, not-null, accepted values, and referential integrity.
- **Documentation** and a browsable **lineage graph** via `dbt docs`.
- A reusable **package** (`dbt_utils`) and a **seed** for genre labels.

## Architecture

```
                 read_csv_auto (public URL)
                          │
              ┌───────────▼────────────┐
   staging    │  stg_spotify__tracks    │  clean · cast · dedupe → 1 row / track
              └───────────┬────────────┘
                          │        ┌── seed_genre_labels (seed)
              ┌───────────▼────────▼───┐
 intermediate │ int_tracks__enriched   │  surrogate keys · genre label · energy tier
              └───────────┬────────────┘
                          │
      ┌───────────────────┼───────────────────┐
      ▼                   ▼                   ▼
 dim_artists          dim_genres           fct_tracks   ← star schema (marts)
 (1 / artist)         (1 / genre)          (1 / track, FKs to both dims)
```

## The data

[TidyTuesday — Spotify Songs](https://github.com/rfordatascience/tidytuesday/tree/master/data/2020/2020-01-21)
(originally sourced from the `spotifyr` package). ~30k tracks with audio features
(danceability, energy, valence, tempo, and more), popularity scores, and genre buckets.
No data is committed to this repo; DuckDB fetches it at build time.

## Run it

Requires Python 3.9+.

```bash
# 1. install
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt

# 2. pull the dbt_utils package
dbt deps

# 3. load the genre seed, build the models, run the tests
dbt seed
dbt run
dbt test

# 4. explore the models and lineage graph in your browser
dbt docs generate && dbt docs serve
```

`profiles.yml` in the repo points dbt at a local DuckDB file (`spotify.duckdb`), so
step 1 is the only setup.

## Dashboard & lineage

- **[Live dashboard](https://ic334.github.io/dbt-spotify-analytics/)** — genre audio profiles, popularity trends, energy distribution, and top artists, built from the reporting models.
- **[dbt lineage graph (DAG)](https://ic334.github.io/dbt-spotify-analytics/dag/)** — the full model lineage from source through the dashboard exposure.

Both are static and hosted on GitHub Pages out of `docs/`. To regenerate after changes:

```bash
./publish_docs.sh      # builds models, generates the DAG, refreshes dashboard data
git add -A && git commit -m "refresh docs" && git push
```

Enable it once under **Settings → Pages → Source: Deploy from a branch → main → /docs**.

## Example question it answers

`analyses/audio_features_by_genre.sql` — do "happier" (higher-valence) genres also tend
to be more danceable, and does that track with popularity? Build the project, then:

```sql
select genre_label, track_count, avg_popularity, avg_valence, avg_danceability
from main_marts.dim_genres
order by avg_popularity desc;
```

## Project layout

```
models/
  staging/       stg_spotify__tracks.sql              + tests/docs
  intermediate/  int_tracks__enriched.sql
  marts/         dim_artists · dim_genres · fct_tracks + tests/docs
    reporting/   rpt_genre_profile · rpt_artist_leaderboard ·
                 rpt_popularity_by_year · rpt_energy_by_genre  (feed the dashboard)
  _exposures.yml   dashboard exposure (shows downstream in the DAG)
macros/          audio_tier.sql
seeds/           seed_genre_labels.csv
analyses/        audio_features_by_genre.sql
docs/            published dashboard (index.html, data.js) + dag/  (GitHub Pages)
publish_docs.sh  one command to rebuild the dashboard data + DAG
```

---

*Part of my portfolio. I'm an analytics engineer (dbt, Redshift, BigQuery). After production dbt
work at Association Analytics, I was at dbt Labs and, most recently, CorralData, where I built
AI-native workflow tooling. More at [ic334.github.io](https://ic334.github.io).*
