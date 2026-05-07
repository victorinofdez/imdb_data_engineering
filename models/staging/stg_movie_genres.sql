-- models/staging/stg_movie_genres.sql
{{ config(
    materialized='table',
    database='IMDB_SILVER_DB',
    schema='staging'
) }}

with source as (
    select * from {{ source('raw', 'advanced_movies_details') }}
),

movie_id_extracted as (
    select
        {{ dbt_utils.generate_surrogate_key([
            "regexp_substr(link, 'tt[0-9]+')"
        ]) }} as movie_id,
        genres
    from source
),

genres_exploded as (
    select
        movie_id,
        trim(value::varchar) as genre_name,
        index as genre_position
    from movie_id_extracted,
    lateral flatten(input => genres)
)

select
    {{ dbt_utils.generate_surrogate_key(['ge.movie_id', 'g.genre_id']) }} as movie_genre_id,
    ge.movie_id,
    g.genre_id,
    ge.genre_position

from genres_exploded ge
left join {{ ref('stg_genre') }} g 
    on ge.genre_name = g.genre_name