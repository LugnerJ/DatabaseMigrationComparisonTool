DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_role;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_level SMALLINT,
    is_remote BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level SMALLINT,
    project_status VARCHAR(50),
    documentation_path TEXT,
    internal_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage SMALLINT,
    is_billable BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC-01');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (2, 'Product', 250000.00, 'SF-05');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (3, 'HR', 100000.00, 'LON-02');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_level) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-01', 92000, 3);

INSERT INTO projects (proj_id, project_name, start_date, manager_id, priority_level, project_status) VALUES (5001, 'Cloud Migration', '2023-01-01', 101, 1, 'IN_PROGRESS');
INSERT INTO projects (proj_id, project_name, start_date, manager_id, priority_level, project_status) VALUES (5002, 'Mobile App', '2023-06-01', 103, 2, 'PLANNING');

INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (10001, 5001, 'Setup Kubernetes Cluster', 102, '2023-02-01 17:00:00+00', 40, 35, 100);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (10002, 5001, 'Database Schema Tuning', 101, '2023-03-01 17:00:00+00', 20, 10, 50);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (10003, 5002, 'UI Prototyping', 103, '2023-07-01 17:00:00+00', 60, 0, 0);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_tag VARCHAR(100);
ALTER TABLE projects ADD COLUMN archivation_date DATE;
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN professional_certifications TEXT;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(100);
ALTER TABLE projects ADD COLUMN final_report_summary TEXT;
ALTER TABLE projects ADD COLUMN project_charter_url TEXT;
ALTER TABLE project_tasks ADD COLUMN regression_testing_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE departments ADD COLUMN internal_website_url TEXT;
ALTER TABLE employees ADD COLUMN remote_work_start_date DATE;
ALTER TABLE employees ADD COLUMN equipment_assignment_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN manual_intervention_steps TEXT