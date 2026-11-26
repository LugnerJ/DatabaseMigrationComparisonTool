DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_room_number VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    description TEXT,
    allocated_hours INTEGER,
    estimated_cost INTEGER,
    client_name VARCHAR(255),
    notes TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    hourly_rate INTEGER,
    contribution_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    completion_status VARCHAR(50),
    task_complexity INTEGER,
    dependency_task_id INTEGER,
    tags TEXT,
    last_modified_by VARCHAR(100)
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_event VARCHAR(255),
    log_timestamp TIMESTAMP,
    log_detail TEXT,
    actor_id INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_logs ADD COLUMN request_source VARCHAR(100);
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Engineering', 'ENG', 'New York');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Marketing', 'MKT', 'San Francisco');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Sales', 'SLS', 'Chicago');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Human Resources', 'HR', 'Austin');
INSERT INTO departments (dept_name, dept_code, location_city) VALUES ('Finance', 'FIN', 'Boston');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-22');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-11-02');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'White', 'bob.white@example.com', '2022-03-10');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Green', 'charlie.green@example.com', '2023-07-25');
INSERT INTO projects (project_name, status) VALUES ('Alpha Bridge', 'In Progress');
INSERT INTO projects (project_name, status) VALUES ('Beta Cloud', 'Planning');
INSERT INTO projects (project_name, status) VALUES ('Gamma Data', 'Completed');
INSERT INTO projects (project_name, status) VALUES ('Delta Sync', 'In Progress');
INSERT INTO projects (project_name, status) VALUES ('Epsilon Flow', 'Testing');
INSERT INTO project_tasks (task_name, completion_status) VALUES ('Setup Server', 'Done');
INSERT INTO project_tasks (task_name, completion_status) VALUES ('Database Schema', 'Done');
INSERT INTO project_tasks (task_name, completion_status) VALUES ('User Auth', 'In Progress');
INSERT INTO project_tasks (task_name, completion_status) VALUES ('Integration Tests', 'Pending');
INSERT INTO project_tasks (task_name, completion_status) VALUES ('Final Deployment', 'Pending');
INSERT INTO project_logs (log_event, log_detail) VALUES ('Login', 'User performed login');
INSERT INTO project_logs (log_event, log_detail) VALUES ('Task Update', 'Task marked as done');
INSERT INTO project_logs (log_event, log_detail) VALUES ('Project Creation', 'New project created');
INSERT INTO project_logs (log_event, log_detail) VALUES ('Data Import', 'Batch import success');
INSERT INTO project_logs (log_event, log_detail) VALUES ('System Audit', 'Audit performed by admin');
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_man_days INTEGER;
ALTER TABLE project_logs ADD COLUMN user_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_logs ADD COLUMN system_action_code VARCHAR(20);
UPDATE departments SET is_active = TRUE WHERE dept_id > 0;
UPDATE employees SET salary = 75000 WHERE salary IS NULL;
UPDATE projects SET status = 'Archived' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET completion_status = 'Pending' WHERE completion_status IS NULL;
UPDATE project_logs SET log_timestamp = CURRENT_TIMESTAMP WHERE log_timestamp IS NULL;