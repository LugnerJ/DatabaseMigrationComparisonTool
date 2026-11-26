DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Johnson', 'bob.johnson@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Davis', 'charlie.davis@company.com', 2, '2019-11-05', 72000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (500, 'Database Migration', '2023-01-01', '2023-12-31', 101, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (501, 'Cloud Transition', '2023-06-01', '2024-06-01', 102, 'Planning', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1001, 500, 'Setup primary database', 101, '2023-02-01', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1002, 500, 'Data validation', 102, '2023-03-01', FALSE, 80);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (1003, 501, 'Vendor selection', 101, '2023-07-01', FALSE, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_id SERIAL;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN residence_address VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN quality_control_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_skill_set TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_charter_text TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN direct_report_id INTEGER;
ALTER TABLE projects ADD COLUMN is_internal_project BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN occupancy_capacity INTEGER;
ALTER TABLE employees ADD COLUMN personal_web_site VARCHAR(500);
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE projects ADD COLUMN regulatory_compliance_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN hours_per_week INTEGER;
ALTER TABLE projects ADD COLUMN is_billed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_id VARCHAR(50);