DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_score INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO users (username, email, access_level, is_admin) VALUES ('john_doe', 'john@example.com', 5, TRUE);
INSERT INTO users (username, email, access_level) VALUES ('jane_smith', 'jane@example.com', 2);
INSERT INTO projects (project_name, department_id, start_date, status, priority_score) VALUES ('Alpha migration', 1, '2023-01-01', 'active', 10);
INSERT INTO projects (project_name, department_id, start_date, status, priority_score) VALUES ('Beta marketing', 2, '2023-02-01', 'planned', 5);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completion_percentage) VALUES (1, 'Initial Design', '2023-03-01', 100);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completion_percentage) VALUES (1, 'Alpha Test', '2023-06-01', 50);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE employee_profiles ADD COLUMN full_name VARCHAR(200);
ALTER TABLE project_milestones ALTER COLUMN due_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN secret_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN birth_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN note TEXT;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN capacity_utilization INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours_commitment INTEGER;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_expiry DATE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_ref_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN audit_log TEXT;
ALTER TABLE employee_profiles ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE projects ADD COLUMN completion_criteria TEXT;
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_preferences VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_protocol TEXT;
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN milestone_group VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE users ADD COLUMN two_factor_secret VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_country VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_milestones ADD COLUMN task_list_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN social_login_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE users ADD COLUMN user_role_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN reminder_date DATE;
ALTER TABLE employee_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN identity_provider_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_allocation_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN engagement_type VARCHAR(30);
ALTER TABLE users ADD COLUMN last_failed_attempt_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_milestones ADD COLUMN progress_notes TEXT;
ALTER TABLE employee_profiles ADD COLUMN security_badge_number VARCHAR(20)