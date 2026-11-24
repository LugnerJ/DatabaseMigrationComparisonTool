DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS report_user;
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_rank INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER DEFAULT 1,
    project_manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date DATE,
    status_code VARCHAR(20) DEFAULT 'PENDING',
    priority_score INTEGER DEFAULT 0
);
CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON company_departments TO analyst_user;
GRANT SELECT ON users_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO editor_role;
GRANT manager_role TO editor_role;
GRANT editor_role TO report_user;
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO users_profiles (username, email_address, department_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO users_profiles (username, email_address, department_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO projects (project_title, start_date, department_id, project_manager_id) VALUES ('Database Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_title, start_date, department_id, project_manager_id) VALUES ('Brand Refresh', '2023-02-01', 2, 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status_code) VALUES (1, 'Schema design', 1, '2023-03-01', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status_code) VALUES (1, 'Data integrity tests', 1, '2023-04-01', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, status_code) VALUES (2, 'Design new logos', 2, '2023-05-01', 'PENDING');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 2, 'Creative Director');
ALTER TABLE users_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE project_tasks RENAME COLUMN task_description TO task_name;
ALTER TABLE projects RENAME COLUMN project_title TO project_name;
ALTER TABLE users_profiles RENAME COLUMN email_address TO contact_email;
ALTER TABLE company_departments RENAME COLUMN department_name TO dept_name;
ALTER TABLE project_members RENAME COLUMN role_description TO member_role;
ALTER TABLE users_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'OPEN';
ALTER TABLE company_departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE users_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority_score SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ALTER COLUMN office_location SET DEFAULT 'HQ';
ALTER TABLE users_profiles ALTER COLUMN internal_rank SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN assigned_to DROP DEFAULT;
ALTER TABLE projects ALTER COLUMN project_manager_id DROP DEFAULT;
ALTER TABLE users_profiles ALTER COLUMN department_id DROP DEFAULT;
ALTER TABLE project_members ALTER COLUMN project_id DROP DEFAULT;
ALTER TABLE project_tasks ALTER COLUMN project_id DROP DEFAULT;
ALTER TABLE company_departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50) DEFAULT 'ACTIVE';
ALTER TABLE users_profiles ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN country_origin VARCHAR(50) DEFAULT 'USA';
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'EN';
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'LOW';
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE project_tasks ADD COLUMN blockers VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN time_off_days INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE company_departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE project_members ADD COLUMN department_assignment_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_participation_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN hq_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_assigned_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN salary_tier INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN building_id INTEGER;
ALTER TABLE project_members ADD COLUMN status_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN certification_date DATE;
ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
ALTER TABLE company_departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_user_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget_used NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE users_profiles ADD COLUMN remote_work_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN primary_service VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_wiki_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN skill_set_array_desc TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN head_office_address TEXT;
ALTER TABLE project_members ADD COLUMN entry_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_id INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE company_departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN active_participation_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_description_long TEXT;
ALTER TABLE users_profiles ADD COLUMN access_roles_list VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN internal_website_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN mentor_user_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_policy_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN work_log_json_data TEXT;
ALTER TABLE company_departments ADD COLUMN legal_registration_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_score INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN legacy_system_id VARCHAR(50)