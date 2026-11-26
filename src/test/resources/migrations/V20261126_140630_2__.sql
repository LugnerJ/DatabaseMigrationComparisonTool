DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    base_salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE employees ADD COLUMN remote_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN workspace_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN completed_milestones INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN dev_environment_setup_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN documentation_updated BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN jira_story_points INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN logs_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN urgency_factor INTEGER;
ALTER TABLE tasks ADD COLUMN error_rate_percentage FLOAT;
ALTER TABLE tasks ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN physical_address_line1 VARCHAR(100);
ALTER TABLE departments ADD COLUMN physical_address_line2 VARCHAR(100);
ALTER TABLE departments ADD COLUMN city VARCHAR(50);
ALTER TABLE departments ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN country_code CHAR(2);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN department_alias VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);

ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN daily_rate_multiplier FLOAT;
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN physical_access_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN software_license_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN handoff_date DATE;
ALTER TABLE project_assignments ADD COLUMN exit_survey_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_tracking_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group_name VARCHAR(50)