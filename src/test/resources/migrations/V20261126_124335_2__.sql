DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE admin_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (name, description, owner_id, budget) VALUES ('Migration Alpha', 'Database architecture upgrade', 1, 50000.00);
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, assigned_to, title, deadline) VALUES (1, 1, 'Initial Schema Design', CURRENT_TIMESTAMP + INTERVAL '7 days');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN address TEXT;
ALTER TABLE users_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN social_security_number_hash VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(50);

ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE project_members ADD COLUMN resource_allocation_percent INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set_primary VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hourly_rate_cost NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN security_clearance_level VARCHAR(50);

ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_group_id INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN backup_retention_days INTEGER;

ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE users_profiles ADD COLUMN salt_value VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE users_profiles ADD COLUMN reference_token VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN audit_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN linked_document_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN work_order_number VARCHAR(100);

ALTER TABLE project_members ADD COLUMN contract_expiry DATE;
ALTER TABLE project_members ADD COLUMN office_desk_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN medical_clearance_date DATE;
ALTER TABLE project_members ADD COLUMN training_completion_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN travel_authorization_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN laptop_asset_tag VARCHAR(100);
ALTER TABLE project_members ADD COLUMN physical_access_card_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN emergency_exit_plan_id INTEGER;