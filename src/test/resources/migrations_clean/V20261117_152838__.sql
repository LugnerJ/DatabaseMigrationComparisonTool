DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    job_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE,
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    priority INT DEFAULT 1,
    client_name VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    task_category VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    employee_id INT REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE viewer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN budget_limit INT;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, budget, description) VALUES ('Engineering', 'ENG', 500000, 'Development team');
INSERT INTO departments (name, code, budget, description) VALUES ('Marketing', 'MKT', 200000, 'Marketing team');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john@company.com', 1, 90000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO projects (title, department_id, status, client_name) VALUES ('Alpha Phase', 1, 'In Progress', 'Big Corp');
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline) VALUES (1, 'Setup DB', 'Initialize migration', 1, '2024-12-31 23:59:59');

ALTER TABLE departments ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE employees ADD COLUMN profile_url TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN comment_log TEXT;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;

INSERT INTO departments (name, code, budget, description) VALUES ('Human Resources', 'HR', 150000, 'HR Operations');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Brown', 'alice@company.com', 3, 75000, 'HR Manager');
INSERT INTO projects (title, department_id, status, client_name) VALUES ('Hiring Drive', 3, 'Pending', 'Internal');
INSERT INTO project_tasks (project_id, title, description, assigned_to, deadline) VALUES (2, 'Review Resumes', 'Filter candidates', 3, '2025-01-01 00:00:00');

ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_manager_id INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN hobby_interest TEXT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN time_log_json_data TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);