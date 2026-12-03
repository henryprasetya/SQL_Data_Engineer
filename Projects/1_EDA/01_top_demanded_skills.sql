-- TOP 10 DEMAND SKILLS FOR DATA ENGINEER
SELECT 
    sd.skills,
    COUNT(jpf.job_id) AS most_demand_skill
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND job_work_from_home = TRUE
GROUP BY 
    sd.skills
ORDER BY 
    most_demand_skill DESC
LIMIT 10;

/*
Hasil query most demand skill
┌────────────┬───────────────────┐
│   skills   │ most_demand_skill │
│  varchar   │       int64       │
├────────────┼───────────────────┤
│ sql        │             29221 │
│ python     │             28776 │
│ aws        │             17823 │
│ azure      │             14143 │
│ spark      │             12799 │
│ airflow    │              9996 │
│ snowflake  │              8639 │
│ databricks │              8183 │
│ java       │              7267 │
│ gcp        │              6446 │
└────────────┴───────────────────┘