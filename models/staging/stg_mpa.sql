with 

source as (

    select * from {{ source('raw', 'imdb_movies') }}

),

all_mpa as (

    select  distinct
        mpa as mpa_name
    from source
    where mpa is not null

),

final as (
    select 
        row_number() over (order by mpa_name) as genre_id,
        mpa_name
    from all_mpa
)

select * from final

-- problema que tengo una remezcla de sistemas de clasificación de edades, no un único estándar.
-- solucion posibla hacer una nueva tabla estandarizando por familias...