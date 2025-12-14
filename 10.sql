WITH rating_category AS (
    SELECT
        f.rating,
        c.name AS category,
        COUNT(*) AS films_count
    FROM film f
    JOIN film_category fc ON fc.film_id = f.film_id
    JOIN category c ON c.category_id = fc.category_id
    GROUP BY f.rating, c.name
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY rating
               ORDER BY films_count DESC
           ) AS rn
    FROM rating_category
),
totals AS (
    SELECT
        rating,
        COUNT(*) AS total_films
    FROM film
    GROUP BY rating
)
SELECT
    t.rating,
    t.total_films,
    r.category,
    r.films_count
FROM totals t
JOIN ranked r ON r.rating = t.rating
WHERE r.rn <= 3
ORDER BY t.rating, r.films_count DESC;
