DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    priority_rank INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description VARCHAR(1000),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp_val TIMESTAMP,
    query_fragment TEXT
);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 101, 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Human Resources', 102, 1000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, access_level) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, access_level) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 1, 5);
INSERT INTO projects (project_id, title, description, start_date, lead_emp_id, priority_rank) VALUES (101, 'Cloud Migration', 'Moving internal servers to AWS', '2023-06-01', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, estimated_hours) VALUES (1, 101, 'Setup VPC', '2023-07-01', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, estimated_hours) VALUES (2, 101, 'Database Schema Import', '2023-08-01', 80);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_rank SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE audit_logs ALTER COLUMN timestamp_val SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE employees ALTER COLUMN dept_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN emp_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN lead_emp_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE employees ALTER COLUMN access_level SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget_limit SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE projects ALTER COLUMN description SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN completed SET NOT NULL;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN project_owner VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE employees ALTER COLUMN is_active SET NOT NULL;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE departments ADD COLUMN city VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(1024);
ALTER TABLE departments ADD COLUMN country VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_days_available INTEGER;
ALTER TABLE project_tasks ADD COLUMN note_section TEXT;