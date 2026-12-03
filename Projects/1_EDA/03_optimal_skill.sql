SELECT
    sd.skills,
    -- COUNT(jpf.job_id) AS total_count_demand_skill (total kolom, termasuk ada kolom null di kolom salary year avg tetep dihitung)
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_year_salary,
    COUNT(jpf.salary_year_avg) AS total_demand_count, -- kolom null tidak terhitung
    MEDIAN(jpf.salary_year_avg) * COUNT(jpf.salary_year_avg) AS optimal_skills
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


-- PAKAI FUNCTIN LN AGAR JARAK BESAR DAN KECIL TIDAK TERLALU JAUH
SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_year_salary,
    COUNT(jpf.*) AS demand_count,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*))) / 1_000_000, 2) AS optimal_score_skills
FROM
    job_postings_fact as jpf
INNER JOIN skills_job_dim as sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
HAVING
    COUNT(jpf.*) > 100
ORDER BY
    optimal_score_skills DESC
LIMIT 20;

/* 
┌────────────┬────────────────────┬──────────────┬─────────────────┬──────────────────────┐
│   skills   │ median_year_salary │ demand_count │ ln_demand_count │ optimal_score_skills │
│  varchar   │       double       │    int64     │     double      │        double        │
├────────────┼────────────────────┼──────────────┼─────────────────┼──────────────────────┤
│ terraform  │           184000.0 │          193 │             5.3 │                 0.97 │
│ python     │           135000.0 │         1133 │             7.0 │                 0.95 │
│ sql        │           130000.0 │         1128 │             7.0 │                 0.91 │
│ aws        │           137320.0 │          783 │             6.7 │                 0.91 │
│ airflow    │           150000.0 │          386 │             6.0 │                 0.89 │
│ spark      │           140000.0 │          503 │             6.2 │                 0.87 │
│ kafka      │           145000.0 │          292 │             5.7 │                 0.82 │
│ snowflake  │           135500.0 │          438 │             6.1 │                 0.82 │
│ azure      │           128000.0 │          475 │             6.2 │                 0.79 │
│ java       │           135000.0 │          303 │             5.7 │                 0.77 │
│ scala      │           137290.0 │          247 │             5.5 │                 0.76 │
│ git        │           140000.0 │          208 │             5.3 │                 0.75 │
│ kubernetes │           150500.0 │          147 │             5.0 │                 0.75 │
│ databricks │           132750.0 │          266 │             5.6 │                 0.74 │
│ redshift   │           130000.0 │          274 │             5.6 │                 0.73 │
│ gcp        │           136000.0 │          196 │             5.3 │                 0.72 │
│ hadoop     │           135000.0 │          198 │             5.3 │                 0.71 │
│ nosql      │           134415.0 │          193 │             5.3 │                 0.71 │
│ pyspark    │           140000.0 │          152 │             5.0 │                  0.7 │
│ mongodb    │           135750.0 │          136 │             4.9 │                 0.67 │
└────────────┴────────────────────┴──────────────┴─────────────────┴──────────────────────┘
*/