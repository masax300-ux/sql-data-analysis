-- HAVING filters groups after aggregation (unlike WHERE, which filters rows)

-- Employees late at least 10 times in the period
SELECT employee_id,
       SUM(is_late) AS late_days,
       ROUND(AVG(late_minutes) FILTER (WHERE is_late = 1), 1) AS avg_late_minutes
FROM attendance_records
GROUP BY employee_id
HAVING SUM(is_late) >= 10
ORDER BY late_days DESC;

-- Departments whose absence rate is above 4%
SELECT e.department,
       ROUND(100.0 * AVG(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END), 2)
           AS absence_rate_pct
FROM attendance_records a
JOIN employees e USING (employee_id)
GROUP BY e.department
HAVING AVG(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) > 0.04
ORDER BY absence_rate_pct DESC;
