DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('developer_one', 'dev1@example.com', 'Primary Developer');

INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Core platform development', 50000.00);
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Beta Project', 'Research and analytics', 25000.00);

INSERT INTO project_members (project_id, user_id, role, permissions) VALUES (1, 1, 'manager', 'admin');
INSERT INTO project_members (project_id, user_id, role, permissions) VALUES (1, 2, 'developer', 'read_write');
INSERT INTO project_members (project_id, user_id, role, permissions) VALUES (2, 2, 'developer', 'read_only');

INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 2, 'Database Schema Setup', 1, 10);
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 2, 'API Authentication', 2, 20);
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (2, 2, 'Data Aggregation', 3, 40);
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (2, 1, 'Report Generation', 1, 15);

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_image_url TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN metadata_info TEXT;

ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;

INSERT INTO users (username, email, bio) VALUES ('guest_user', 'guest@example.com', 'Temporary Access');
INSERT INTO users (username, email, bio) VALUES ('support_user', 'support@example.com', 'Support Team');

UPDATE projects SET status = 'active' WHERE name = 'Alpha Project';
UPDATE projects SET status = 'in_progress' WHERE name = 'Beta Project';

DELETE FROM project_tasks WHERE title = 'Report Generation' AND priority = 1;

UPDATE users SET is_active = TRUE WHERE username = 'admin_user';

INSERT INTO project_members (project_id, user_id, role, permissions) VALUES (2, 3, 'guest', 'read');

INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 'Cleanup Old Logs', 4, 5);

UPDATE users SET login_attempts = 0 WHERE login_attempts IS NULL;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN gender VARCHAR(20);
ALTER TABLE users ADD COLUMN nationality VARCHAR(50);

UPDATE projects SET budget = 60000.00 WHERE name = 'Alpha Project';

INSERT INTO projects (owner_id, name, description) VALUES (2, 'Gamma Project', 'Experimental features');

UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1 AND title = 'Database Schema Setup';

ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN daily_report_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN custom_theme VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN shift_start_time TIME;
ALTER TABLE project_members ADD COLUMN shift_end_time TIME;

ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_scheduled_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN log_entry_id INTEGER;

GRANT SELECT ON users TO service_app;
GRANT UPDATE (is_active, last_login) ON users TO service_app;
GRANT SELECT, INSERT ON project_tasks TO service_app;

UPDATE users SET email_verified = TRUE WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Initial Research', 2);