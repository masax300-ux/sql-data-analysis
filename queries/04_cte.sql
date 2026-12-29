-- CTEs: name each step so the logic reads top to bottom

WITH weekly AS (
    SELECT DATE_TRUNC('week', work_date)::date AS week_start,
           COUNT(*) AS records,
           AVG(is_attended) AS attendance_rate,
           SUM(is_late) AS late_records
    FROM attendance_records
    GROUP BY 1
),
flagged AS (
    SELECT *,
           CASE WHEN attendance_rate < 0.90 THEN 'below target'
                ELSE 'on target' END AS week_flag
    FROM weekly
)
SELECT week_start, records,
       ROUND(100.0 * attendance_rate, 1) AS attendance_rate_pct,
       late_records, week_flag
FROM flagged
ORDER BY week_start;
