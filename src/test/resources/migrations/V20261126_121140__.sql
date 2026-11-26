DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY REFERENCES employees(id),
    ssn_hash VARCHAR(512),
    emergency_contact VARCHAR(255),
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, office_location, budget, internal_code) VALUES ('Sales', 'Building B', 250000.00, 'SAL-001');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob.jones@company.com', 2, '2021-03-22');
INSERT INTO projects (project_name, status, manager_id) VALUES ('Migration Project', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, priority, complexity_score) VALUES (1, 'Schema Design', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, complexity_score) VALUES (1, 'Data Migration', 2, 8);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial design complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Waiting for review');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100.00);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Project Manager', 50.00);
UPDATE departments SET budget = 600000.00 WHERE internal_code = 'ENG-001';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice.smith@company.com';
UPDATE projects SET estimated_hours = 120 WHERE project_name = 'Migration Project';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Schema Design';
UPDATE task_comments SET is_pinned = TRUE WHERE comment_text LIKE 'Initial%';
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie.b@company.com', 1, '2023-05-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Dana', 'White', 'dana.w@company.com', 2, '2022-11-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 3, 'DevOps Engineer', 80.00);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 4, 'Sales Liaison', 20.00);
INSERT INTO employee_details (employee_id, bio) VALUES (1, 'Senior Developer with 10 years experience.');
INSERT INTO employee_details (employee_id, bio) VALUES (2, 'Specialist in B2B sales.');
INSERT INTO employee_details (employee_id, bio) VALUES (3, 'Infrastructure expert.');
INSERT INTO employee_details (employee_id, bio) VALUES (4, 'Client relationship manager.');