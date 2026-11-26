DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department_code VARCHAR(10),
    employment_years INTEGER,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500),
    description TEXT,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev_one', 'dev1@corp.com', 'Lead Developer');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Alpha Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Beta Integration', 75000.00, 'PLANNING');
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Database Schema Setup', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'API Endpoint Creation', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (2, 'Frontend Wireframes', 15);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Schema design looks solid.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Working on the authentication layer now.');
INSERT INTO project_assignments (user_id, project_id, role_description) VALUES (2, 1, 'Senior Developer');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_description TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN linked_account_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE task_comments ADD COLUMN metadata_json TEXT;
ALTER TABLE users ADD COLUMN custom_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);