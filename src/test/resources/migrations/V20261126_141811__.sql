DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20)
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    last_updated TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    hours_allocated NUMERIC(10, 2)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NY-01', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (2, 'Sales', 'SF-02', 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 'active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 'active');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_experience, last_updated) VALUES (1, 101, 'Senior Backend Developer', ARRAY['PostgreSQL', 'Python', 'Docker'], 10, CURRENT_TIMESTAMP);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_experience, last_updated) VALUES (2, 102, 'Lead Sales Associate', ARRAY['CRM', 'Communication'], 5, CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, is_active) VALUES (500, 'Migration Project', '2023-01-01', '2024-12-31', 101, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (1001, 500, 'Database Schema Setup', 1, '2023-06-01 09:00:00', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to) VALUES (1002, 500, 'Documentation', 2, '2023-07-01 17:00:00', 101);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 500, 101, 'Lead', 40.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 500, 102, 'Support', 20.00);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN hobbies TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_role_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_id INTEGER;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN technical_debt_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_report_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_percent NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN language_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_key VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN bug_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_role_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN note_reference VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE projects ADD COLUMN marketing_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN relocation_package_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN task_tag_id INTEGER;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_matrix_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_project_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN progress_snapshot_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_type_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN organizational_tier INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN duration_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE projects ADD COLUMN business_value_score NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_id INTEGER;
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN strategic_goal_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_dependency_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_cycle_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_priority_weight NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE