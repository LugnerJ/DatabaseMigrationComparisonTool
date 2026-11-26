DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_audit_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_type VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (name, location) VALUES ('Engineering', 'New York');
INSERT INTO departments (name, location) VALUES ('HR', 'London');
INSERT INTO departments (name, location) VALUES ('Marketing', 'Tokyo');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-10', 70000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Davis', 'bob.davis@corp.com', '2022-05-05', 65000);

INSERT INTO projects (dept_id, title, description, start_date, budget) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers', '2023-01-01', 500000);
INSERT INTO projects (dept_id, title, description, start_date, budget) VALUES (3, 'Summer Promo', 'Launch marketing campaign', '2023-06-01', 150000);

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 4, 'Campaign Manager');

INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (1, 'Setup AWS environment', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (1, 'Database migration', 2, '2023-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, priority) VALUES (2, 'Design social posts', 4, '2023-06-15', 2);

INSERT INTO user_audit_logs (username, action_type, details) VALUES ('admin', 'INIT', 'Initial table creation');
INSERT INTO user_audit_logs (username, action_type, details) VALUES ('admin', 'INSERT', 'Added initial departmental data');
INSERT INTO user_audit_logs (username, action_type, details) VALUES ('admin', 'GRANT', 'Configured app_user_read and app_user_write permissions');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE user_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN department_id_override INTEGER;
ALTER TABLE user_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE user_audit_logs ADD COLUMN severity_level VARCHAR(10);