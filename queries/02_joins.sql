-- Joins: employees (dimension) with attendance_records (fact)

-- Attendance rate per department
SELECT e.department,
       COUNT(*) AS records,
       ROUND(100.0 * AVG(a.is_attended), 1) AS attendance_rate_pct
FROM attendance_records a
INNER JOIN employees e ON e.employee_id = a.employee_id
GROUP BY e.department
ORDER BY attendance_rate_pct DESC;

-- Every employee, including anyone with no attendance rows (LEFT JOIN)
SELECT e.employee_id, e.employee_name, e.department,
       COUNT(a.work_date) AS attendance_rows,
       COALESCE(SUM(a.is_late), 0) AS late_days
FROM employees e
LEFT JOIN attendance_records a ON a.employee_id = e.employee_id
GROUP BY e.employee_id, e.employee_name, e.department
ORDER BY late_days DESC;
