DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hired_on DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority INT,
    difficulty_score FLOAT,
    estimated_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    employee_id INT REFERENCES employee_profiles(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    log_entry TEXT,
    severity_level INT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_logs TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employee_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary, hired_on) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, '2020-01-15');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary, hired_on) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 88000.00, '2021-03-22');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary, hired_on) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, '2019-11-05');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary, hired_on) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 82000.00, '2022-07-01');
INSERT INTO employee_profiles (department_id, first_name, last_name, email, salary, hired_on) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 105000.00, '2018-05-12');

INSERT INTO projects (title, description, budget, start_date, status) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', 500000.00, '2023-01-01', 'in-progress');
INSERT INTO projects (title, description, budget, start_date, status) VALUES ('Mobile App Redesign', 'Updating UI for Android and iOS', 250000.00, '2023-06-01', 'planned');
INSERT INTO projects (title, description, budget, start_date, status) VALUES ('Security Audit', 'Internal compliance check', 100000.00, '2023-09-01', 'planned');

INSERT INTO tasks (project_id, title, priority, difficulty_score, estimated_hours) VALUES (1, 'Database Schema Setup', 1, 4.5, 20);
INSERT INTO tasks (project_id, title, priority, difficulty_score, estimated_hours) VALUES (1, 'Network Configuration', 2, 3.0, 40);
INSERT INTO tasks (project_id, title, priority, difficulty_score, estimated_hours) VALUES (2, 'Design Mockups', 1, 5.0, 60);
INSERT INTO tasks (project_id, title, priority, difficulty_score, estimated_hours) VALUES (3, 'Compliance Documentation', 3, 2.0, 30);

INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (2, 2, 'Network Engineer');
INSERT INTO task_assignments (task_id, employee_id, role_description) VALUES (3, 3, 'UI Designer');

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Migration started successfully', 1);
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Unexpected latency encountered', 2);
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (2, 'Waiting for stakeholder approval', 1);

ALTER TABLE employee_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN system_component VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN hours_logged INT DEFAULT 0;
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN skills TEXT;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE task_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN user_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;