-- Most popular artists with a meaningful catalog (>= 5 tracks in the dataset).
-- Feeds the dashboard's top-artists chart.

with artists as (

    select * from {{ ref('dim_artists') }}

)

select
    artist_name,
    track_count,
    avg_popularity,
    avg_energy,
    avg_danceability,
    avg_valence
from artists
where track_count >= 5
order by avg_popularity desc
limit 25
