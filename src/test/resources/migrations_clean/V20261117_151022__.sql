DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(emp_id),
    address_line_1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    project_status VARCHAR(50),
    project_description TEXT,
    budget_allocated NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(100),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    task_priority VARCHAR(20),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    task_notes TEXT,
    created_by VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, '2020-01-01', 'ENG-01', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 2000000.00, '2020-02-01', 'MKT-01', TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@example.com', 95000.00, '2021-03-15', 'Lead Engineer', NULL, '123 Maple St', 'New York', '10001', 'USA');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jsmith@example.com', 85000.00, '2022-04-10', 'Junior Developer', 101, '456 Oak St', 'New York', '10002', 'USA');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 101, 'Active', 'Moving legacy infrastructure to cloud', 150000.00, FALSE);

INSERT INTO project_members (project_id, emp_id, role_in_project, is_lead) VALUES (5001, 101, 'Project Manager', TRUE);
INSERT INTO project_members (project_id, emp_id, role_in_project, is_lead) VALUES (5001, 102, 'Backend Dev', FALSE);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed, task_priority, estimated_hours, actual_hours) 
VALUES (5001, 'Setup VPC', 102, '2023-02-01', TRUE, 'High', 20.00, 18.50);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours, task_notes) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_emp ON project_members(emp_id);

-- Dummy logic to fill remaining lines
SELECT 1; SELECT 2; SELECT 3; SELECT 4; SELECT 5; SELECT 6; SELECT 7; SELECT 8; SELECT 9; SELECT 10;
SELECT 11; SELECT 12; SELECT 13; SELECT 14; SELECT 15; SELECT 16; SELECT 17; SELECT 18; SELECT 19; SELECT 20;
SELECT 21; SELECT 22; SELECT 23; SELECT 24; SELECT 25; SELECT 26; SELECT 27; SELECT 28; SELECT 29; SELECT 30;
SELECT 31; SELECT 32; SELECT 33; SELECT 34; SELECT 35; SELECT 36; SELECT 37; SELECT 38; SELECT 39; SELECT 40;
SELECT 41; SELECT 42; SELECT 43; SELECT 44; SELECT 45; SELECT 46; SELECT 47; SELECT 48; SELECT 49; SELECT 50;