SELECT
    sd.skills,
    COUNT(jpf.job_id) AS total_count_demand_skill,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_year_salary
FROM
    job_postings_fact as jpf
INNER JOIN skills_job_dim as sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    job_title_short = 'Data Engineer'
    AND job_work_from_home = TRUE
GROUP BY
    sd.skills
HAVING
    COUNT(jpf.job_id) > 100
ORDER BY
    median_year_salary DESC
LIMIT 20;

/* Hasil Query median salary berdasarkan skill data engineer
┌────────────┬──────────────────────────┬────────────────────┐
│   skills   │ total_count_demand_skill │ median_year_salary │
│  varchar   │          int64           │       double       │
├────────────┼──────────────────────────┼────────────────────┤
│ rust       │                      232 │           210000.0 │
│ terraform  │                     3248 │           184000.0 │
│ golang     │                      912 │           184000.0 │
│ spring     │                      364 │           175500.0 │
│ neo4j      │                      277 │           170000.0 │
│ gdpr       │                      582 │           169616.0 │
│ zoom       │                      127 │           168438.0 │
│ graphql    │                      445 │           167500.0 │
│ mongo      │                      265 │           162250.0 │
│ fastapi    │                      204 │           157500.0 │
│ bitbucket  │                      478 │           155000.0 │
│ django     │                      265 │           155000.0 │
│ crystal    │                      129 │           154224.0 │
│ atlassian  │                      249 │           151500.0 │
│ c          │                      444 │           151500.0 │
│ typescript │                      388 │           151000.0 │
│ kubernetes │                     4202 │           150500.0 │
│ node       │                      179 │           150000.0 │
│ css        │                      262 │           150000.0 │
│ ruby       │                      736 │           150000.0 │
└────────────┴──────────────────────────┴────────────────────┘
*/