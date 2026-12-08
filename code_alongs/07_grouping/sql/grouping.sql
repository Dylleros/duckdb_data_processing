SELECT
    food,
    SUM(number_searches) AS total_search
FROM
    cleaned_food
GROUP BY
    food
ORDER BY
    food;


SELECT
    year,
    SUM(number_searches) AS total_search
FROM cleaned_food
GROUP BY year
ORDER BY year;



SELECT
    year,
    SUM(number_searches) AS total_search
FROM cleaned_food
GROUP BY year
HAVING total_search < 350_000
ORDER BY year;



SELECT
    year,
    food,
    SUM(number_searches) AS total_search
FROM cleaned_food
GROUP BY year, food
HAVING food IN ('sushi', 'beer')
ORDER BY year, food;