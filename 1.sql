WITH film_rentals AS (
    SELECT
        f.release_year,
        f.film_id,
        f.title,
        COUNT(r.rental_id) AS rentals_count
    FROM film f
    JOIN inventory i ON i.film_id = f.film_id
    JOIN rental r ON r.inventory_id = i.inventory_id
    GROUP BY f.release_year, f.film_id, f.title
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY release_year
               ORDER BY rentals_count DESC
           ) AS rn
    FROM film_rentals
)
SELECT
    release_year,
    title,
    rentals_count
FROM ranked
WHERE rn = 1
ORDER BY release_year;
