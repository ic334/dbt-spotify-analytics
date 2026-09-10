-- One row per high-level genre bucket, with aggregate stats.

with enriched as (

    select * from {{ ref('int_tracks__enriched') }}

)

select
    genre_key,
    genre,
    max(genre_label)            as genre_label,
    count(distinct track_id)    as track_count,
    count(distinct artist_key)  as artist_count,
    round(avg(popularity), 1)   as avg_popularity,
    round(avg(valence), 3)      as avg_valence,
    round(avg(danceability), 3) as avg_danceability,
    round(avg(tempo), 1)        as avg_tempo
from enriched
group by 1, 2
