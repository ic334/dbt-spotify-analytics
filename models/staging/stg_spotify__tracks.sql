-- Cleans and de-duplicates the raw Spotify Songs dataset.
-- DuckDB reads the CSV directly from the public TidyTuesday GitHub mirror,
-- so there is nothing to download or load by hand.

with source as (

    select *
    from read_csv_auto(
        'https://raw.githubusercontent.com/rfordatascience/tidytuesday/master/data/2020/2020-01-21/spotify_songs.csv',
        header = true,
        sample_size = -1
    )

),

renamed as (

    select
        track_id,
        trim(track_name)                              as track_name,
        trim(track_artist)                            as artist_name,
        cast(track_popularity as integer)             as popularity,
        track_album_id                                as album_id,
        trim(track_album_name)                        as album_name,
        try_cast(track_album_release_date as date)    as album_release_date,
        lower(trim(playlist_genre))                   as genre,
        lower(trim(playlist_subgenre))                as subgenre,
        cast(danceability as double)                  as danceability,
        cast(energy as double)                        as energy,
        cast(key as integer)                          as musical_key,
        cast(loudness as double)                      as loudness,
        cast(mode as integer)                         as mode,
        cast(speechiness as double)                   as speechiness,
        cast(acousticness as double)                  as acousticness,
        cast(instrumentalness as double)              as instrumentalness,
        cast(liveness as double)                      as liveness,
        cast(valence as double)                       as valence,
        cast(tempo as double)                         as tempo,
        cast(duration_ms as integer)                  as duration_ms,
        round(duration_ms / 60000.0, 2)               as duration_min
    from source
    where track_id is not null

),

-- The raw data lists the same track once per playlist it appears on.
-- Keep one row per track_id (the most popular appearance).
deduped as (

    select
        *,
        row_number() over (
            partition by track_id
            order by popularity desc
        ) as _row_num
    from renamed

)

select * exclude (_row_num)
from deduped
where _row_num = 1
