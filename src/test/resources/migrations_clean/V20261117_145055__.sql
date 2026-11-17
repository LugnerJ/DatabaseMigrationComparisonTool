DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_settings;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);
CREATE TABLE user_settings (
    setting_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    theme_preference VARCHAR(20) DEFAULT 'light',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    language_code VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(100),
    action_details TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    category_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_title VARCHAR(50)
);
CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    category_id INTEGER REFERENCES project_categories(category_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_settings TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
GRANT SELECT, INSERT, UPDATE ON system_projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON system_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_categories TO application_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON user_settings TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
GRANT SELECT ON system_projects TO reporting_user;
GRANT SELECT ON system_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON project_categories TO reporting_user;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE system_projects ADD COLUMN manager_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE project_categories ADD COLUMN created_by_user_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE user_profiles ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE system_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_settings ADD COLUMN timezone VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_tasks ADD COLUMN created_by_user_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_categories ADD COLUMN display_color VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE user_settings ADD COLUMN auto_save_interval INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE system_tasks ADD COLUMN priority_value VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE system_projects ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE project_categories ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE user_settings ADD COLUMN font_size INTEGER;
ALTER TABLE project_members ADD COLUMN department_name VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE audit_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE system_tasks ADD COLUMN parent_task_id INTEGER REFERENCES system_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reactions_json TEXT;
ALTER TABLE user_settings ADD COLUMN dashboard_layout_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE system_projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE user_profiles ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE system_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN fiscal_quarter VARCHAR(10);
ALTER TABLE project_categories ADD COLUMN sort_order INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE user_settings ADD COLUMN display_density VARCHAR(20);
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE system_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5,2);
ALTER TABLE project_categories ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE user_settings ADD COLUMN accessibility_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN lead_developer_id INTEGER REFERENCES user_profiles(user_id)