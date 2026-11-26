DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reporter;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_manager;

GRANT SELECT ON users TO app_user_reporter;
GRANT SELECT ON projects TO app_user_reporter;
GRANT SELECT ON project_tasks TO app_user_reporter;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_01', 'dev01@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_02', 'dev02@example.com');
INSERT INTO users (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO users (username, email) VALUES ('client_user', 'client@example.com');

INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Project Alpha', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Project Beta', 75000.00, '2023-06-01', 4);

INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (1, 'Database Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (1, 'API Integration', 2, 40);
INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (2, 'Frontend Development', 1, 60);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial schema looks good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Adding indexes to tables');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Backend Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN employee_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN edits_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_date DATE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(255);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);