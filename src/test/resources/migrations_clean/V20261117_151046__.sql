DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN base_salary_adjustment NUMERIC(12, 2);

ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN kpi_metric_one NUMERIC(10, 4);
ALTER TABLE projects ADD COLUMN kpi_metric_two NUMERIC(10, 4);
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;

ALTER TABLE project_tasks ADD COLUMN task_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_control_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archiving_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(50);

ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_external_facing BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(255);

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 85000.00);
INSERT INTO projects (project_id, project_name, status) VALUES (1, 'Alpha', 'Ongoing');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1, 1, 'Initial Setup');