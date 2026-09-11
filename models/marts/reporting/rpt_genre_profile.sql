-- Average audio profile and popularity per genre. Feeds the dashboard's
-- genre bar chart and audio-feature comparison.

with tracks as (

    select * from {{ ref('fct_tracks') }}

)

select
    genre_label,
    count(*)                        as track_count,
    count(distinct artist_key)      as artist_count,
    round(avg(popularity), 1)       as avg_popularity,
    round(avg(danceability), 3)     as avg_danceability,
    round(avg(energy), 3)           as avg_energy,
    round(avg(valence), 3)          as avg_valence,
    round(avg(acousticness), 3)     as avg_acousticness,
    round(avg(tempo), 1)            as avg_tempo
from tracks
group by 1
order by avg_popularity desc
