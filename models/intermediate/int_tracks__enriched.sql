-- Enriches cleaned tracks with dimension keys, a friendly genre label,
-- a release year, and a derived energy tier used by the marts.

with tracks as (

    select * from {{ ref('stg_spotify__tracks') }}

),

labels as (

    select * from {{ ref('seed_genre_labels') }}

),

enriched as (

    select
        t.*,
        {{ dbt_utils.generate_surrogate_key(['t.artist_name']) }} as artist_key,
        {{ dbt_utils.generate_surrogate_key(['t.genre']) }}       as genre_key,
        coalesce(
            l.genre_label,
            concat(upper(left(t.genre, 1)), substr(t.genre, 2))
        )                                                         as genre_label,
        case
            when t.album_release_date is not null
            then extract(year from t.album_release_date)
        end                                                       as release_year,
        {{ audio_tier('t.energy') }}                              as energy_tier,
        {{ audio_tier('t.danceability') }}                        as danceability_tier,
        {{ audio_tier('t.valence') }}                             as valence_tier
    from tracks t
    left join labels l on t.genre = l.genre

)

select * from enriched
