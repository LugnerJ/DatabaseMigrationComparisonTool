DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member',
    last_login TIMESTAMP,
    department VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users(user_id),
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    changed_by INT REFERENCES users(user_id),
    change_type VARCHAR(50),
    previous_value TEXT,
    new_value TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_history TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, completion_percentage, actual_hours) ON tasks TO developer_user;
GRANT INSERT ON task_history TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE users ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE users ADD COLUMN salary_level INT;
ALTER TABLE users ADD COLUMN supervisor_id INT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(200);

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN public_notes TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN quality_rating INT;
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);

ALTER TABLE task_history ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_history ADD COLUMN ip_address VARCHAR(50);
ALTER TABLE task_history ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE task_history ADD COLUMN device_type VARCHAR(50);
ALTER TABLE task_history ADD COLUMN request_source VARCHAR(100);
ALTER TABLE task_history ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN diff_summary TEXT;
ALTER TABLE task_history ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE task_history ADD COLUMN approval_id INT;
ALTER TABLE task_history ADD COLUMN log_level VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN thread_root_id INT;
ALTER TABLE task_comments ADD COLUMN mentions_data TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN read_by_users TEXT;
ALTER TABLE task_comments ADD COLUMN access_level VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN reports_to_id INT;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;