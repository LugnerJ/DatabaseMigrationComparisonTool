DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building B', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', '2019-03-22', 1, 92000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', '2021-06-10', 2, 70000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Diana', 'Evans', 'diana.evans@company.com', '2018-11-05', 3, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Edward', 'Frank', 'edward.frank@company.com', '2022-02-01', 4, 65000);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Marketing Redesign', '2023-04-01', '2023-09-30', 3, 'planned');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('HR System Upgrade', '2023-05-15', '2023-11-15', 5, 'planned');

INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, completed) VALUES (1, 'Setup VPC', 'Configure private cloud environment', 1, 40, TRUE);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, completed) VALUES (1, 'Data Migration', 'Move records to new DB', 1, 80, FALSE);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, completed) VALUES (2, 'Logo Design', 'Create new branding assets', 2, 20, FALSE);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours, completed) VALUES (3, 'Recruitment Module', 'Implement candidate portal', 3, 120, FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Marketing Specialist');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'HR Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE projects SET budget_limit = 150000.00 WHERE project_id = 1;
UPDATE projects SET budget_limit = 50000.00 WHERE project_id = 2;
UPDATE projects SET budget_limit = 75000.00 WHERE project_id = 3;

UPDATE project_tasks SET due_date = '2023-02-28' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2023-09-15' WHERE task_id = 3;
UPDATE project_tasks SET due_date = '2023-10-30' WHERE task_id = 4;

UPDATE departments SET manager_employee_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_employee_id = 3 WHERE department_id = 2;
UPDATE departments SET manager_employee_id = 4 WHERE department_id = 3;
UPDATE departments SET manager_employee_id = 5 WHERE department_id = 4;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(employee_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;

UPDATE departments SET floor_number = 1 WHERE department_id = 1;
UPDATE departments SET floor_number = 2 WHERE department_id = 2;
UPDATE departments SET floor_number = 1 WHERE department_id = 3;
UPDATE departments SET floor_number = 3 WHERE department_id = 4;
UPDATE departments SET floor_number = 2 WHERE department_id = 5;

UPDATE project_tasks SET difficulty_level = 'High' WHERE task_id = 1;
UPDATE project_tasks SET difficulty_level = 'Critical' WHERE task_id = 2;
UPDATE project_tasks SET difficulty_level = 'Medium' WHERE task_id = 3;
UPDATE project_tasks SET difficulty_level = 'High' WHERE task_id = 4;

UPDATE projects SET category = 'IT Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Marketing' WHERE project_id = 2;
UPDATE projects SET category = 'HR' WHERE project_id = 3;

UPDATE project_assignments SET hours_worked = 40 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_worked = 20 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_worked = 10 WHERE assignment_id = 3;
UPDATE project_assignments SET hours_worked = 5 WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;

UPDATE departments SET is_remote_friendly = TRUE WHERE department_id = 1;
UPDATE departments SET is_remote_friendly = TRUE WHERE department_id = 2;
UPDATE departments SET is_remote_friendly = FALSE WHERE department_id = 3;
UPDATE departments SET is_remote_friendly = TRUE WHERE department_id = 4;
UPDATE departments SET is_remote_friendly = FALSE WHERE department_id = 5;

UPDATE projects SET documentation_link = 'https://wiki.company.com/projects/cloud' WHERE project_id = 1;
UPDATE projects SET documentation_link = 'https://wiki.company.com/projects/marketing' WHERE project_id = 2;
UPDATE projects SET documentation_link = 'https://wiki.company.com/projects/hr' WHERE project_id = 3;

UPDATE project_tasks SET blocker_task_id = 1 WHERE task_id = 2;

UPDATE project_assignments SET remarks = 'Lead contact' WHERE assignment_id = 1;
UPDATE project_assignments SET remarks = 'Main developer' WHERE assignment_id = 2;
UPDATE project_assignments SET remarks = 'Design owner' WHERE assignment_id = 3;
UPDATE project_assignments SET remarks = 'System owner' WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE departments ADD COLUMN department_head_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);

UPDATE departments SET department_head_name = 'Sarah Miller' WHERE department_id = 1;
UPDATE departments SET department_head_name = 'John Doe' WHERE department_id = 2;
UPDATE departments SET department_head_name = 'Jane White' WHERE department_id = 3;
UPDATE departments SET department_head_name = 'Robert Black' WHERE department_id = 4;
UPDATE departments SET department_head_name = 'Emily Green' WHERE department_id = 5;

UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_score = 7 WHERE project_id = 2;
UPDATE projects SET priority_score = 8 WHERE project_id = 3;

UPDATE project_tasks SET owner_id = 2 WHERE task_id = 1;
UPDATE project_tasks SET owner_id = 1 WHERE task_id = 2;
UPDATE project_tasks SET owner_id = 3 WHERE task_id = 3;
UPDATE project_tasks SET owner_id = 5 WHERE task_id = 4;

UPDATE project_assignments SET contract_type = 'Full-Time' WHERE assignment_id = 1;
UPDATE project_assignments SET contract_type = 'Full-Time' WHERE assignment_id = 2;
UPDATE project_assignments SET contract_type = 'Part-Time' WHERE assignment_id = 3;
UPDATE project_assignments SET contract_type = 'Contractor' WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'SAL-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'HR-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'SUP-05' WHERE department_id = 5;

UPDATE projects SET security_level = 'High' WHERE project_id = 1;
UPDATE projects SET security_level = 'Medium' WHERE project_id = 2;
UPDATE projects SET security_level = 'Public' WHERE project_id = 3;

UPDATE project_assignments SET supervisor_id = 1 WHERE assignment_id = 1;
UPDATE project_assignments SET supervisor_id = 1 WHERE assignment_id = 2;
UPDATE project_assignments SET supervisor_id = 3 WHERE assignment_id = 3;
UPDATE project_assignments SET supervisor_id = 5 WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;

UPDATE departments SET audit_trail_enabled = TRUE;
UPDATE projects SET archive_flag = FALSE;
UPDATE project_tasks SET created_by = 1 WHERE task_id IN (1, 2);
UPDATE project_tasks SET created_by = 3 WHERE task_id = 3;
UPDATE project_tasks SET created_by = 5 WHERE task_id = 4;

UPDATE project_assignments SET last_updated = CURRENT_TIMESTAMP;

ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN website_url TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;

UPDATE projects SET target_market = 'Internal' WHERE project_id = 1;
UPDATE projects SET target_market = 'Consumer' WHERE project_id = 2;
UPDATE projects SET target_market = 'Internal' WHERE project_id = 3;

UPDATE project_tasks SET tags = 'cloud,infrastructure' WHERE task_id = 1;
UPDATE project_tasks SET tags = 'cloud,db' WHERE task_id = 2;
UPDATE project_tasks SET tags = 'marketing,design' WHERE task_id = 3;
UPDATE project_tasks SET tags = 'hr,software' WHERE task_id = 4;

UPDATE project_assignments SET access_level = 5 WHERE assignment_id = 1;
UPDATE project_assignments SET access_level = 3 WHERE assignment_id = 2;
UPDATE project_assignments SET access_level = 2 WHERE assignment_id = 3;
UPDATE project_assignments SET access_level = 1 WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN degree_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN total_budget_spent NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN department_head_approval BOOLEAN DEFAULT FALSE;

UPDATE departments SET is_active = TRUE;
UPDATE projects SET total_budget_spent = 0.00;
UPDATE project_tasks SET is_milestone = TRUE WHERE task_id = 1;
UPDATE project_assignments SET department_head_approval = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET department_head_approval = FALSE WHERE assignment_id = 2;
UPDATE project_assignments SET department_head_approval = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET department_head_approval = TRUE WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN team_size_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_limit INTEGER;

UPDATE employees SET office_desk_number = 'A-101' WHERE employee_id = 1;
UPDATE employees SET office_desk_number = 'A-102' WHERE employee_id = 2;
UPDATE employees SET office_desk_number = 'B-201' WHERE employee_id = 3;
UPDATE employees SET office_desk_number = 'C-301' WHERE employee_id = 4;
UPDATE employees SET office_desk_number = 'A-202' WHERE employee_id = 5;

UPDATE projects SET team_size_estimate = 10 WHERE project_id = 1;
UPDATE projects SET team_size_estimate = 5 WHERE project_id = 2;
UPDATE projects SET team_size_estimate = 3 WHERE project_id = 3;

UPDATE project_assignments SET weekly_hours_limit = 40 WHERE assignment_id = 1;
UPDATE project_assignments SET weekly_hours_limit = 40 WHERE assignment_id = 2;
UPDATE project_assignments SET weekly_hours_limit = 20 WHERE assignment_id = 3;
UPDATE project_assignments SET weekly_hours_limit = 30 WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;

UPDATE departments SET division_name = 'Core Operations' WHERE department_id = 1;
UPDATE departments SET division_name = 'Growth' WHERE department_id = 2;
UPDATE departments SET division_name = 'Sales' WHERE department_id = 3;
UPDATE departments SET division_name = 'Admin' WHERE department_id = 4;
UPDATE departments SET division_name = 'Support' WHERE department_id = 5;

UPDATE projects SET client_name = 'Global Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Local Shop' WHERE project_id = 2;
UPDATE projects SET client_name = 'Internal' WHERE project_id = 3;

UPDATE project_tasks SET validation_code = 'V-001' WHERE task_id = 1;
UPDATE project_tasks SET validation_code = 'V-002' WHERE task_id = 2;
UPDATE project_tasks SET validation_code = 'V-003' WHERE task_id = 3;
UPDATE project_tasks SET validation_code = 'V-004' WHERE task_id = 4;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_sequence INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(3,2);

UPDATE departments SET is_profit_center = TRUE WHERE department_id IN (1, 3);
UPDATE projects SET priority_sequence = 1 WHERE project_id = 1;
UPDATE projects SET priority_sequence = 2 WHERE project_id = 2;
UPDATE projects SET priority_sequence = 3 WHERE project_id = 3;

UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 3;
UPDATE project_tasks SET complexity_score = 6 WHERE task_id = 4;

UPDATE project_assignments SET billing_rate_multiplier = 1.25 WHERE assignment_id = 1;
UPDATE project_assignments SET billing_rate_multiplier = 1.00 WHERE assignment_id = 2;
UPDATE project_assignments SET billing_rate_multiplier = 1.10 WHERE assignment_id = 3;
UPDATE project_assignments SET billing_rate_multiplier = 0.90 WHERE assignment_id = 4;

ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN language_requirement VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_threshold INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level_needed INTEGER;

UPDATE employees SET citizenship = 'USA';
UPDATE projects SET language_requirement = 'English';
UPDATE project_tasks SET error_threshold = 0;
UPDATE project_assignments SET skill_level_needed = 3;

ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_policy_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;

UPDATE employees SET background_check_status = 'Cleared';
UPDATE departments SET cost_center_code = 'CC-100';
UPDATE projects SET feedback_score = 5;
UPDATE project_tasks SET retry_policy_enabled = TRUE;
UPDATE project_assignments SET training_completed = TRUE;