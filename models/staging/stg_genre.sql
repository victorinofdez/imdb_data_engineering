 -- models/staging/stg_genre.sql
{{ config(
    materialized='view',
    database='IMDB_SILVER_DB',
    schema='staging'
) }}

select
    {{ dbt_utils.generate_surrogate_key(['genre_name']) }} as genre_id,
    genre_name,
    base_genre
from {{ ref('genre_mapping') }}