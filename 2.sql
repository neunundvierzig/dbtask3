SELECT
    a.actor_id,
    a.first_name,
    a.last_name,
    COUNT(*) AS comedy_films
FROM actor a
JOIN film_actor fa ON fa.actor_id = a.actor_id
JOIN film_category fc ON fc.film_id = fa.film_id
JOIN category c ON c.category_id = fc.category_id
WHERE c.name = 'Comedy'
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY comedy_films DESC
LIMIT 5;
