DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(50),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title TEXT NOT NULL,
    priority_level INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON task_comments TO developer_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

INSERT INTO users (username, email, access_level) VALUES ('admin_root', 'admin@corp.com', 99);
INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha Infrastructure', 500000.00, '2023-01-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Beta Optimization', 250000.50, '2023-06-15');
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Initial Server Setup', 5);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Database Schema Design', 4);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (2, 'API Documentation', 2);

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO system_config (config_key, config_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO system_config (config_key, config_value) VALUES ('TIMEOUT_SECONDS', '30');
INSERT INTO system_config (config_key, config_value) VALUES ('MAINTENANCE_MODE', 'FALSE');

CREATE TABLE regional_offices (
    office_id SERIAL PRIMARY KEY,
    office_name VARCHAR(255),
    country_code CHAR(2),
    active_flag BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    skills_list TEXT
);

ALTER TABLE regional_offices ADD COLUMN street_address VARCHAR(255);
ALTER TABLE regional_offices ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN resume_text TEXT;
ALTER TABLE employee_profiles ADD COLUMN graduation_year INTEGER;

CREATE TABLE department_stats (
    dept_id SERIAL PRIMARY KEY,
    headcount INTEGER,
    yearly_budget NUMERIC(20, 2),
    fiscal_year INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE
);

CREATE TABLE software_versions (
    version_id SERIAL PRIMARY KEY,
    version_label VARCHAR(50),
    release_date DATE,
    is_stable BOOLEAN
);

CREATE TABLE hardware_inventory (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    purchase_date DATE,
    assigned_to INTEGER REFERENCES users(user_id)
);

INSERT INTO software_versions (version_label, release_date, is_stable) VALUES ('v1.0.0', '2023-01-01', TRUE);
INSERT INTO software_versions (version_label, release_date, is_stable) VALUES ('v1.1.0', '2023-07-01', TRUE);

ALTER TABLE hardware_inventory ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE hardware_inventory ADD COLUMN model_number VARCHAR(100);

CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contact_email VARCHAR(255)
);

CREATE TABLE service_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_id INTEGER REFERENCES vendor_contacts(vendor_id),
    expiry_date DATE
);

CREATE TABLE notification_settings (
    user_id INTEGER REFERENCES users(user_id),
    email_enabled BOOLEAN,
    sms_enabled BOOLEAN
);

CREATE TABLE error_logs (
    error_id SERIAL PRIMARY KEY,
    error_code INTEGER,
    error_message TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE session_data (
    session_id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    last_access TIMESTAMP WITH TIME ZONE
);

ALTER TABLE session_data ADD COLUMN user_agent TEXT;
ALTER TABLE session_data ADD COLUMN browser_info TEXT;