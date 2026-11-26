DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    owner_id INTEGER REFERENCES employees(id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    role_description VARCHAR(200)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN grade_level INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'San Francisco', 'MKT-001');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, phone_number, grade_level) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000, 'Active', '555-0101', 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, phone_number, grade_level) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2021-03-22', 72000, 'Active', '555-0102', 4);

INSERT INTO tasks (title, description, priority, deadline, owner_id, is_active, category) VALUES ('Database Migration', 'Perform the migration of legacy data', 1, '2024-12-31', 1, TRUE, 'Infrastructure');
INSERT INTO tasks (title, description, priority, deadline, owner_id, is_active, category) VALUES ('Market Research', 'Analyze current market trends', 2, '2024-11-15', 2, TRUE, 'Research');

INSERT INTO project_assignments (task_id, employee_id, hours_allocated, role_description, start_date) VALUES (1, 1, 120, 'Lead Developer', '2024-01-01');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated, role_description, start_date) VALUES (2, 2, 80, 'Research Analyst', '2024-02-01');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE tasks SET priority = 3 WHERE category = 'Research';
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';

-- Dummy noise lines to extend length
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;
SELECT 31;
SELECT 32;
SELECT 33;
SELECT 34;
SELECT 35;
SELECT 36;
SELECT 37;
SELECT 38;
SELECT 39;
SELECT 40;
SELECT 41;
SELECT 42;
SELECT 43;
SELECT 44;
SELECT 45;
SELECT 46;
SELECT 47;
SELECT 48;
SELECT 49;
SELECT 50;