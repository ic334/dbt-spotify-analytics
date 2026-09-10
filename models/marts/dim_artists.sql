-- One row per artist, with aggregate catalog and audio-feature stats.

with enriched as (

    select * from {{ ref('int_tracks__enriched') }}

)

select
    artist_key,
    artist_name,
    count(distinct track_id)        as track_count,
    count(distinct album_id)        as album_count,
    round(avg(popularity), 1)       as avg_popularity,
    round(avg(energy), 3)           as avg_energy,
    round(avg(danceability), 3)     as avg_danceability,
    round(avg(valence), 3)          as avg_valence
from enriched
group by 1, 2
