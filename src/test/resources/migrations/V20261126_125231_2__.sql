DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    role_id INTEGER REFERENCES roles(role_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 0,
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    estimated_hours INTEGER,
    due_date DATE,
    priority_level INTEGER
);
CREATE TABLE time_entries (
    entry_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2),
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE,
    role_description VARCHAR(100)
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    user_performed VARCHAR(50)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON time_entries TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
INSERT INTO roles (role_id, role_name, access_level, description) VALUES (1, 'Admin', 10, 'Full administrative access');
INSERT INTO roles (role_id, role_name, access_level, description) VALUES (2, 'Manager', 5, 'Can manage projects');
INSERT INTO roles (role_id, role_name, access_level, description) VALUES (3, 'Developer', 2, 'Core implementation');
INSERT INTO roles (role_id, role_name, access_level, description) VALUES (4, 'Analyst', 1, 'Read only reports');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (101, 'Engineering', 'Building A', 5000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (102, 'Data Science', 'Building B', 2000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (103, 'Marketing', 'Building C', 1000000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (1, 'John', 'Doe', 'john@example.com', 1, 101, 120000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (2, 'Jane', 'Smith', 'jane@example.com', 2, 101, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (3, 'Alice', 'Brown', 'alice@example.com', 3, 101, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, role_id, dept_id, salary) VALUES (4, 'Bob', 'White', 'bob@example.com', 4, 102, 75000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (1, 'Migration V2', '2023-01-01', '2024-12-31', 1, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (2, 'Database Optimization', '2023-06-01', '2024-06-01', 2, 'Pending');
INSERT INTO tasks (task_id, project_id, title, estimated_hours, due_date, priority_level) VALUES (1, 1, 'Initial Schema Design', 40, '2023-02-01', 1);
INSERT INTO tasks (task_id, project_id, title, estimated_hours, due_date, priority_level) VALUES (2, 1, 'Data Migration Script', 80, '2023-03-01', 1);
INSERT INTO tasks (task_id, project_id, title, estimated_hours, due_date, priority_level) VALUES (3, 2, 'Index Tuning', 20, '2023-07-01', 2);
INSERT INTO time_entries (entry_id, emp_id, task_id, work_date, hours_worked, notes) VALUES (1, 3, 1, '2023-01-15', 8, 'Completed setup');
INSERT INTO time_entries (entry_id, emp_id, task_id, work_date, hours_worked, notes) VALUES (2, 3, 1, '2023-01-16', 7.5, 'Finished design phase');
INSERT INTO time_entries (entry_id, emp_id, task_id, work_date, hours_worked, notes) VALUES (3, 3, 2, '2023-02-10', 8, 'Scripting initial tables');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assigned_date, role_description) VALUES (1, 1, 3, '2023-01-01', 'Lead Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, assigned_date, role_description) VALUES (2, 2, 3, '2023-06-01', 'Technical Lead');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, user_performed) VALUES (1, 'INSERT', 'employees', 1, 'admin_sys');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, user_performed) VALUES (2, 'INSERT', 'projects', 1, 'admin_sys');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, user_performed) VALUES (3, 'INSERT', 'tasks', 1, 'admin_sys');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN assigned_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE time_entries ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_data TEXT;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(50);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(200);
ALTER TABLE roles ALTER COLUMN role_name TYPE VARCHAR(100);
ALTER TABLE time_entries ALTER COLUMN notes TYPE VARCHAR(1000);
ALTER TABLE audit_logs ALTER COLUMN event_type TYPE VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN ssn_hash VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(emp_id);
ALTER TABLE roles ADD COLUMN can_delete BOOLEAN DEFAULT FALSE;
ALTER TABLE time_entries ADD COLUMN location_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN client_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE roles ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE time_entries ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE roles ADD COLUMN role_code VARCHAR(10);
ALTER TABLE time_entries ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN http_method VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_url VARCHAR(1000);