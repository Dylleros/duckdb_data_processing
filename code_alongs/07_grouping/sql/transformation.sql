CREATE TABLE IF NOT EXISTS cleaned_food AS (
    SELECT
        id AS food,
        week_id,
        week_id[:4] AS YEAR,
        split_part(week_id, '-', 2) AS week,
        value AS number_searches
    FROM
        food
);