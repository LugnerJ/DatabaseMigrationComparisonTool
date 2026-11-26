DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_level INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    description TEXT,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    hours_estimated INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    allocated_percentage INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON employee_projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_logged INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_verified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN primary_system_alias VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;

ALTER TABLE employee_projects ADD COLUMN start_date DATE;
ALTER TABLE employee_projects ADD COLUMN end_date DATE;
ALTER TABLE employee_projects ADD COLUMN hourly_bill_rate NUMERIC(10, 2);
ALTER TABLE employee_projects ADD COLUMN currency_code VARCHAR(5);
ALTER TABLE employee_projects ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employee_projects ADD COLUMN justification_note TEXT;
ALTER TABLE employee_projects ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_projects ADD COLUMN feedback_summary TEXT;
ALTER TABLE employee_projects ADD COLUMN log_entry_date TIMESTAMP WITH TIME ZONE;