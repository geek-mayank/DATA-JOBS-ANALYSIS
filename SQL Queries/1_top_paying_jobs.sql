SELECT
  j.job_id,
  j.job_title,
  j.job_location,
  j.job_schedule_type,
  j.salary_year_avg,
  j.job_posted_date,
  c.name as company_name
from
  job_postings_fact j
LEFT JOIN 
  company_dim c on j.company_id = c.company_id
WHERE
  j.job_title_short = 'Data Analyst' and 
  j.job_location = 'Anywhere' AND
  j.salary_year_avg is not NULL
ORDER BY
  j.salary_year_avg DESC
LIMIT 10
