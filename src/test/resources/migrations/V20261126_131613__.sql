DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_label VARCHAR(50)
);

CREATE TABLE employee_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_description TEXT,
    allocated_hours INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    is_completed BOOLEAN,
    due_date DATE,
    priority_index INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT ON employee_assignments TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (2, 'Marketing', 'MKT', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-03-22', 72000);
INSERT INTO project_metadata (project_id, project_name, start_date, end_date, priority_level, status_label) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS');
INSERT INTO employee_assignments (assignment_id, emp_id, project_id, role_description, allocated_hours) VALUES (1000, 101, 500, 'Lead Architect', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, due_date, priority_index) VALUES (9001, 500, 'Define Schema', TRUE, '2023-02-01', 1);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_metadata ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_metadata ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_metadata ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN external_link VARCHAR(500);
ALTER TABLE project_metadata ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN developer_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN parking_lot_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN security_access_level INTEGER;
ALTER TABLE employee_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN primary_device_id VARCHAR(100);
ALTER TABLE employee_assignments ADD COLUMN hardware_access_rights TEXT;
ALTER TABLE employee_assignments ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE employee_assignments ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN project_lead_notes TEXT