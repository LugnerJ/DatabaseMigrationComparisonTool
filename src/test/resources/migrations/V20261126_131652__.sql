DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_service_user;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE users_metadata (
    meta_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    key_name VARCHAR(100),
    key_value TEXT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON app_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO app_service_user;
GRANT SELECT, INSERT ON system_logs TO app_service_user;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (owner_id, title, budget) VALUES (1, 'Alpha Project', 50000.00);
INSERT INTO projects (owner_id, title, budget) VALUES (1, 'Beta Project', 75000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Frontend Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'API Documentation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Security Audit', 3);
INSERT INTO users_metadata (user_id, key_name, key_value) VALUES (1, 'theme', 'dark');
INSERT INTO users_metadata (user_id, key_name, key_value) VALUES (1, 'notifications', 'enabled');
INSERT INTO system_logs (event_type, event_message) VALUES ('INFO', 'Migration initialized');
INSERT INTO system_logs (event_type, event_message) VALUES ('INFO', 'User app_service_user created');
INSERT INTO system_logs (event_type, event_message) VALUES ('INFO', 'Tables created successfully');
INSERT INTO system_logs (event_type, event_message) VALUES ('INFO', 'Permissions granted to app_service_user');
INSERT INTO system_logs (event_type, event_message) VALUES ('INFO', 'Initial test data populated');
INSERT INTO system_logs (event_type, event_message) VALUES ('INFO', 'Migration cleanup completed');
ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users_metadata ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE app_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE system_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE app_users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_metadata ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN location VARCHAR(200);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE app_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE users_metadata ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE app_users ADD COLUMN two_fa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE system_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN reference_code VARCHAR(50);
ALTER TABLE app_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE app_users ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE app_users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE app_users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE projects ADD COLUMN contract_id INTEGER;
ALTER TABLE app_users ADD COLUMN secret_question TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE app_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE app_users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE app_users ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE app_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_script_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE app_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN operational_cost_code VARCHAR(50);
ALTER TABLE app_users ADD COLUMN site_access_rights INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE app_users ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE app_users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE app_users ADD COLUMN home_address TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE app_users ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE projects ADD COLUMN software_requirements TEXT;
ALTER TABLE app_users ADD COLUMN license_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN subtask_list TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE app_users ADD COLUMN profile_visibility VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN urgency_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_completion_date TIMESTAMP;
ALTER TABLE app_users ADD COLUMN office_building_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_budget_cost NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE app_users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(255);
ALTER TABLE app_users ADD COLUMN user_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE app_users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER