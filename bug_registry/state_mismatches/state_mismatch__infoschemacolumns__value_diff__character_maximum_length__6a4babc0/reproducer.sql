-- Reproducer for state_mismatch__infoschemacolumns__value_diff__character_maximum_length__6a4babc0
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|character_maximum_length
-- Reduced from V20260720_163911__.sql: 51 -> 6 statements, 213 oracle runs
-- Postgres runs every statement cleanly

-- Create Table: departments
CREATE TABLE departments (
    department_id SERIAL,
    department_name VARCHAR(150)
);

-- Create Table: employees
CREATE TABLE employees (
    employee_id SERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    job_title VARCHAR(100),
    department_id INTEGER
);

-- Create Table: projects
CREATE TABLE projects (
    project_id SERIAL,
    project_name VARCHAR(200)
);

-- Create Table: employee_projects (composite link connection)
CREATE TABLE employee_projects (
    employee_id INTEGER,
    project_id INTEGER
);

-- Create Table: timesheets
CREATE TABLE timesheets (
    employee_id INTEGER,
    project_id INTEGER,
    hours_worked NUMERIC(4, 2)
);

-- Complex Reporting View 1: Employee performance and project timeline aggregation status
CREATE VIEW v_employee_project_summary AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.job_title,
    d.department_name,
    COUNT(DISTINCT ep.project_id) AS total_projects,
    COALESCE(SUM(t.hours_worked), 0.00) AS total_hours_worked,
    ROUND(COALESCE(AVG(t.hours_worked), 0.00), 2) AS average_hours_per_entry,
    MAX(p.project_name) AS latest_active_project,
    CASE
        WHEN COUNT(DISTINCT ep.project_id) = 0 THEN 'Bench'
        WHEN COUNT(DISTINCT ep.project_id) BETWEEN 1 AND 2 THEN 'Standard'
        ELSE 'Highly Allocated'
    END AS allocation_status,
    DENSE_RANK() OVER (PARTITION BY e.department_id ORDER BY COALESCE(SUM(t.hours_worked), 0) DESC) AS dept_hours_rank
FROM
    employees e
LEFT JOIN
    departments d ON e.department_id = d.department_id
LEFT JOIN
    employee_projects ep ON e.employee_id = ep.employee_id
LEFT JOIN
    projects p ON ep.project_id = p.project_id
LEFT JOIN
    timesheets t ON e.employee_id = t.employee_id AND p.project_id = t.project_id
GROUP BY
    e.employee_id, e.first_name, e.last_name, e.job_title, d.department_name, e.department_id;
