DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_editor;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    joined_date DATE
);
INSERT INTO users_app (user_id, username, email) VALUES (1, 'admin_user', 'admin@example.com');
INSERT INTO users_app (user_id, username, email) VALUES (2, 'editor_user', 'editor@example.com');
INSERT INTO projects (project_id, project_name, status) VALUES (101, 'Alpha Project', 'active');
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (501, 101, 'Setup DB', 1);
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (1, 101, 1, 'Manager');
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_app ADD COLUMN address VARCHAR(500);
ALTER TABLE users_app ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users_app ADD COLUMN country_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN permission_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(20);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT, UPDATE ON TABLE tasks TO app_user_editor;
GRANT SELECT ON TABLE projects TO app_user_editor;
GRANT SELECT ON TABLE project_members TO app_user_editor;
GRANT SELECT ON TABLE users_app TO app_user_editor;
ALTER TABLE projects ADD COLUMN audit_log_id INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN meta_data TEXT;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE tasks ADD COLUMN alert_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN time_spent INTEGER;
ALTER TABLE users_app ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE users_app ADD COLUMN account_status VARCHAR(50);
ALTER TABLE users_app ADD COLUMN department_id INTEGER;
ALTER TABLE users_app ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_tasks_count INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN end_of_service_date DATE;
ALTER TABLE projects ADD COLUMN last_modified_by INTEGER;
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN validation_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN approver_id INTEGER;
ALTER TABLE tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE tasks ADD COLUMN archive_reason TEXT;
ALTER TABLE users_app ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users_app ADD COLUMN reset_token VARCHAR(255);
ALTER TABLE users_app ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE users_app ADD COLUMN display_name VARCHAR(200);
ALTER TABLE users_app ADD COLUMN preferences_json TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE project_members ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN start_time TIME;
ALTER TABLE project_members ADD COLUMN end_time TIME;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN notification_pref VARCHAR(50);
ALTER TABLE projects ADD COLUMN view_template VARCHAR(50);
ALTER TABLE tasks ADD COLUMN color_label VARCHAR(10);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE tasks ADD COLUMN points INTEGER;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE users_app ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users_app ADD COLUMN date_format VARCHAR(50);
ALTER TABLE users_app ADD COLUMN theme_name VARCHAR(50);
ALTER TABLE users_app ADD COLUMN language_code VARCHAR(10);
ALTER TABLE users_app ADD COLUMN notifications_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN grade_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_active_duty BOOLEAN;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;