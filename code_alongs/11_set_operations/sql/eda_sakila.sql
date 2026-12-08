DESC;

FROM
    actor
LIMIT
    5;

-- bridge table or junction table
FROM
    film_actor
LIMIT
    5;

FROM
    film
LIMIT
    2;

FROM
    film_category
LIMIT
    2;

FROM
    category
LIMIT
    6;

-- 16
SELECT
    COUNT(*)
FROM
    category;

-- 1000 films
SELECT
    COUNT(*),
    COUNT(DISTINCT title)
FROM
    film;

DESC TABLE film;


SELECT
    first_name,
    last_name
FROM customer  
WHERE first_name ILIKE 'd%' AND last_name ILIKE '%t';


-- MORE EDAs 
-- uppgift gör mer EDA 
-- 1. Hur många customers finns det? Lista några customers 
SELECT
    COUNT(*)
FROM
    customer;

-- 599
SELECT
    COUNT(DISTINCT (first_name, last_name))
FROM
    customer;

-- 599
-- 2. Hur många staff finns? Lista alla staffs
SELECT
    COUNT(DISTINCT staff_id)
FROM
    staff;

SELECT
    first_name,
    last_name
FROM
    staff;

SELECT
    *
FROM
    staff;

-- 3. Hur många affärer finns? Lista alla affärer
SELECT
    COUNT(store_id)
FROM
    store;

FROM
    store;

SELECT
    store.store_id,
    address.address
FROM
    store
    JOIN address ON store.address_id = address.address_id;

-- 4. Kika på barnfilmer som är billiga att hyra
SELECT
    *
FROM
    film_list
WHERE
    category = 'Children'
ORDER BY
    price;

SELECT DISTINCT (rating, rental_rate) FROM film ORDER BY rating;


SELECT
    *
FROM
    film
WHERE
    rating = 'G' AND rental_rate = 0.99;

-- 5. Hitta längsta filmer och kortaste filmer 


-- 6. Statistik på rental_rate -> minsta, medel, median, max 



-- gör mer EDA själv