DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    performance_rating SMALLINT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level VARCHAR(20),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    complexity_score INTEGER,
    hours_estimated FLOAT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_days_accrued FLOAT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN profit_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN expense_account_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN administrative_assistant_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_first BOOLEAN;
ALTER TABLE departments ADD COLUMN daily_meeting_time TIME;
ALTER TABLE departments ADD COLUMN internal_audit_interval INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN resource_dependency_description TEXT;
ALTER TABLE project_milestones ADD COLUMN external_vendor_required BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_milestones ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN budget_impact_assessment NUMERIC(12, 2);
ALTER TABLE project_milestones ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN regression_testing_needed BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN documentation_updated_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN meeting_minutes_link VARCHAR(500);
ALTER TABLE employee_tasks ADD COLUMN task_priority_weight INTEGER;
ALTER TABLE employee_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE employee_tasks ADD COLUMN is_automated_task BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN testing_coverage_percentage FLOAT;
ALTER TABLE employee_tasks ADD COLUMN code_review_required BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN deployment_pipeline_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN documentation_reference_id VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated_per_week FLOAT;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level_required INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN onboarding_completed_date DATE;
ALTER TABLE project_assignments ADD COLUMN offboarding_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_feedback_collected BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN final_evaluation_score INTEGER;