-- Reproducer for state_mismatch__infoschemacolumns__value_diff__is_updatable__3cf512df
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|is_updatable
-- Reduced from V20260929_123751__.sql: 46 -> 2 statements, 226 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees (
    id SERIAL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(50),
    hire_date DATE,
    department_id INT,
    position_id INT,
    status VARCHAR(20)
);

CREATE VIEW employee_public_info AS 
SELECT 
    id, 
    first_name, 
    last_name, 
    email, 
    phone, 
    hire_date, 
    department_id, 
    position_id, 
    status 
FROM employees;
