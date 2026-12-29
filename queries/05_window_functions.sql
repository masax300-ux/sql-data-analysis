-- Window functions: RANK, ROW_NUMBER, LAG and rolling averages

-- Rank departments by attendance and by punctuality
WITH dept AS (
    SELECT e.department,
           ROUND(100.0 * AVG(a.is_attended), 1) AS attendance_rate_pct,
           ROUND(100.0 * SUM(a.is_late) / NULLIF(SUM(a.is_attended), 0), 1)
               AS late_rate_pct
    FROM attendance_records a
    JOIN employees e USING (employee_id)
    GROUP BY e.department
)
SELECT *,
       RANK() OVER (ORDER BY attendance_rate_pct DESC) AS attendance_rank,
       RANK() OVER (ORDER BY late_rate_pct ASC) AS punctuality_rank
FROM dept;

-- Each employee's latest record (ROW_NUMBER per partition)
SELECT employee_id, work_date, status
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY employee_id
                              ORDER BY work_date DESC) AS rn
    FROM attendance_records
) ranked
WHERE rn = 1;

-- Week-over-week attendance change (LAG) and 4-week rolling average
WITH weekly AS (
    SELECT DATE_TRUNC('week', work_date)::date AS week_start,
           AVG(is_attended) AS attendance_rate
    FROM attendance_records
    GROUP BY 1
)
SELECT week_start,
       ROUND(100.0 * attendance_rate, 1) AS attendance_rate_pct,
       ROUND(100.0 * (attendance_rate
           - LAG(attendance_rate) OVER (ORDER BY week_start)), 1)
           AS change_pp,
       ROUND(100.0 * AVG(attendance_rate) OVER (
           ORDER BY week_start ROWS BETWEEN 3 PRECEDING AND CURRENT ROW), 1)
           AS rolling_4w_pct
FROM weekly
ORDER BY week_start;
