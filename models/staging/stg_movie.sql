{{ config(materialized='view') }}

with source as (
    select * from {{ source('raw', 'imdb_movies') }}
),

extracted as (
    select
        *,
        regexp_substr(movie_link, 'tt[0-9]+') as movie_id
    from source
),

renamed as (
    select
        {{ dbt_utils.generate_surrogate_key(['movie_id']) }}    as movie_id,
        {{ dbt_utils.generate_surrogate_key(['mpa']) }}         as mpa_id,
        regexp_replace(title, '^[0-9]+\\.\\s+', '')             as title,
        description::varchar                                    as description,
        year::int                                               as release_year,
        {{ parse_duration_min('duration') }}                    as duration_min,
        rating::float                                           as imdb_rating,
        {{ parse_votes('votes') }}                              as total_votes,
        meta_score::int                                         as meta_score,
        movie_link::varchar                                     as imdb_url
    from extracted

)

select * from renamed