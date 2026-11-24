DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences_data TEXT,
    profile_summary TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100),
    metadata_info TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date DATE,
    priority_rank INTEGER,
    completion_percentage INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE,
    task_type VARCHAR(50),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO users (username, email, profile_summary) VALUES ('admin_user', 'admin@internal.corp', 'System Administrator Account');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Initial Migration Project', 1, 50000.00, 'Active');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Project Manager');
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Setup Database Infrastructure', 1);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Configure User Permissions', 2);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Validate Table Schemas', 3);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Run Initial Load Test', 4);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Generate Migration Documentation', 5);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Review Security Settings', 6);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Implement Backup Routine', 7);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Test Recovery Procedures', 8);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Integrate Authentication Module', 9);
INSERT INTO project_tasks (project_id, task_title, priority_rank) VALUES (1, 'Final System Handover', 10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address_info TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN language_locale VARCHAR(10);
ALTER TABLE projects ADD COLUMN tags_data TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE users ADD COLUMN bio_content TEXT;
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE projects ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN contract_id INTEGER;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN impact_summary TEXT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_identifier VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN location_region VARCHAR(100);
ALTER TABLE users ADD COLUMN verification_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN start_assignment_date DATE;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN end_assignment_date DATE;
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN board_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE users ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN hidden_from_dashboard BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN temporary_access_until TIMESTAMP;
ALTER TABLE users ADD COLUMN password_expiry_date DATE;
ALTER TABLE projects ADD COLUMN auto_close_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_field_1 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN office_building VARCHAR(100);
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_field_2 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN desk_number VARCHAR(20);
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN custom_field_3 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN training_completed_date DATE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN data_retention_policy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN custom_field_4 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 1);
ALTER TABLE users ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN auto_archive_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN custom_field_5 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skill_set_tags TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN lifecycle_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN custom_field_6 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN organization_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_field_7 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN custom_field_8 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN equipment_issued_list TEXT;
ALTER TABLE users ADD COLUMN secondary_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN visibility_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN custom_field_9 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_notes TEXT;
ALTER TABLE users ADD COLUMN preferred_unit_system VARCHAR(20);
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN custom_field_10 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN project_participation_status VARCHAR(50);
ALTER TABLE users ADD COLUMN system_role VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_members ADD COLUMN status_reason_code VARCHAR(20)