DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date TIMESTAMP,
    access_level TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT,
    priority INTEGER,
    status TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_date TIMESTAMP
);

CREATE TABLE user_projects (
    mapping_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE users ADD COLUMN external_id UUID;
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_label TEXT;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_projects TO application_user;

GRANT SELECT ON users TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;

INSERT INTO users (username, email, created_at, role_level) VALUES ('admin', 'admin@sys.local', CURRENT_TIMESTAMP, 10);
INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha', 10000.00, '2023-01-01');

ALTER TABLE projects RENAME COLUMN department_code TO dept_id;
ALTER TABLE users RENAME COLUMN phone_number TO contact_number;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    performed_by TEXT,
    timestamp TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name, performed_by, timestamp) VALUES ('INITIALIZE', 'ALL', 'SYSTEM', CURRENT_TIMESTAMP);
INSERT INTO audit_log (action_type, table_name, performed_by, timestamp) VALUES ('CREATE_USER', 'users', 'SYSTEM', CURRENT_TIMESTAMP);

ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'PENDING';
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT FALSE;

CREATE TABLE category_reference (
    cat_id SERIAL PRIMARY KEY,
    cat_name TEXT
);

CREATE TABLE status_reference (
    stat_id SERIAL PRIMARY KEY,
    stat_label TEXT
);

ALTER TABLE project_tasks ADD COLUMN category_id INTEGER REFERENCES category_reference(cat_id);
ALTER TABLE project_tasks ADD COLUMN status_id INTEGER REFERENCES status_reference(stat_id);

INSERT INTO category_reference (cat_name) VALUES ('DEVELOPMENT'), ('DESIGN'), ('DEVOPS');
INSERT INTO status_reference (stat_label) VALUES ('OPEN'), ('IN_PROGRESS'), ('CLOSED');

ALTER TABLE projects ADD COLUMN owner_group TEXT;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO report_generator;

COMMIT;