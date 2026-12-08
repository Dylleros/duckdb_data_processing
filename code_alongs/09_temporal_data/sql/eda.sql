FROM staging.schedules;

SELECT
    train_id,
    route,
    platform,
    status,
    passengers
FROM
    staging.schedules
WHERE
    status = 'On Time';