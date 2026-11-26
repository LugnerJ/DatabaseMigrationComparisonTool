DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    action_type VARCHAR(100),
    log_details TEXT,
    performed_by INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN designation VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN remote_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN equipment_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skills_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN system_module VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN trace_id VARCHAR(100);

INSERT INTO users (username, email, role_name) VALUES ('admin', 'admin@org.com', 'admin');
INSERT INTO projects (project_name, start_date, status) VALUES ('Alpha', CURRENT_DATE, 'Active');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Initial Setup');
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_logs (project_id, action_type) VALUES (1, 'CREATE');

ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN completion_ratio NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_members ADD COLUMN contract_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN working_hours_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN review_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level_at_assignment INTEGER;
ALTER TABLE project_assignments ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE project_logs ADD COLUMN error_code INTEGER;
ALTER TABLE project_logs ADD COLUMN recovery_option TEXT;
ALTER TABLE project_logs ADD COLUMN manual_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN verification_hash VARCHAR(255);