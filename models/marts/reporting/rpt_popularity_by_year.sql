-- Track volume and average popularity / mood by album release year.
-- Feeds the dashboard's trend line.

with tracks as (

    select * from {{ ref('fct_tracks') }}

)

select
    release_year,
    count(*)                    as track_count,
    round(avg(popularity), 1)   as avg_popularity,
    round(avg(energy), 3)       as avg_energy,
    round(avg(valence), 3)      as avg_valence
from tracks
where release_year is not null
  and release_year between 1960 and 2021
group by 1
order by release_year
