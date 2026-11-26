DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS guest_viewer;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(1000) NOT NULL,
    priority_score INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2),
    note_details TEXT
);

GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users_system TO guest_viewer;
GRANT SELECT ON projects TO guest_viewer;
GRANT SELECT ON project_tasks TO guest_viewer;

INSERT INTO users_system (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users_system (username, email, access_level) VALUES ('dev_one', 'dev1@corp.com', 5);

INSERT INTO projects (project_name, description, budget, owner_id) 
VALUES ('Apollo', 'Deep space exploration database', 500000.00, 1);
INSERT INTO projects (project_name, description, budget, owner_id) 
VALUES ('Zeus', 'Cloud migration strategy', 250000.00, 1);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');

INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_score, status, estimated_hours) 
VALUES (1, 2, 'Setup Architecture', 10, 'in-progress', 40.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_score, status, estimated_hours) 
VALUES (1, 2, 'Database Optimization', 8, 'pending', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, task_title, priority_score, status, estimated_hours) 
VALUES (2, 1, 'Define Scope', 5, 'completed', 10.0);

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated DECIMAL(5, 2);
ALTER TABLE users_system ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN region_code INTEGER;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN preferences TEXT;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN estimated_roi DECIMAL(10, 4);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users_system ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_members ADD COLUMN active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE users_system ADD COLUMN social_security_hash VARCHAR(256);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN project_rank INTEGER;
ALTER TABLE users_system ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_system ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN governance_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(512);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users_system ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN legacy_migration_batch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_members ADD COLUMN assigned_node_id INTEGER;
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_members ADD COLUMN skill_level INTEGER;
ALTER TABLE users_system ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN billing_cycle_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_id INTEGER;
ALTER TABLE users_system ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_synced_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating DECIMAL(3, 2);
ALTER TABLE users_system ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_tags TEXT;
ALTER TABLE project_members ADD COLUMN project_specific_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN uptime_requirement_percentage DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(255);
ALTER TABLE project_members ADD COLUMN assigned_seat_number INTEGER;
ALTER TABLE users_system ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN accessibility_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN data_integrity_hash VARCHAR(128);
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE users_system ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE project_members ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN status_history TEXT;
ALTER TABLE projects ADD COLUMN traffic_volume_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_path VARCHAR(1024);
ALTER TABLE project_members ADD COLUMN workspace_id INTEGER;
ALTER TABLE users_system ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_members ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN data_residency_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN execution_flags INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_clearance_code VARCHAR(50);
ALTER TABLE users_system ADD COLUMN organization_unit_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id)