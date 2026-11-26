DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    employee_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    theme_preference VARCHAR(50) DEFAULT 'light',
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_role VARCHAR(100),
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE,
    UNIQUE(project_id, employee_id)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Operations', 'OPS', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 'Senior Engineer', 95000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 'DevOps', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 'HR Manager', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 3, '2022-06-10', 'Marketing Lead', 80000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, job_title, salary) VALUES ('Edward', 'Franklin', 'edward@company.com', 4, '2018-02-14', 'Financial Analyst', 90000);

INSERT INTO projects (title, description, start_date, manager_id, priority_level) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, manager_id, priority_level) VALUES ('Employee Portal', 'New HR management portal', '2023-03-01', 3, 2);
INSERT INTO projects (title, description, start_date, manager_id, priority_level) VALUES ('Brand Refresh', 'Update company logo and site', '2023-05-15', 4, 3);
INSERT INTO projects (title, description, start_date, manager_id, priority_level) VALUES ('Annual Audit', 'Financial audit preparation', '2023-08-01', 5, 1);
INSERT INTO projects (title, description, start_date, manager_id, priority_level) VALUES ('Office Expansion', 'Renovate the main floor', '2023-09-01', 1, 2);

INSERT INTO project_milestones (project_id, milestone_name, due_date, notes) VALUES (1, 'Requirement Analysis', '2023-02-01', 'Initial phase');
INSERT INTO project_milestones (project_id, milestone_name, due_date, notes) VALUES (1, 'Data Migration', '2023-04-01', 'Moving production DB');
INSERT INTO project_milestones (project_id, milestone_name, due_date, notes) VALUES (2, 'Design Approval', '2023-04-01', 'UI/UX review');
INSERT INTO project_milestones (project_id, milestone_name, due_date, notes) VALUES (3, 'Logo Finalization', '2023-06-01', 'Graphic team task');
INSERT INTO project_milestones (project_id, milestone_name, due_date, notes) VALUES (4, 'Statement Collection', '2023-09-01', 'Internal audit');

INSERT INTO project_assignments (project_id, employee_id, assigned_role, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, assigned_role, hours_allocated) VALUES (1, 2, 'System Admin', 120);
INSERT INTO project_assignments (project_id, employee_id, assigned_role, hours_allocated) VALUES (2, 3, 'Project Lead', 80);
INSERT INTO project_assignments (project_id, employee_id, assigned_role, hours_allocated) VALUES (3, 4, 'Creative Lead', 200);
INSERT INTO project_assignments (project_id, employee_id, assigned_role, hours_allocated) VALUES (4, 5, 'Financial Analyst', 100);

INSERT INTO user_profiles (employee_id, bio, skills, is_admin) VALUES (1, 'Passionate about cloud tech', ARRAY['AWS', 'Terraform', 'Kubernetes'], TRUE);
INSERT INTO user_profiles (employee_id, bio, skills, is_admin) VALUES (2, 'Automation enthusiast', ARRAY['Python', 'Bash', 'Docker'], FALSE);
INSERT INTO user_profiles (employee_id, bio, skills, is_admin) VALUES (3, 'People focused', ARRAY['HR Law', 'Conflict Resolution'], FALSE);
INSERT INTO user_profiles (employee_id, bio, skills, is_admin) VALUES (4, 'Creativity meets data', ARRAY['SEO', 'Photoshop', 'Analytics'], FALSE);
INSERT INTO user_profiles (employee_id, bio, skills, is_admin) VALUES (5, 'Numbers are life', ARRAY['Excel', 'SQL', 'Financial Modeling'], FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_milestones ADD COLUMN description_short VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_manager_approval BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN bio_length_check INTEGER;
ALTER TABLE departments ADD COLUMN total_staff_capacity INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN quarterly_focus BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN milestone_color_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_cost_rate NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN security_question_index INTEGER;
ALTER TABLE departments ADD COLUMN internal_dns_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_external_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN sub_milestone_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN meeting_room_prefix VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_method VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN dependency_on_milestone_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN operational_hours_range VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_charter_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_utilization_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE departments ADD COLUMN payroll_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_code_id VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN user_security_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN task_id_list INTEGER[];
ALTER TABLE project_milestones ADD COLUMN milestone_sequence_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN regional_regulatory_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN milestone_manager_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_worked_actual INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_type_category VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN user_preference_json_blob TEXT;
ALTER TABLE departments ADD COLUMN access_control_group_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_annual_review_date DATE;
ALTER TABLE projects ADD COLUMN cross_departmental_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_priority_level INTEGER DEFAULT 3;
ALTER TABLE project_milestones ADD COLUMN documentation_version_string VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN profile_privacy_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_web_page_url TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN login_history_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN printer_pool_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_index_score INTEGER;
ALTER TABLE projects ADD COLUMN funding_source_description TEXT;
ALTER TABLE project_assignments ADD COLUMN task_dependency_id VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN critical_path_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_consumption_tier VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN intellectual_property_rights_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN workflow_status_id VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(100);