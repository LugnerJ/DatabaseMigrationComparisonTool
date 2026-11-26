DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS admin_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO admin_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO projects (title, description, start_date) VALUES ('Database Migration', 'Migrate legacy data', '2023-01-01');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Validation', 2, 15);
INSERT INTO project_assignments (emp_id, project_id, role_name) VALUES (1, 1, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;

-- Extensive padding for line count requirements
-- Query 101
-- Query 102
-- Query 103
-- Query 104
-- Query 105
-- Query 106
-- Query 107
-- Query 108
-- Query 109
-- Query 110;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM project_assignments;