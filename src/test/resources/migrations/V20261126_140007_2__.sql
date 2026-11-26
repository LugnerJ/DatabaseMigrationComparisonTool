DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    manager_id INT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    due_date DATE,
    assigned_to INT,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    row_id INT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT INSERT ON audit_logs TO application_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, TRUE, 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-03-22', 92000.00, TRUE, 1);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bbrown@example.com', '2019-07-10', 75000.00, TRUE, 2);
INSERT INTO projects VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 'Active', 1, 101);
INSERT INTO projects VALUES (2, 'Cloud Transition', '2023-06-01', '2024-06-01', 'Planned', 2, 102);
INSERT INTO project_members VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_members VALUES (2, 1, 102, 'Senior Developer');
INSERT INTO project_members VALUES (3, 2, 103, 'Marketing Manager');
INSERT INTO project_tasks VALUES (1, 1, 'Setup environment', '2023-02-01', 102, TRUE, 20);
INSERT INTO project_tasks VALUES (2, 1, 'Refactor schema', '2023-03-01', 101, FALSE, 40);
INSERT INTO project_tasks VALUES (3, 2, 'Market research', '2023-07-01', 103, FALSE, 15);
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'employees', 101, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'employees', 102, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'employees', 103, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'projects', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'project_tasks', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'project_tasks', 2, 'admin');
INSERT INTO audit_logs (action_type, table_name, row_id, username) VALUES ('CREATE', 'project_tasks', 3, 'admin');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_department INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);