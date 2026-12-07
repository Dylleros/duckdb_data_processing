-- 1. Vilka skådisar har spelat vilka filmer och vilka genrer?
SELECT 
    a.first_name,
    a.last_name,
    f.title,
    f.release_year,
    c.name
FROM actor a
LEFT JOIN film_actor fa ON fa.actor_id = a.actor_id
LEFT JOIN film f ON f.film_id = fa.film_id 
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c ON c.category_id = fc.category_id
;



--- freq count
SELECT 
    c.name,
    COUNT(*) AS occurences
FROM actor a
LEFT JOIN film_actor fa ON fa.actor_id = a.actor_id
LEFT JOIN film f ON f.film_id = fa.film_id 
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c ON c.category_id = fc.category_id
GROUP BY c.name
ORDER BY occurences DESC
;


-- 2. Personalen 
-- a) vart bor dem? (address, stad och land)
-- b) vilken affär jobbar personalen på?
SELECT
    s.first_name,
    s.last_name,
    a.address,
    c.city,
    cy.country,
    s.store_id
    
FROM staff s
LEFT JOIN address a ON a.address_id = s.address_id
LEFT JOIN city c ON c.city_id = a.city_id
LEFT JOIN country cy ON  cy.country_id = c.country_id
;


-- 3. Kunder som betalar mest
SELECT
  c.first_name,
  c.last_name,
  c.customer_id,
  ROUND(SUM(p.amount), 1) AS total_spend

FROM customer c
LEFT JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY SUM(p.amount) desc LIMIT 50
;