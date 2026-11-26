DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_manager;
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_auth(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_auth(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50),
    due_date TIMESTAMP,
    updated_at TIMESTAMP
);
INSERT INTO users_auth (username, email, access_level) VALUES ('admin_user', 'admin@internal.corp', 10);
INSERT INTO users_auth (username, email, access_level) VALUES ('dev_user', 'dev@internal.corp', 5);
INSERT INTO projects (name, description, budget, start_date, end_date, owner_id) VALUES ('Alpha Project', 'Core infrastructure', 50000.00, '2023-01-01', '2024-12-31', 1);
INSERT INTO projects (name, description, budget, start_date, end_date, owner_id) VALUES ('Beta Project', 'Research and Development', 25000.50, '2023-06-01', '2025-06-01', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status) VALUES (1, 2, 'Setup Cluster', 'Configure nodes', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status) VALUES (1, 2, 'Database Migration', 'Run initial scripts', 2, 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, status) VALUES (2, 2, 'Prototype UI', 'React frontend', 3, 'PENDING');
GRANT SELECT, INSERT, UPDATE ON users_auth TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN profile_data TEXT;
ALTER TABLE users_auth ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN manager_notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN external_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN language_code VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN vacation_dates TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN internal_log_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qrcode_data TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_auth ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN city VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE users_auth ADD COLUMN birth_date DATE;
ALTER TABLE users_auth ADD COLUMN sso_provider VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN login_attempts INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN custom_metadata TEXT;
ALTER TABLE users_auth ADD COLUMN password_last_updated TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN force_password_change BOOLEAN;
ALTER TABLE users_auth ADD COLUMN account_locked BOOLEAN;
ALTER TABLE projects ADD COLUMN classification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_seat_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cache_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN expiry_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN source_ip VARCHAR(50)