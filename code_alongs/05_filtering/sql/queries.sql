desc;

FROM data_jobs;


SELECT
  job_title,
  (10.2 * salary_usd) / 12 AS salary_sek_month,
  experience_level
FROM
  data_jobs
ORDER BY
  salary_usd DESC;


  SELECT
  job_title,
  (10.2 * salary_usd) / 12 AS salary_sek_month
FROM
  data_jobs
WHERE
  experience_level = 'EN'
ORDER BY
  salary_sek_month DESC;


  SELECT
  job_title,
  ROUND(10.2 * salary_usd / 12 ) AS salary_sek_month
FROM
  data_jobs
WHERE
  experience_level = 'EN'
  AND salary_sek_month > 40000
  AND regexp_matches(job_title, 'AI')
ORDER BY
  salary_sek_month ASC;


  SELECT DISTINCT experience_level
FROM data_jobs


SELECT 
  experience_level,
  CASE 
    WHEN experience_level = 'EN' THEN 'Entry'
    WHEN experience_level = 'SE' THEN 'Senior'
    WHEN experience_level = 'MI' THEN 'Mid'
    WHEN experience_level = 'EX' THEN 'Expert'
  END AS experience_level_details
FROM
  data_jobs;


  SELECT 
  experience_level,
  ROUND(AVG(salary_usd), -3) AS avg_salary_usd
FROM data_jobs
GROUP BY
   experience_level


   SELECT 
  COUNT(*) AS number_rows,
  ROUND(AVG(salary_usd), 3) AS avg_salary_usd
FROM data_jobs
WHERE 
  experience_level = 'EN';


  SELECT
  *
FROM
  data_jobs
WHERE
  experience_level = 'EN'
  AND company_location = 'Sweden'
  AND company_size = 'S';


  SELECT
  job_title,
  ROUND(salary_usd*10.2/12, -3) AS montly_salary_sek
  FROM data_jobs
WHERE montly_salary_sek > 80_000
ORDER BY montly_salary_sek ASC;


SELECT 
  COUNT(*) AS total_jobs,
  COUNT(*) FILTER (WHERE remote_ratio = 100) AS remote_jobs,
  ROUND(remote_jobs/total_jobs*100,1) AS percent_remote
FROM data_jobs;


UPDATE  data_jobs
SET 
  experience_level = CASE 
    WHEN experience_level = 'EN' THEN 'Entry'
    WHEN experience_level = 'SE' THEN 'Senior'
    WHEN experience_level = 'MI' THEN 'Mid'
    WHEN experience_level = 'EX' THEN 'Expert'
  END;