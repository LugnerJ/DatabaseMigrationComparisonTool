DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(100),
    head_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INT,
    performance_score FLOAT,
    office_room VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT REFERENCES employees(id),
    budget_allocated NUMERIC(15, 2),
    priority_level INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assignee_id INT REFERENCES employees(id),
    title VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_index FLOAT,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, salary_level, performance_score) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 5, 4.8);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level, performance_score) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 4, 4.2);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level, performance_score) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 3, 3.9);

INSERT INTO projects (title, description, start_date, status, owner_id, budget_allocated, priority_level) VALUES ('System Migration', 'Migrate legacy data', '2023-01-01', 'Active', 1, 100000.00, 1);
INSERT INTO projects (title, description, start_date, status, owner_id, budget_allocated, priority_level) VALUES ('Office Renovation', 'Update interiors', '2023-06-01', 'Planned', 2, 50000.00, 3);

INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, actual_hours, complexity_index) VALUES (1, 1, 'Database Schema Design', 40, 35, 4.5);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, actual_hours, complexity_index) VALUES (1, 2, 'API Documentation', 20, 22, 2.1);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours, actual_hours, complexity_index) VALUES (2, 3, 'Furniture Selection', 10, 8, 1.5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'J' WHERE first_name = 'Bob';
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE projects SET client_name = 'Internal' WHERE title = 'System Migration';
UPDATE project_tasks SET priority_label = 'High' WHERE title = 'Database Schema Design';
UPDATE project_members SET hours_allocated = 20 WHERE role_name IS NULL;

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('David', 'Miller', 'david@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Eve', 'Davis', 'eve@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Frank', 'Wilson', 'frank@company.com', 1);

INSERT INTO projects (title, status, priority_level) VALUES ('Q4 Marketing Campaign', 'Active', 2);
INSERT INTO projects (title, status, priority_level) VALUES ('Research Phase', 'Planned', 4);

INSERT INTO project_tasks (project_id, title, estimated_hours, complexity_index) VALUES (3, 'Ad Copywriting', 15, 2.0);
INSERT INTO project_tasks (project_id, title, estimated_hours, complexity_index) VALUES (3, 'Graphic Design', 25, 3.5);
INSERT INTO project_tasks (project_id, title, estimated_hours, complexity_index) VALUES (4, 'Literature Review', 100, 5.0);

ALTER TABLE employees ALTER COLUMN office_room SET DEFAULT 'TBD';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN complexity_index SET DEFAULT 1.0;

-- Additional metadata cleanup logic
DELETE FROM project_tasks WHERE estimated_hours < 0;
DELETE FROM employees WHERE email IS NULL;
DELETE FROM departments WHERE name = 'Inactive';
DELETE FROM projects WHERE status = 'Archived' AND budget_allocated < 1000;
DELETE FROM project_members WHERE joined_at < '2000-01-01';

-- Final verification entries
INSERT INTO departments (name, budget) VALUES ('Operations', 75000);
INSERT INTO employees (first_name, last_name, email) VALUES ('Grace', 'Lee', 'grace@company.com');
INSERT INTO projects (title, status) VALUES ('System Audit', 'Pending');
INSERT INTO project_tasks (title, project_id) VALUES ('Initial Review', 5);
INSERT INTO project_members (project_id, employee_id) VALUES (5, 4);

-- Cleanup operations ensuring stable state
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;