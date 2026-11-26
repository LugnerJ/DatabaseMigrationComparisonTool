DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;
CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE db_user_alpha WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE db_user_beta WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT viewer_role TO db_user_beta;
GRANT manager_role TO db_user_alpha;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 92000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', '2019-11-05', 2, 60000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id) VALUES (5001, 'Database Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id) VALUES (5002, 'Cloud Transition', '2023-06-01', '2024-06-01', 'PLANNED', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (10001, 5001, 'Schema Design', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (10002, 5001, 'Data Mapping', 2, 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (10003, 5002, 'API Integration', 1, 101);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1, 101, 5001, 'Lead Architect', 40);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (2, 102, 5001, 'Data Engineer', 30);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (3, 103, 5002, 'Marketing Lead', 10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN department_contribution_percentage INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN stakeholders_count INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN soft_skills_required TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN travel_availability BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN external_website_url TEXT;
ALTER TABLE departments ADD COLUMN is_subsidized BOOLEAN;
ALTER TABLE projects ADD COLUMN climate_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_goals TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN billable_hours_ytd INTEGER;
ALTER TABLE project_assignments ADD COLUMN holiday_override BOOLEAN;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost_impact NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN automation_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE employees ADD COLUMN hobby_interest VARCHAR(100);
ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN architecture_board_approval BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN data_privacy_review BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN compliance_training_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN security_clearance_verified BOOLEAN;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN technical_debt_added BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN career_path_tier INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_accounting_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN peer_feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_key_card_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN client_representative_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_reproduction_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN regression_suite_updated BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN expense_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_manager_approval_date DATE;