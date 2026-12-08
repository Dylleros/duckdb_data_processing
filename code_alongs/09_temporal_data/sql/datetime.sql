desc staging.holidays;

SELECT
    date,
    date + INTERVAL 5 DAYS AS add_5_days,
    date + INTERVAL 1 MONTHS AS add_1_month,
    date - INTERVAL 2 YEARS AS sub_2_years,
    "Holiday Name (Swedish)"
FROM
    staging.holidays;

SELECT
 *,
 TODAY() AS today,
 DATE_DIFF('day', date, today) AS days_since
FROM staging.holidays;

-- date -> str 
SELECT
    date,
    strftime(date, '%d/%m/%Y') AS format1,
    strftime(date, '%Y/%m/%d') AS format2,
    strftime(date, '%-d %b %Y') AS format3,
FROM staging.holidays;

-- str -> date
SELECT 
    christmas,
    TYPEOF(christmas),
    strptime(christmas, '%-y-%m/%d')::DATE AS christmas_date,
    YEAR(christmas_date),
    MONTH(christmas_date),
    DAY(christmas_date),
    WEEK(christmas_date),
    WEEKDAY(christmas_date),
    DATE_DIFF('day', TODAY(), christmas_date ) AS days_to_christmas
FROM 
(SELECT '26-12/24' AS christmas);