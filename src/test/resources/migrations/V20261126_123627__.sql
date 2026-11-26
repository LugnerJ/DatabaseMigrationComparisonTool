DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name TEXT NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    status TEXT
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    milestone_name TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 2, 60000);
INSERT INTO projects (proj_name, budget, status) VALUES ('Cloud Migration', 500000, 'In Progress');
INSERT INTO projects (proj_name, budget, status) VALUES ('HR Portal', 100000, 'Planned');
INSERT INTO project_milestones (proj_id, milestone_name, due_date) VALUES (1, 'Initial Analysis', '2024-06-01');
INSERT INTO project_milestones (proj_id, milestone_name, due_date) VALUES (1, 'Deployment', '2024-12-01');
INSERT INTO project_tasks (proj_id, task_description, assigned_to, priority) VALUES (1, 'Setup AWS environment', 1, 1);
INSERT INTO project_tasks (proj_id, task_description, assigned_to, priority) VALUES (1, 'Database migration', 1, 2);
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (2, 2, 'HR Lead');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ADD COLUMN department_head TEXT;
ALTER TABLE projects ADD COLUMN created_by TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN status TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE project_milestones ADD COLUMN verification_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate INTEGER;
ALTER TABLE project_tasks ADD COLUMN start_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE departments ADD COLUMN region_office TEXT;
ALTER TABLE project_assignments ADD COLUMN access_rights TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_id TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE employees ADD COLUMN badge_number TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_milestones ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_verification TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_last_four TEXT;
ALTER TABLE departments ADD COLUMN tax_id_number TEXT;
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN bug_tracking_id TEXT;
ALTER TABLE projects ADD COLUMN internal_project_code TEXT;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE departments ADD COLUMN primary_language TEXT;
ALTER TABLE project_milestones ADD COLUMN milestone_type TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE departments ADD COLUMN email_alias TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN industry_sector TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE departments ADD COLUMN operational_status TEXT;
ALTER TABLE project_milestones ADD COLUMN sign_off_by TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN cost_code TEXT;
ALTER TABLE project_milestones ADD COLUMN milestone_group TEXT;
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE departments ADD COLUMN business_unit TEXT;
ALTER TABLE project_assignments ADD COLUMN work_location TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN arch_status TEXT;
ALTER TABLE employees ADD COLUMN previous_employer TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_point TEXT;
ALTER TABLE projects ADD COLUMN impact_score INTEGER;
ALTER TABLE employees ADD COLUMN background_check_status TEXT;
ALTER TABLE departments ADD COLUMN reporting_line TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN;
ALTER TABLE projects ADD COLUMN delivery_method TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE project_milestones ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE projects ADD COLUMN exit_criteria TEXT;
ALTER TABLE employees ADD COLUMN time_zone TEXT;
ALTER TABLE departments ADD COLUMN parent_org_name TEXT;
ALTER TABLE project_assignments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_level TEXT