SELECT
    first_name,
    last_name,
    'customer' AS type
FROM
    customer -- 599
UNION
SELECT
    first_name AS fname,
    last_name,
    'actor'
FROM 
    actor; -- 200
-- total: 798

SELECT
    first_name,
    last_name,
    'customer' AS type
FROM
    customer -- 599
UNION ALL
SELECT
    first_name AS fname,
    last_name,
    'actor'
FROM 
    actor; -- 200
-- total: 799



-- find what is in common in both actor and customer tables
SELECT
    first_name,
    last_name,
FROM
    customer -- 599
INTERSECT
SELECT
    first_name AS fname,
    last_name,
FROM 
    actor; -- 200

-- Investigate if JENNIFER DAVIS is in both tables
SELECT
    first_name,
    last_name,
    'customer' AS type
FROM
    customer
WHERE first_name ILIKE 'J%R' AND last_name ILIKE 'D%S'
UNION
SELECT
    first_name,
    last_name,
    'actor' AS type
FROM
    actor
WHERE first_name ILIKE 'J%R' AND last_name ILIKE 'D%S'
;