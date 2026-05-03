with source as (

    select *
    from {{ source('raw', 'advanced_movies_details') }}

),

exploded_companies as (

    select
        trim(
            value::string
        ) as company_name
    from source,
    lateral flatten(input => production_company)

),

distinct_companies as (

    select distinct
        company_name
    from exploded_companies
    where company_name is not null

),

final as (

    select
        row_number() over (order by company_name) as company_id,
        company_name
    from distinct_companies

)

select *
from final

-- todo es una mezcla.... de estudios, productoras, agencias, sponsors etc etc solucion: clasificar por tipo????