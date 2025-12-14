WITH monthly_rentals AS (
    SELECT
        DATE_TRUNC('month', r.rental_date) AS month,
        COUNT(*) AS total_rentals,
        COUNT(*) FILTER (
            WHERE c.name = 'Animation'
        ) AS animation_rentals
    FROM rental r
    JOIN inventory i ON i.inventory_id = r.inventory_id
    JOIN film_category fc ON fc.film_id = i.film_id
    JOIN category c ON c.category_id = fc.category_id
    GROUP BY DATE_TRUNC('month', r.rental_date)
)
SELECT
    month,
    total_rentals,
    animation_rentals,
    ROUND(
        animation_rentals * 100.0 / total_rentals,
        2
    ) AS animation_percentage
FROM monthly_rentals
ORDER BY month;
