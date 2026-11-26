DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    established_date DATE,
    registration_number INTEGER,
    tax_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO dev_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

INSERT INTO company_metadata (company_name, established_date, registration_number, tax_code) VALUES ('Tech Corp', '2000-01-01', 12345, 'TC-999');
INSERT INTO departments (dept_name, floor_number, budget_limit) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (dept_name, floor_number, budget_limit) VALUES ('Sales', 2, 250000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@tech.com', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@tech.com', 65000.00, 1, 'Junior Engineer');
INSERT INTO projects (title, description, start_date, priority_level) VALUES ('Alpha Project', 'Core infrastructure', '2023-05-01', 1);
INSERT INTO tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Database Schema', 'In Progress', 40);
INSERT INTO tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'API Design', 'Pending', 60);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial migration created.', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN note_history TEXT;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN completed_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_flag INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE company_metadata ADD COLUMN country_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_hours_scheduled INTEGER;
ALTER TABLE task_comments ADD COLUMN attachments_url TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);