DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES company_departments(dept_id),
    status_code VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_days INTEGER,
    created_by VARCHAR(100)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON company_departments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

INSERT INTO company_departments (dept_name, location_city, budget_limit) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO company_departments (dept_name, location_city, budget_limit) VALUES ('Design', 'Munich', 250000.00);
INSERT INTO company_departments (dept_name, location_city, budget_limit) VALUES ('Marketing', 'Hamburg', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 75000.00, 'ENG01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 68000.00, 'DES01');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 72000.00, 'MKT01');

INSERT INTO projects (project_name, start_date, end_date, priority_level, assigned_dept_id, status_code) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, end_date, priority_level, assigned_dept_id, status_code) VALUES ('Brand Refresh', '2023-06-01', '2023-09-30', 2, 2, 'PLANNED');

INSERT INTO project_members (project_id, employee_id, role_title, hours_allocated) VALUES (1, 1, 'Lead Architect', 120);
INSERT INTO project_members (project_id, employee_id, role_title, hours_allocated) VALUES (2, 2, 'Lead Designer', 80);

INSERT INTO project_tasks (project_id, task_description, is_completed, estimated_days, created_by) VALUES (1, 'Setup Kubernetes Cluster', TRUE, 5, 'System');
INSERT INTO project_tasks (project_id, task_description, is_completed, estimated_days, created_by) VALUES (1, 'Configure Database Nodes', FALSE, 3, 'Alice');
INSERT INTO project_tasks (project_id, task_description, is_completed, estimated_days, created_by) VALUES (2, 'Create Logo Drafts', FALSE, 10, 'Bob');

ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN performance_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_remaining INTEGER DEFAULT 20;
ALTER TABLE project_members ADD COLUMN internal_rating FLOAT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE company_departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN security_level_required INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN mentor_employee_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;