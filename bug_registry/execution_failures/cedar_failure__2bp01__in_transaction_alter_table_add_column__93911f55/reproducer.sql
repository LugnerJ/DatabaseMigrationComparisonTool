-- Reproducer for cedar_failure__2bp01__in_transaction_alter_table_add_column__93911f55
-- Signature: CEDAR_FAILURE|2BP01|IN TRANSACTION: ALTER TABLE ADD COLUMN|cannot add column to table "?" because other objects depend on it
-- Reduced from V20260820_182531__.sql: 81 -> 4 statements, 248 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE departments (
    department_id SERIAL,
    department_name VARCHAR(100),
    is_active BOOLEAN,
    location_city VARCHAR(100)
);

CREATE TABLE employees (
    employee_id SERIAL,
    department_id INTEGER,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150),
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE VIEW active_employee_overview AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    e.job_title,
    e.salary,
    d.department_name,
    d.location_city
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.is_active = TRUE;

ALTER TABLE employees ADD COLUMN workspace_desk_number VARCHAR(20);
