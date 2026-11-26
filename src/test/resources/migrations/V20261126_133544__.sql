DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_user_01;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    milestone_date DATE,
    compliance_code VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    progress_percentage INTEGER,
    is_completed BOOLEAN
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER project_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO project_user_01;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_details ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_details ADD COLUMN technical_notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', 95000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@example.com', 98000);
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (5001, 'Cloud Migration', '2023-01-01', 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (5002, 'UI Refresh', '2023-02-15', 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9001, 5001, 'Database Setup', 101, 100, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9002, 5001, 'API Documentation', 102, 50, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9003, 5002, 'Wireframe Mockups', 101, 20, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9004, 5002, 'Asset Collection', 102, 10, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9005, 5001, 'Security Review', 101, 0, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9006, 5002, 'User Testing', 102, 0, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9007, 5001, 'Load Testing', 101, 10, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9008, 5002, 'Prototype Build', 102, 0, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9009, 5001, 'DevOps Pipeline', 101, 80, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage, is_completed) VALUES (9010, 5002, 'Feedback Loop', 102, 0, FALSE);
INSERT INTO project_details (detail_id, project_id, description, milestone_date) VALUES (1, 5001, 'Phase 1 - Lift and Shift', '2023-06-30');
INSERT INTO project_details (detail_id, project_id, description, milestone_date) VALUES (2, 5002, 'Phase 1 - Branding', '2023-09-30');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, joined_date) VALUES (1, 5001, 101, 'Lead Engineer', '2023-01-05');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, joined_date) VALUES (2, 5001, 102, 'Back-end Dev', '2023-01-05');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, joined_date) VALUES (3, 5002, 101, 'Consultant', '2023-02-20');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned, joined_date) VALUES (4, 5002, 102, 'Lead Designer', '2023-02-20');
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE employees RENAME COLUMN hire_date TO start_date;
ALTER TABLE employees RENAME COLUMN start_date TO hire_date;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(100);
ALTER TABLE project_details ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE project_details ADD COLUMN documentation_url TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_duration_days INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_details ADD COLUMN sign_off_date DATE;
ALTER TABLE project_members ADD COLUMN weekly_hours_cap INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_details ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_details ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE project_members ADD COLUMN working_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_members ADD COLUMN access_rights_mask INTEGER;
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
ALTER TABLE employees ADD COLUMN home_office_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN tech_stack_list TEXT;
ALTER TABLE project_details ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_members ADD COLUMN project_seat_number INTEGER;
ALTER TABLE departments ADD COLUMN utility_cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN operational_cost_monthly NUMERIC(15,2);
ALTER TABLE project_details ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_members ADD COLUMN badge_id_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE project_details ADD COLUMN regulatory_body_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_id VARCHAR(50)