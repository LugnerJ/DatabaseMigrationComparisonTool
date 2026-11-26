DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER db_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user_alpha;
GRANT analyst_role TO db_user_beta;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE users_auth (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    department_access INTEGER REFERENCES departments(dept_id)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', CURRENT_TIMESTAMP, 500000.00);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', CURRENT_TIMESTAMP, 250000.00);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', CURRENT_TIMESTAMP, 300000.00);
INSERT INTO departments VALUES (4, 'HR', 'Building A', CURRENT_TIMESTAMP, 100000.00);
INSERT INTO departments VALUES (5, 'Finance', 'Building D', CURRENT_TIMESTAMP, 400000.00);

INSERT INTO employee_details VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Lead Dev');
INSERT INTO employee_details VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000, 'Developer');
INSERT INTO employee_details VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000, 'Analyst');
INSERT INTO employee_details VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-06-12', 70000, 'Sales Rep');
INSERT INTO employee_details VALUES (105, 'Edward', 'Norton', 'ed@company.com', 5, '2018-08-30', 95000, 'CFO');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 101, 'In Progress');
INSERT INTO projects VALUES (2, 'Market Analysis', '2024-02-01', '2024-06-01', 2, 103, 'Planned');
INSERT INTO projects VALUES (3, 'Sales Expansion', '2024-03-01', '2024-09-01', 1, 104, 'In Progress');

INSERT INTO project_tasks VALUES (1, 1, 'Infrastructure Setup', 'Set up Kubernetes clusters', '2024-02-15 17:00:00', 101, 1);
INSERT INTO project_tasks VALUES (2, 1, 'Database Migration', 'Migrate legacy data', '2024-03-01 17:00:00', 102, 2);
INSERT INTO project_tasks VALUES (3, 2, 'Competitor Review', 'Research competitors', '2024-04-15 17:00:00', 103, 3);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 160, '2024-01-01', '2024-12-31');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Engineer', 160, '2024-01-01', '2024-12-31');
INSERT INTO project_assignments VALUES (3, 2, 103, 'Lead', 80, '2024-02-01', '2024-06-01');

INSERT INTO users_auth VALUES (1, 'admin_user', 'hash_val_1', CURRENT_TIMESTAMP, TRUE, 'manager', 1);
INSERT INTO users_auth VALUES (2, 'data_analyst', 'hash_val_2', CURRENT_TIMESTAMP, TRUE, 'analyst', 2);
INSERT INTO users_auth VALUES (3, 'sales_mgr', 'hash_val_3', CURRENT_TIMESTAMP, TRUE, 'manager', 3);
INSERT INTO users_auth VALUES (4, 'hr_mgr', 'hash_val_4', CURRENT_TIMESTAMP, TRUE, 'manager', 4);
INSERT INTO users_auth VALUES (5, 'fin_mgr', 'hash_val_5', CURRENT_TIMESTAMP, TRUE, 'manager', 5);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN address VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN scope_description TEXT;
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN comment_log TEXT;

ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN lock_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN session_token VARCHAR(512);
ALTER TABLE users_auth ADD COLUMN mfa_secret VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_actual INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;