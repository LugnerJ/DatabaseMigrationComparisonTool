DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    log_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    created_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO service_app_user;
GRANT SELECT, INSERT ON project_logs TO service_app_user;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Sales', 'Building C', 200000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (1, 1, 'John', 'Doe', 'jdoe@corp.com', 80000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (2, 1, 'Jane', 'Smith', 'jsmith@corp.com', 85000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (3, 2, 'Alice', 'Brown', 'abrown@corp.com', 60000);
INSERT INTO projects (project_id, name, status, manager_id) VALUES (1, 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_id, name, status, manager_id) VALUES (2, 'Security Audit', 'Planned', 2);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (2, 1, 'Migrate DB', 1);
INSERT INTO tasks (task_id, project_id, title, priority) VALUES (3, 2, 'Review Policies', 2);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (1, 1, 1);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (2, 2, 2);
INSERT INTO project_logs (log_id, project_id, log_entry, created_by) VALUES (1, 1, 'Project started', 'Admin');
INSERT INTO project_logs (log_id, project_id, log_entry, created_by) VALUES (2, 1, 'VPC configured', 'System');
INSERT INTO project_logs (log_id, project_id, log_entry, created_by) VALUES (3, 2, 'Audit scope defined', 'Manager');
ALTER TABLE departments ADD COLUMN description VARCHAR(500);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_assignments ADD COLUMN role VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Campus';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN rank VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_logs ADD COLUMN client_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN tier INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity INTEGER;
ALTER TABLE task_assignments ADD COLUMN approved BOOLEAN;
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN audit_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_logs ADD COLUMN processed BOOLEAN DEFAULT FALSE;