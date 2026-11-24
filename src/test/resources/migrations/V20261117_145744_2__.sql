DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(12, 2),
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    budget_allocated INTEGER,
    status_code VARCHAR(20),
    client_name VARCHAR(255),
    team_lead_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_urgent BOOLEAN,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 500000, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('HR', 'Building B', 100000, 'Bob Johnson');

INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (1, 'Charlie', 'Davis', 'charlie@corp.com', 'Developer', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary) VALUES (1, 'Eve', 'White', 'eve@corp.com', 'Architect', 120000);

INSERT INTO projects (project_name, start_date, priority_level, status_code, team_lead_id) VALUES ('Alpha', '2023-01-01', 1, 'IN_PROGRESS', 2);

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours) VALUES (1, 'Database Design', '2023-02-01', 1, 40);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO departments (name, location, budget, manager_name, internal_code) VALUES ('Finance', 'Building C', 300000, 'Frank Miller', 'FIN01');
INSERT INTO departments (name, location, budget, manager_name, internal_code) VALUES ('Sales', 'Building D', 200000, 'Grace Hall', 'SLS01');
INSERT INTO departments (name, location, budget, manager_name, internal_code) VALUES ('Support', 'Building E', 150000, 'Heidi Klein', 'SPT01');

INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary, middle_name) VALUES (2, 'Ivan', 'Ivanov', 'ivan@corp.com', 'Recruiter', 60000, 'A');
INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary, middle_name) VALUES (3, 'Judy', 'Jones', 'judy@corp.com', 'Analyst', 90000, 'B');

INSERT INTO projects (project_name, start_date, priority_level, status_code, team_lead_id, progress_percentage) VALUES ('Beta', '2023-03-01', 2, 'PLANNED', 1, 10);
INSERT INTO projects (project_name, start_date, priority_level, status_code, team_lead_id, progress_percentage) VALUES ('Gamma', '2023-04-01', 3, 'COMPLETED', 2, 100);

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Unit Testing', '2023-03-01', 1, 20, 15);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to, estimated_hours, actual_hours) VALUES (2, 'UI Mockups', '2023-04-01', 1, 30, 30);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 1, 'Developer');

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_cost INTEGER;

UPDATE projects SET total_cost = 5000 WHERE project_id = 1;
UPDATE projects SET total_cost = 10000 WHERE project_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100)
);

CREATE TABLE backup_records (
    backup_id SERIAL PRIMARY KEY,
    filename VARCHAR(255),
    file_size_mb INTEGER,
    backup_date DATE
);

INSERT INTO audit_log (table_name, operation_type, user_identity) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, operation_type, user_identity) VALUES ('employees', 'UPDATE', 'admin');

GRANT SELECT ON audit_log TO manager_role;
GRANT SELECT ON backup_records TO manager_role;

ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status_code TYPE VARCHAR(50);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);

INSERT INTO backup_records (filename, file_size_mb, backup_date) VALUES ('daily_backup_01.sql', 1024, '2023-05-01');
INSERT INTO backup_records (filename, file_size_mb, backup_date) VALUES ('daily_backup_02.sql', 2048, '2023-05-02');