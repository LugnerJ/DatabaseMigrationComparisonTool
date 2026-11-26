DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_lead;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code INTEGER,
    security_level INTEGER,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    status VARCHAR(50),
    priority_rank INTEGER,
    organization_unit VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_complexity_score INTEGER,
    task_category VARCHAR(100),
    is_completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT,
    milestone_marker BOOLEAN
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(255),
    join_date DATE,
    access_token_id VARCHAR(100),
    permissions_mask INTEGER,
    is_lead BOOLEAN
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON projects TO task_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO task_lead;

ALTER TABLE projects ADD COLUMN version_hash VARCHAR(64);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);

INSERT INTO users_profiles (username, email, department_code, security_level) VALUES ('admin_user', 'admin@corp.internal', 101, 10);
INSERT INTO users_profiles (username, email, department_code, security_level) VALUES ('manager_one', 'manager1@corp.internal', 202, 5);
INSERT INTO projects (project_name, budget, status, organization_unit) VALUES ('Cloud Migration', 50000.00, 'IN_PROGRESS', 'IT_OPS');
INSERT INTO projects (project_name, budget, status, organization_unit) VALUES ('Database Refactor', 25000.00, 'PLANNING', 'DBA_TEAM');
INSERT INTO project_tasks (task_title, project_id, task_complexity_score, task_category) VALUES ('Setup RDS', 1, 8, 'INFRA');
INSERT INTO project_tasks (task_title, project_id, task_complexity_score, task_category) VALUES ('Optimize Indexes', 2, 5, 'MAINTENANCE');
INSERT INTO project_tasks (task_title, project_id, task_complexity_score, task_category) VALUES ('Migration Scripting', 1, 9, 'DEVELOPMENT');
INSERT INTO project_tasks (task_title, project_id, task_complexity_score, task_category) VALUES ('Security Audit', 2, 7, 'SECURITY');
INSERT INTO project_tasks (task_title, project_id, task_complexity_score, task_category) VALUES ('Schema Cleanup', 2, 4, 'MAINTENANCE');
INSERT INTO project_members (project_id, user_id, role_description, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_members (project_id, user_id, role_description, is_lead) VALUES (2, 2, 'Senior DBA', TRUE);

ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN password_last_rotated TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN lockout_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_gate BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_review_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN expiration_date TIMESTAMP;

INSERT INTO users_profiles (username, email, department_code, security_level) VALUES ('guest_user', 'guest@corp.internal', 999, 1);
INSERT INTO projects (project_name, budget, status, organization_unit) VALUES ('Research Phase', 0.00, 'PROPOSAL', 'RND');
INSERT INTO project_tasks (task_title, project_id, task_complexity_score, task_category) VALUES ('Market Analysis', 3, 2, 'RND');
INSERT INTO project_members (project_id, user_id, role_description, is_lead) VALUES (3, 3, 'Guest Researcher', FALSE);

ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assignment_priority INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN home_office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN contractual_hours_per_week INTEGER;
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimation_accuracy_percent NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN access_key_rotation_date TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN user_notes TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN profile_visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_rating VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_exit_date TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deployment_gate_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN internal_access_token VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN legacy_project_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_automation_script_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN clearance_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN profile_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_reference_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN data_processing_location VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_work_permitted BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN storage_bucket_uri VARCHAR(500);
ALTER TABLE project_members ADD COLUMN weekly_report_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN registration_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN cloud_resource_id VARCHAR(200);
ALTER TABLE project_members ADD COLUMN auto_renewal_agreement BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN terms_accepted_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN service_level_agreement_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_wiki_access BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN vacation_coverage_user_id INTEGER;