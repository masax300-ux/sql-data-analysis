-- Filtering and aggregation over synthetic attendance data (PostgreSQL)

-- Records per status
SELECT status, COUNT(*) AS records
FROM attendance_records
GROUP BY status
ORDER BY records DESC;

-- Absences in a single month
SELECT employee_id, COUNT(*) AS absent_days
FROM attendance_records
WHERE status = 'Absent'
  AND work_date >= DATE '2026-02-01'
  AND work_date <  DATE '2026-03-01'
GROUP BY employee_id
ORDER BY absent_days DESC;

-- Average worked hours for attended records only
SELECT ROUND(AVG(worked_hours), 2) AS avg_worked_hours,
       ROUND(SUM(overtime_hours), 1) AS total_overtime_hours
FROM attendance_records
WHERE is_attended = 1;
