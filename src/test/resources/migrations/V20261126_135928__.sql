DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS admin_user;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);

ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;

ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER REFERENCES employees(id);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

INSERT INTO departments (id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO departments (id, name, budget, location) VALUES (3, 'Human Resources', 150000.00, 'Building C');
INSERT INTO departments (id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments (id, name, budget, location) VALUES (5, 'Legal', 100000.00, 'Building E');

INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 1, 'John', 'Doe', 'john.doe@example.com', 80000, '2020-01-15');
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@example.com', 85000, '2019-03-22');
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 2, 'Alice', 'Brown', 'alice.brown@example.com', 70000, '2021-05-10');
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 3, 'Bob', 'Davis', 'bob.davis@example.com', 65000, '2018-07-30');
INSERT INTO employees (id, department_id, first_name, last_name, email, salary, hire_date) VALUES (5, 4, 'Charlie', 'Wilson', 'charlie.wilson@example.com', 75000, '2022-02-12');

INSERT INTO projects (id, title, start_date, end_date, status, priority_level) VALUES (1, 'System Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (id, title, start_date, end_date, status, priority_level) VALUES (2, 'Brand Redesign', '2023-02-01', '2023-06-01', 'Pending', 2);
INSERT INTO projects (id, title, start_date, end_date, status, priority_level) VALUES (3, 'Employee Portal', '2023-03-01', '2023-09-01', 'Active', 3);
INSERT INTO projects (id, title, start_date, end_date, status, priority_level) VALUES (4, 'Market Expansion', '2023-04-01', '2024-04-01', 'Active', 1);
INSERT INTO projects (id, title, start_date, end_date, status, priority_level) VALUES (5, 'Compliance Audit', '2023-05-01', '2023-08-01', 'Completed', 2);

INSERT INTO tasks (id, project_id, assigned_to, description, is_completed, estimated_hours) VALUES (1, 1, 1, 'Database Schema update', FALSE, 40);
INSERT INTO tasks (id, project_id, assigned_to, description, is_completed, estimated_hours) VALUES (2, 1, 2, 'API integration', FALSE, 60);
INSERT INTO tasks (id, project_id, assigned_to, description, is_completed, estimated_hours) VALUES (3, 2, 3, 'Design assets creation', TRUE, 120);
INSERT INTO tasks (id, project_id, assigned_to, description, is_completed, estimated_hours) VALUES (4, 3, 4, 'User feedback analysis', FALSE, 20);
INSERT INTO tasks (id, project_id, assigned_to, description, is_completed, estimated_hours) VALUES (5, 5, 5, 'Legal doc compilation', TRUE, 80);

INSERT INTO project_assignments (id, employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 1, 'Lead Dev', 100);
INSERT INTO project_assignments (id, employee_id, project_id, role_name, hours_allocated) VALUES (2, 2, 1, 'Backend Dev', 120);
INSERT INTO project_assignments (id, employee_id, project_id, role_name, hours_allocated) VALUES (3, 3, 2, 'Designer', 150);
INSERT INTO project_assignments (id, employee_id, project_id, role_name, hours_allocated) VALUES (4, 4, 3, 'Analyst', 50);
INSERT INTO project_assignments (id, employee_id, project_id, role_name, hours_allocated) VALUES (5, 5, 5, 'Consultant', 30);

ALTER TABLE departments ADD COLUMN internal_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);

UPDATE employees SET preferred_language = 'English' WHERE id = 1;
UPDATE employees SET preferred_language = 'English' WHERE id = 2;
UPDATE employees SET preferred_language = 'English' WHERE id = 3;
UPDATE employees SET preferred_language = 'Spanish' WHERE id = 4;
UPDATE employees SET preferred_language = 'English' WHERE id = 5;

UPDATE projects SET is_confidential = FALSE WHERE id = 1;
UPDATE projects SET is_confidential = TRUE WHERE id = 2;
UPDATE projects SET is_confidential = FALSE WHERE id = 3;
UPDATE projects SET is_confidential = TRUE WHERE id = 4;
UPDATE projects SET is_confidential = FALSE WHERE id = 5;

UPDATE tasks SET complexity_score = 5 WHERE id = 1;
UPDATE tasks SET complexity_score = 8 WHERE id = 2;
UPDATE tasks SET complexity_score = 3 WHERE id = 3;
UPDATE tasks SET complexity_score = 4 WHERE id = 4;
UPDATE tasks SET complexity_score = 7 WHERE id = 5;

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM departments;
SELECT * FROM project_assignments;