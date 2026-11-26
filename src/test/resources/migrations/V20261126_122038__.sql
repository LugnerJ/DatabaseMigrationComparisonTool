DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    headcount INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    emergency_contact VARCHAR(100),
    bank_account_number VARCHAR(30)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    client_name VARCHAR(100),
    description TEXT,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    region VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(50),
    created_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE,
    hours_per_week INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN secondary_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;