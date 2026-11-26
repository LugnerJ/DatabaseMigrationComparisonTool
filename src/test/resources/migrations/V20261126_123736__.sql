DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user_db;
CREATE USER application_user_db WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    profile_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(50) DEFAULT 'INITIALIZED'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users_system(user_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(100),
    tags TEXT,
    notes TEXT,
    version_number INTEGER DEFAULT 1
);
INSERT INTO users_system (username, email, profile_data) VALUES ('admin_user', 'admin@example.com', 'System Administrator Account');
INSERT INTO projects (project_name, description, budget) VALUES ('Alpha', 'Core System Migration', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Beta', 'UI Refresh', 25000.00);
INSERT INTO project_members (user_id, project_id, role_name) SELECT u.user_id, p.project_id, 'Lead' FROM users_system u, projects p WHERE u.username = 'admin_user' AND p.project_name = 'Alpha';
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Database Schema Normalization', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Audit Logging Setup', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (2, 'Design System Implementation', 80);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (2, 'Accessibility Compliance Check', 15);
GRANT SELECT, INSERT, UPDATE ON users_system TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_db;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_level INTEGER;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE users_system ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE project_members ADD COLUMN primary_contact BOOLEAN;
ALTER TABLE users_system ADD COLUMN access_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_held VARCHAR(100);
ALTER TABLE users_system ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE users_system ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_ref VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_members ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE users_system ADD COLUMN training_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE users_system ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN monitoring_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_rights_template VARCHAR(50);
ALTER TABLE users_system ADD COLUMN password_reset_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN location_id INTEGER;
ALTER TABLE users_system ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE project_members ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE users_system ADD COLUMN social_security_number_hash VARCHAR(128);
ALTER TABLE project_tasks ADD COLUMN artifact_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN biometric_signature_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN execution_environment_id INTEGER;
ALTER TABLE projects ADD COLUMN recovery_point_objective_mins INTEGER;
ALTER TABLE project_members ADD COLUMN desk_location VARCHAR(20);
ALTER TABLE users_system ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN recovery_time_objective_mins INTEGER;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN incident_priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_control_repo_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hardware_provisioned BOOLEAN;
ALTER TABLE users_system ADD COLUMN direct_report_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_tasks ADD COLUMN deployment_group_id INTEGER;
ALTER TABLE projects ADD COLUMN software_stack_id INTEGER;
ALTER TABLE project_members ADD COLUMN license_key VARCHAR(100);
ALTER TABLE users_system ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN release_schedule_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_contribution_score INTEGER;
ALTER TABLE users_system ADD COLUMN skill_set_array_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_owner_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_start_access_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN api_gateway_endpoint VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_revocation_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN login_attempts_failed INTEGER;
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE projects ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE project_members ADD COLUMN project_end_access_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN account_locked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_start_time TIME;
ALTER TABLE project_members ADD COLUMN clearance_level_id INTEGER;
ALTER TABLE users_system ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_end_time TIME;
ALTER TABLE project_members ADD COLUMN authorized_by_user_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN federated_identity_provider VARCHAR(50)