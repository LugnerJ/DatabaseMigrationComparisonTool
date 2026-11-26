DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@example.com', 'System', 'Administrator');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev1', 'dev1@example.com', 'John', 'Doe');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev2', 'dev2@example.com', 'Jane', 'Smith');

INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Alpha Project', 'Core platform development', 1, 50000.00, 'In Progress');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Beta Project', 'Research and analytics', 1, 25000.00, 'Planning');

INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 2, 'Developer', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 3, 'Designer', FALSE);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (2, 3, 'Researcher', TRUE);

INSERT INTO project_tasks (project_id, title, details, assigned_to, priority) VALUES (1, 'Setup DB', 'Initialize Postgres 16 cluster', 2, 3);
INSERT INTO project_tasks (project_id, title, details, assigned_to, priority) VALUES (1, 'Create API', 'Build REST endpoints', 3, 2);
INSERT INTO project_tasks (project_id, title, details, assigned_to, priority) VALUES (2, 'Data Cleaning', 'Normalize project datasets', 3, 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Database migration initialized.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'API documentation pending.');

INSERT INTO project_assignments (project_id, task_id, hours_allocated) VALUES (1, 1, 10);
INSERT INTO project_assignments (project_id, task_id, hours_allocated) VALUES (1, 2, 20);
INSERT INTO project_assignments (project_id, task_id, hours_allocated) VALUES (2, 3, 40);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN permission_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN organization VARCHAR(255);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_suspended BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN metadata_json VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_accessed TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN visible_to_clients BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN dependencies_list VARCHAR(500);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;