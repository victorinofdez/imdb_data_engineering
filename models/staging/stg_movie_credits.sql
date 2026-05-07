SELECT 
    genres[0] as first_genre,
    COUNT(*) as frequency,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) as percentage,
    ROUND(SUM(COUNT(*)) OVER (ORDER BY COUNT(*) DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) * 100.0 / SUM(COUNT(*)) OVER(), 2) as cumulative_pct
FROM {{ source('raw', 'advanced_movies_details') }}
WHERE array_size(genres) >= 1
GROUP BY first_genre
ORDER BY frequency DESC