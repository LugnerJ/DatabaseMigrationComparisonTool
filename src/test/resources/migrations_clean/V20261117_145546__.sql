DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS dev_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score FLOAT,
    emergency_contact_name VARCHAR(255),
    office_phone VARCHAR(50),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    client_name VARCHAR(255),
    status VARCHAR(50),
    internal_code VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    visibility_level VARCHAR(20),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
ALTER TABLE departments ADD COLUMN internal_reference_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billable_rate INTEGER;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'Human Resources', 'Building B');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'Marketing', 'Building C');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Sales', 'Building D');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Operations', 'Building E');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Bob', 'Johnson', 'bob.johnson@example.com', 2);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (5001, 'Cloud Migration', 'In Progress', 101);
INSERT INTO projects (project_id, project_name, status, manager_id) VALUES (5002, 'Security Audit', 'Planning', 101);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (9001, 5001, 'Setup VPC', 102);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (9002, 5001, 'Deploy Instances', 102);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (1, 9001, 102, 'VPC configured successfully');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1, 5001, 102, 'Lead DevOps');
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE task_comments ALTER COLUMN comment_body SET DATA TYPE TEXT;
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN client_name SET DATA TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN description SET DATA TYPE TEXT;
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(200);
ALTER TABLE tasks ALTER COLUMN recurrence_rule SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN internal_code SET DATA TYPE VARCHAR(50);
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN version_number SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN reaction_count SET DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(18, 2);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sensitivity_mark VARCHAR(50)