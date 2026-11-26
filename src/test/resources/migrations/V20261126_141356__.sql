DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    estimated_cost NUMERIC(15, 2)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    hours_allocated NUMERIC(5, 2)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    join_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Finance', 'Building E', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_score) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_score) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 72000.00, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, performance_score) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, '2019-11-05', 92000.00, 5);
INSERT INTO projects (project_id, title, description, start_date, end_date, status, priority, manager_id, estimated_cost) VALUES (1, 'Cloud Migration', 'Move servers to AWS', '2023-01-01', '2023-12-31', 'In Progress', 1, 101, 150000.00);
INSERT INTO projects (project_id, title, description, start_date, end_date, status, priority, manager_id, estimated_cost) VALUES (2, 'Q4 Campaign', 'Marketing Blitz', '2023-09-01', '2023-11-30', 'Planned', 2, 102, 75000.00);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, completed, hours_allocated) VALUES (1001, 1, 'Analyze Infrastructure', 103, '2023-02-01', TRUE, 40.00);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, completed, hours_allocated) VALUES (1002, 1, 'Setup VPC', 101, '2023-03-01', FALSE, 80.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, join_date, is_lead) VALUES (1, 1, 101, 'Project Manager', '2023-01-01', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, join_date, is_lead) VALUES (2, 1, 103, 'Lead Architect', '2023-01-10', FALSE);
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'departments', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'departments', 3, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'departments', 4, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_name) VALUES ('INSERT', 'departments', 5, 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN join_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE audit_logs ALTER COLUMN changed_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN emp_id TO staff_id;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO family_name;
ALTER TABLE staff_members RENAME COLUMN dept_id TO department_id;
ALTER TABLE projects RENAME COLUMN manager_id TO lead_id;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE tasks RENAME COLUMN assigned_to TO worker_id;
ALTER TABLE tasks RENAME COLUMN hours_allocated TO estimated_hours;
ALTER TABLE project_assignments RENAME COLUMN emp_id TO staff_id;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE departments RENAME COLUMN dept_id TO department_id;
ALTER TABLE audit_logs RENAME TO system_activity_logs;
ALTER TABLE system_activity_logs RENAME COLUMN log_id TO activity_id;
ALTER TABLE system_activity_logs RENAME COLUMN event_type TO action_performed;
ALTER TABLE project_assignments RENAME TO project_staffing;
ALTER TABLE project_staffing RENAME COLUMN assignment_id TO staffing_id;
ALTER TABLE project_staffing RENAME COLUMN role_name TO position;
ALTER TABLE project_staffing RENAME COLUMN is_lead TO primary_responsibility;
UPDATE departments SET location = 'North Campus' WHERE department_id = 1;
UPDATE departments SET location = 'South Campus' WHERE department_id = 2;
UPDATE departments SET location = 'East Campus' WHERE department_id = 3;
UPDATE departments SET location = 'West Campus' WHERE department_id = 4;
UPDATE departments SET location = 'Headquarters' WHERE department_id = 5;
UPDATE staff_members SET office_room = '101A' WHERE staff_id = 101;
UPDATE staff_members SET office_room = '202B' WHERE staff_id = 102;
UPDATE staff_members SET office_room = '303C' WHERE staff_id = 103;
UPDATE projects SET sponsor_name = 'Executive Board' WHERE project_id = 1;
UPDATE projects SET sponsor_name = 'Marketing Director' WHERE project_id = 2;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1002;
UPDATE system_activity_logs SET ip_address = '127.0.0.1';
UPDATE system_activity_logs SET session_id = 'SESS_001' WHERE activity_id < 10;
UPDATE project_staffing SET position = 'Program Manager' WHERE staffing_id = 1;
UPDATE project_staffing SET position = 'Senior Developer' WHERE staffing_id = 2;
UPDATE staff_members SET certifications = 'AWS Certified' WHERE staff_id = 101;
UPDATE staff_members SET certifications = 'PMP' WHERE staff_id = 103;
UPDATE departments SET parent_dept_id = 5 WHERE department_id = 1;
UPDATE departments SET parent_dept_id = 5 WHERE department_id = 2;
UPDATE departments SET parent_dept_id = 3 WHERE department_id = 4;
UPDATE departments SET head_of_dept_id = 101 WHERE department_id = 1;
UPDATE departments SET head_of_dept_id = 102 WHERE department_id = 2;
UPDATE departments SET head_of_dept_id = 103 WHERE department_id = 3;