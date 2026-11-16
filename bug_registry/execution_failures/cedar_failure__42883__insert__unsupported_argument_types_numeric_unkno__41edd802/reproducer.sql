-- Reproducer for cedar_failure__42883__insert__unsupported_argument_types_numeric_unkno__41edd802
-- Signature: CEDAR_FAILURE|42883|INSERT|unsupported argument types (numeric(?,?), unknown) in call to to_char
-- Reduced from V20260720_161354__.sql: 35 -> 4 statements, 180 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE departments (
    dept_id SERIAL,
    dept_name VARCHAR(150),
    budget NUMERIC(15, 2),
    is_active BOOLEAN
);

CREATE TABLE employees (
    emp_id SERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    salary NUMERIC(12, 2),
    dept_id INT
);

CREATE TABLE audit_logs (
    severity VARCHAR(50),
    message TEXT
);

INSERT INTO audit_logs (severity, message)
WITH RECURSIVE DepartmentHierarchy AS (
    SELECT
        d.dept_id,
        d.dept_name,
        d.budget,
        1 AS depth,
        d.dept_name::TEXT AS path
    FROM departments d
    WHERE d.is_active = TRUE
    UNION ALL
    SELECT
        d2.dept_id,
        d2.dept_name,
        d2.budget,
        dh.depth + 1,
        dh.path || ' -> ' || d2.dept_name
    FROM departments d2
    INNER JOIN DepartmentHierarchy dh ON d2.dept_id = dh.dept_id + 1
    WHERE dh.depth < 3 AND d2.is_active = TRUE
),
SalaryOutliers AS (
    SELECT
        e.emp_id,
        e.first_name,
        e.last_name,
        e.salary,
        d.dept_name,
        AVG(e.salary) OVER (PARTITION BY e.dept_id) as avg_dept_salary,
        STDDEV(e.salary) OVER (PARTITION BY e.dept_id) as std_dept_salary
    FROM employees e
    JOIN departments d ON e.dept_id = d.dept_id
)
SELECT
    CASE
        WHEN so.salary > (so.avg_dept_salary + COALESCE(so.std_dept_salary, 0.0) * 1.5) THEN 'WARNING'
        ELSE 'INFO'
    END AS severity,
    'Employee ' || so.first_name || ' ' || so.last_name || ' in ' || so.dept_name ||
    ' has a salary of ' || TO_CHAR(so.salary, 'FM999,999.00') ||
    ' (Dept Avg: ' || TO_CHAR(so.avg_dept_salary, 'FM999,999.00') || '). Hierarchy Path: ' || COALESCE(dh.path, 'Unknown')
FROM SalaryOutliers so
LEFT JOIN DepartmentHierarchy dh ON dh.dept_name = so.dept_name;
