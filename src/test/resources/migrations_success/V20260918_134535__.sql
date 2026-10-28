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
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT,
    contact_number TEXT,
    office_location TEXT,
    department TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    client_name TEXT,
    internal_code TEXT,
    region TEXT,
    manager_email TEXT,
    priority_level INTEGER,
    documentation_url TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) NOT NULL,
    project_id INTEGER REFERENCES projects(project_id) NOT NULL,
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    security_clearance_level INTEGER,
    is_primary_contact BOOLEAN DEFAULT FALSE,
    supervisor_id INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    is_billable BOOLEAN DEFAULT TRUE,
    difficulty_score INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    edited_at TIMESTAMP WITH TIME ZONE,
    attachment_path TEXT,
    importance_rating INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id) NOT NULL,
    user_id INTEGER REFERENCES users(user_id) NOT NULL,
    hours_allocated INTEGER,
    assignment_date DATE,
    skill_level INTEGER,
    notes TEXT,
    status_code TEXT,
    assigned_manager_id INTEGER,
    review_date TIMESTAMP WITH TIME ZONE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, full_name, account_level) VALUES ('admin_user', 'admin@example.com', 'System Admin', 10);
INSERT INTO users (username, email, full_name, account_level) VALUES ('dev_user', 'dev@example.com', 'Developer', 5);

INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 75000.00, 'pending');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'UI Prototyping', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on schema');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for API specs');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Drafting wireframes');

INSERT INTO project_members (user_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (user_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_members (user_id, project_id, role) VALUES (2, 2, 'Lead');

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 2, 40);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 2, 20);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 2, 60)