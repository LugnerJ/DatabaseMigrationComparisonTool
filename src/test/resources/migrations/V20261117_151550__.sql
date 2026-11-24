DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20)
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT ON project_logs TO app_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) 
VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 70000.00);

INSERT INTO projects (project_name, budget, status) 
VALUES ('Cloud Migration', 500000.00, 'In Progress');
INSERT INTO projects (project_name, budget, status) 
VALUES ('Website Redesign', 150000.00, 'Planned');

INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Server Setup', 1);
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Database Tuning', 2);

INSERT INTO task_assignments (task_id, emp_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, emp_id) VALUES (2, 2);

INSERT INTO project_logs (project_id, log_message, severity_level) 
VALUES (1, 'Initialization started', 'INFO');
INSERT INTO project_logs (project_id, log_message, severity_level) 
VALUES (1, 'Performance issue detected', 'WARNING');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_logs ADD COLUMN user_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE task_assignments ADD COLUMN role_description TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN phase_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50)