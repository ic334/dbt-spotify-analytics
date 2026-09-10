-- Fact table at track grain: audio features + popularity + dimension keys.
-- Joins to dim_artists (artist_key) and dim_genres (genre_key).

with enriched as (

    select * from {{ ref('int_tracks__enriched') }}

)

select
    track_id,
    track_name,
    album_name,
    artist_key,
    genre_key,
    genre_label,
    subgenre,
    release_year,
    popularity,
    energy,
    energy_tier,
    danceability,
    valence,
    tempo,
    acousticness,
    instrumentalness,
    speechiness,
    liveness,
    loudness,
    duration_min
from enriched
