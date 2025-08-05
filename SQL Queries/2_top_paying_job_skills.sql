with top_paying_jobs as (
    SELECT
      j.job_id,
      j.job_title,
      j.salary_year_avg,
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
)

SELECT
  top_paying_jobs.*,
  skills
from 
  top_paying_jobs
INNER JOIN
  skills_job_dim on top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN
  skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
