SELECT
    release_year,
    COUNT(*) AS films_per_year,
    SUM(COUNT(*)) OVER (
        ORDER BY release_year
    ) AS cumulative_total
FROM film
GROUP BY release_year
ORDER BY release_year;
