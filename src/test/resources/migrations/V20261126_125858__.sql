DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    reports_to INTEGER,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_lead INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    estimated_cost NUMERIC(15, 2),
    funding_source VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary_project BOOLEAN DEFAULT TRUE,
    comments TEXT,
    internal_ref_id VARCHAR(50)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'HR', 'Building B', 'HR-001');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, 'Software Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jsmith@example.com', '2019-03-22', 95000.00, 'Senior Engineer');
INSERT INTO projects (project_id, project_name, start_date, end_date, project_lead, status, priority, estimated_cost) VALUES (5001, 'Cloud Migration', '2023-06-01', '2024-06-01', 102, 'In Progress', 1, 500000.00);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level, estimated_hours) VALUES (9001, 5001, 'Setup VPC', 101, '2023-07-01', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level, estimated_hours) VALUES (9002, 5001, 'DB Migration', 102, '2023-08-15', 1, 80);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (1, 5001, 101, 'Backend Dev', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (2, 5001, 102, 'Architect', 50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(200);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_impact NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_set_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN experience_years INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN remote_work_allowed BOOLEAN;