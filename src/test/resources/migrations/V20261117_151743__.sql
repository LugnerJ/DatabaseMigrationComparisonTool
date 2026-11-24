DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    profile_data TEXT,
    last_login TIMESTAMP,
    internal_code VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'pending',
    priority INTEGER DEFAULT 0,
    department TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    task_type TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role TEXT,
    assigned_by INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO task_worker;
GRANT SELECT ON projects TO task_worker;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON tasks TO task_worker;
GRANT SELECT, INSERT ON task_comments TO task_worker;

INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Alpha Project', 1, 50000.00, 'active');
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);

INSERT INTO users (username, email) VALUES ('mngr_one', 'mngr@corp.com');
INSERT INTO users (username, email) VALUES ('wrkr_one', 'wrkr@corp.com');
INSERT INTO projects (project_name, manager_id) VALUES ('Beta Project', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Beta Phase 1', 3);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting the implementation phase');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 3, 'Awaiting final approval on design');

ALTER TABLE users ADD COLUMN last_audit TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN notification_preference TEXT DEFAULT 'email';
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE users ADD COLUMN temporary_access_code TEXT;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN theme_preference TEXT DEFAULT 'light';

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_reference_id TEXT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contact_email TEXT;
ALTER TABLE projects ADD COLUMN secondary_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN public_note TEXT;
ALTER TABLE projects ADD COLUMN compliance_level TEXT;
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;

ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_sync_time TIMESTAMP;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE tasks ADD COLUMN manager_feedback TEXT;
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;

ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_json TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN language_code TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flagged_reason TEXT;
ALTER TABLE task_comments ADD COLUMN modification_timestamp TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN project_hours_allocated NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN access_scope TEXT;
ALTER TABLE project_assignments ADD COLUMN effective_date DATE;
ALTER TABLE project_assignments ADD COLUMN expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(15,2);
ALTER TABLE project_assignments ADD COLUMN work_location TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN security_clearance TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_manager TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT