WITH counts AS (
    SELECT
        a.actor_id,
        a.first_name,
        a.last_name,
        COUNT(*) FILTER (WHERE c.name = 'Action') AS action_count,
        COUNT(*) FILTER (WHERE c.name = 'Drama') AS drama_count
    FROM actor a
    JOIN film_actor fa ON fa.actor_id = a.actor_id
    JOIN film_category fc ON fc.film_id = fa.film_id
    JOIN category c ON c.category_id = fc.category_id
    GROUP BY a.actor_id, a.first_name, a.last_name
)
SELECT
    actor_id,
    first_name,
    last_name,
    action_count,
    drama_count
FROM counts
WHERE action_count > drama_count;
