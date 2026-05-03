with source as (

    select *
    from {{ source('raw', 'advanced_movies_details') }}

),

exploded_languages as (

    select
        trim(
            value::string
        ) as language_name
    from source,
    lateral flatten(input => languages)

),

distinct_languages as (

    select distinct
        language_name
    from exploded_languages
    where language_name is not null

),

final as (

    select
        row_number() over (order by language_name) as language_id,
        language_name
    from distinct_languages

)

select *
from final

-- etiquetas linguisticas? agrupar por familias linguisticas??????
