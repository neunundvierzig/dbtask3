WITH film_rentals AS (
    SELECT
        c.name AS category,
        f.film_id,
        f.title,
        COUNT(r.rental_id) AS rentals_count
    FROM category c
    JOIN film_category fc ON fc.category_id = c.category_id
    JOIN film f ON f.film_id = fc.film_id
    JOIN inventory i ON i.film_id = f.film_id
    JOIN rental r ON r.inventory_id = i.inventory_id
    GROUP BY c.name, f.film_id, f.title
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY category
               ORDER BY rentals_count DESC
           ) AS rn
    FROM film_rentals
)
SELECT
    category,
    title,
    rentals_count
FROM ranked
WHERE rn <= 3
ORDER BY category, rentals_count DESC;
