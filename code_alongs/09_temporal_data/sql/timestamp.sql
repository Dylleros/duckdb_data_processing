FROM
    staging.schedules;

SELECT
    scheduled_arrival,
    actual_arrival,
    delay_minutes,
    DATE_DIFF('minute', scheduled_arrival, actual_arrival) AS check_delay_data,
    AGE(actual_arrival, scheduled_arrival),
FROM
    staging.schedules;