-- Example insight query (run with `dbt compile` then execute the compiled SQL,
-- or paste into a DuckDB session). Not materialized.
--
-- Question: which genres are both "happy" (high valence) and danceable,
-- and does that line up with popularity?

select
    genre_label,
    track_count,
    avg_popularity,
    avg_valence,
    avg_danceability,
    avg_tempo
from {{ ref('dim_genres') }}
order by avg_popularity desc
