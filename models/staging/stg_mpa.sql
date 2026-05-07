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
        {{ dbt_utils.generate_surrogate_key(['mpa_name']) }} as mpa_id,
        mpa_name
    from all_mpa
)

select * from final
