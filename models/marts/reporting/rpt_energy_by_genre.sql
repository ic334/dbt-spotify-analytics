-- Count of tracks by genre and energy tier. Feeds the dashboard's
-- stacked energy-distribution chart.

with tracks as (

    select * from {{ ref('fct_tracks') }}

)

select
    genre_label,
    energy_tier,
    count(*) as track_count
from tracks
group by 1, 2
order by genre_label, energy_tier
