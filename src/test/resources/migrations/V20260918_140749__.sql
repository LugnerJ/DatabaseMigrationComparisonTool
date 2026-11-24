DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP USER IF EXISTS application_service_user;
CREATE USER application_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    bio_text TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    head_count_limit INTEGER,
    established_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    priority_level INTEGER DEFAULT 1,
    description_notes TEXT,
    confidential_flag BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    dependency_task_id INTEGER
);
INSERT INTO company_departments (department_name, office_location, budget_allocation, head_count_limit, established_date) VALUES ('Engineering', 'Building A', 500000.00, 50, '2020-01-01');
INSERT INTO company_departments (department_name, office_location, budget_allocation, head_count_limit, established_date) VALUES ('Research', 'Building B', 750000.00, 30, '2021-06-15');
INSERT INTO user_profiles (username, email_address) VALUES ('admin_user', 'admin@company.com');
INSERT INTO user_profiles (username, email_address) VALUES ('dev_user', 'dev@company.com');
INSERT INTO projects (project_name, department_id, start_date, priority_level) VALUES ('Cloud Migration', 1, '2023-10-01', 5);
INSERT INTO projects (project_name, department_id, start_date, priority_level) VALUES ('AI Research', 2, '2023-11-15', 10);
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Setup Kubernetes', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Data Backup', 20);
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_service_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_service_user;
ALTER TABLE user_profiles ADD COLUMN internal_code UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN region_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN alternative_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE company_departments ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN password_hash_v2 VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE company_departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE company_departments ADD COLUMN business_unit_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_members ADD COLUMN access_level_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN operation_mode VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN location_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_members ADD COLUMN team_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assignment_priority INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN site_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_members ADD COLUMN work_shift_pattern VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN recovery_phone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE company_departments ADD COLUMN hq_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE project_members ADD COLUMN skill_set_tag VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN closure_date DATE;
ALTER TABLE company_departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_contact_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE company_departments ADD COLUMN building_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_members ADD COLUMN notes_commentary TEXT;
ALTER TABLE user_profiles ADD COLUMN account_locked_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN entry_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN secret_question_answer VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_level INTEGER;
ALTER TABLE projects ADD COLUMN base_budget_amount NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN project_role_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE company_departments ADD COLUMN floor_plan_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN client_reference_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_expiry_date DATE;
ALTER TABLE user_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE company_departments ADD COLUMN status_indicator VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN manager_approval_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN storage_bucket_path VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN zone_identifier VARCHAR(10);
ALTER TABLE projects ADD COLUMN global_id_string VARCHAR(255);
ALTER TABLE project_members ADD COLUMN capacity_utilization_percent INTEGER;
ALTER TABLE user_profiles ADD COLUMN password_change_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN architecture_diagram_url VARCHAR(1024);
ALTER TABLE project_members ADD COLUMN security_verification_code VARCHAR(64);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_type_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN organization_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_members ADD COLUMN shift_rotation_id VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN biometric_id_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN incident_reference_id VARCHAR(50)