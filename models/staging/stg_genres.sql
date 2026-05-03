with source as (

    select *
    from {{ source('raw', 'advanced_movies_details') }}

),

exploded_genres as (

    select
        trim(
            value::string
        ) as genre_name
    from source,
    lateral flatten(input => genres)

),

distinct_genres as (

    select distinct
        genre_name
    from exploded_genres
    where genre_name is not null

),

final as (

    select
        row_number() over (order by genre_name) as genre_id,
        genre_name
    from distinct_genres

)

select *
from final

-- problema que tengo que hay mezcla de generos y subgeneros por ejemplo folk horror pertenece a el cine horror...