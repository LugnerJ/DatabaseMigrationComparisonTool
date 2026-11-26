DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS contact_info;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE contact_info (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employee_records(id),
    email VARCHAR(255),
    phone_number VARCHAR(50),
    address_line_1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    title VARCHAR(255),
    start_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_records(id),
    role_description VARCHAR(200)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    changed_by VARCHAR(100),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_app;
GRANT SELECT, INSERT, UPDATE ON contact_info TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employee_records TO read_only_user;
GRANT SELECT ON contact_info TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Finance', 'Building E', 400000.00);

INSERT INTO employee_records (first_name, last_name, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 1, '2020-01-15', 95000);
INSERT INTO employee_records (first_name, last_name, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 1, '2021-03-22', 88000);
INSERT INTO employee_records (first_name, last_name, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 2, '2019-11-05', 75000);
INSERT INTO employee_records (first_name, last_name, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 3, '2022-06-10', 82000);
INSERT INTO employee_records (first_name, last_name, department_id, hire_date, salary) VALUES ('Edward', 'Norton', 4, '2023-01-20', 70000);

INSERT INTO projects (project_code, title, start_date, status) VALUES ('PRJ001', 'Cloud Migration', '2023-09-01', 'In Progress');
INSERT INTO projects (project_code, title, start_date, status) VALUES ('PRJ002', 'Website Redesign', '2023-10-15', 'Planning');
INSERT INTO projects (project_code, title, start_date, status) VALUES ('PRJ003', 'Mobile App Launch', '2023-11-01', 'Completed');

INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'Database Schema Setup', 1, '2023-09-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (1, 'API Documentation', 2, '2023-09-30 17:00:00+00');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (2, 'Wireframe Mockups', 1, '2023-11-15 17:00:00+00');
INSERT INTO project_tasks (project_id, task_description, priority, due_date) VALUES (3, 'App Store Submission', 1, '2023-12-01 17:00:00+00');

INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INSERT', 'departments', 'admin', 'Created new dept');
INSERT INTO audit_logs (event_type, table_name, changed_by, details) VALUES ('INSERT', 'projects', 'admin', 'Added PRJ001');

ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;