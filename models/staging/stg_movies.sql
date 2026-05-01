with source as (
    select * from {{ source('raw', 'imdb_movies') }}
),

renamed as (
    select
        regexp_substr(movie_link, 'tt[0-9]+') as movie_id,
        regexp_replace(title, '^[0-9]+\\.\\s+', '')::varchar as title,
        year::int as release_year,
        
        -- casteo tiempo a min
        case 
            when duration like '%h%m%' then 
                (regexp_substr(duration, '(\\d+)h', 1, 1, 'e')::int * 60) + 
                 regexp_substr(duration, '(\\d+)m', 1, 1, 'e')::int
            when duration like '%h' then 
                regexp_substr(duration, '(\\d+)h', 1, 1, 'e')::int * 60
            when duration like '%m' then 
                regexp_substr(duration, '(\\d+)m', 1, 1, 'e')::int
            else null
        end as duration_minutes,

        mpa::varchar as mpa_rating,
        rating::float as imdb_rating,
        replace(replace(votes, 'K', '000'), ',', '')::int as total_votes,
        meta_score::int as meta_score,
        description::varchar as description,
        movie_link::varchar as imdb_url,
        _ingested_at as ingested_at,
        _source_file as source_file
    from source
)

select * from renamed