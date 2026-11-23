-- Reproducer for cedar_failure__42601__insert__subqueries_are_not_supported_in_the_curr__ea0da9c1
-- Signature: CEDAR_FAILURE|42601|INSERT|subqueries are not supported in the current context
-- Reduced from V20261112_153631__.sql: 51 -> 3 statements, 239 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE departments (
    id SERIAL,
    code VARCHAR(16)
);

CREATE TABLE employees (
    department_id INTEGER,
    manager_id INTEGER,
    email VARCHAR(255),
    first_name VARCHAR(80),
    last_name VARCHAR(80),
    hired_on DATE,
    salary NUMERIC(12,2),
    is_active BOOLEAN
);

INSERT INTO employees (department_id, manager_id, email, first_name, last_name, hired_on, salary, is_active)
VALUES
    ((SELECT id FROM departments WHERE code = 'ENG'), NULL, 'alice.smith@example.com', 'Alice', 'Smith', '2020-01-15', 120000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'ENG'), 1, 'bob.jones@example.com', 'Bob', 'Jones', '2021-03-01', 95000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'OPS'), NULL, 'carol.white@example.com', 'Carol', 'White', '2019-07-22', 105000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'FIN'), NULL, 'dan.brown@example.com', 'Dan', 'Brown', '2022-11-10', 88000.00, TRUE),
    ((SELECT id FROM departments WHERE code = 'HR'), NULL, 'eve.davis@example.com', 'Eve', 'Davis', '2023-05-05', 76000.00, FALSE);
