DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;

GRANT SELECT ON TABLE users TO readonly_user;
GRANT SELECT ON TABLE projects TO readonly_user;
GRANT SELECT ON TABLE project_members TO readonly_user;
GRANT SELECT ON TABLE project_tasks TO readonly_user;
GRANT SELECT ON TABLE task_comments TO readonly_user;
GRANT SELECT ON TABLE project_assignments TO readonly_user;

INSERT INTO users (user_id, username, email) VALUES (1, 'admin', 'admin@system.local');
INSERT INTO users (user_id, username, email) VALUES (2, 'manager', 'manager@system.local');
INSERT INTO users (user_id, username, email) VALUES (3, 'developer', 'dev@system.local');
INSERT INTO users (user_id, username, email) VALUES (4, 'tester', 'test@system.local');
INSERT INTO users (user_id, username, email) VALUES (5, 'guest', 'guest@system.local');

INSERT INTO projects (project_id, project_name, description, owner_id, budget) VALUES (101, 'Alpha', 'Primary Infrastructure', 1, 50000.00);
INSERT INTO projects (project_id, project_name, description, owner_id, budget) VALUES (102, 'Beta', 'Internal Tools', 2, 25000.00);
INSERT INTO projects (project_id, project_name, description, owner_id, budget) VALUES (103, 'Gamma', 'Public API', 2, 10000.00);

INSERT INTO project_members (membership_id, project_id, user_id, role_name) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (membership_id, project_id, user_id, role_name) VALUES (2, 101, 3, 'Dev');
INSERT INTO project_members (membership_id, project_id, user_id, role_name) VALUES (3, 102, 2, 'Lead');
INSERT INTO project_members (membership_id, project_id, user_id, role_name) VALUES (4, 102, 4, 'QA');

INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1001, 101, 'Setup Database', 3, 10);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1002, 101, 'API Auth', 3, 20);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to, estimated_hours) VALUES (1003, 102, 'UAT Testing', 4, 15);

INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (1, 1001, 1, 'Make sure to index keys.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (2, 1001, 3, 'Index created.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (3, 1003, 4, 'Testing in progress.');

INSERT INTO project_assignments (assignment_id, task_id, resource_id, allocation_percentage) VALUES (1, 1001, 3, 100);
INSERT INTO project_assignments (assignment_id, task_id, resource_id, allocation_percentage) VALUES (2, 1002, 3, 50);
INSERT INTO project_assignments (assignment_id, task_id, resource_id, allocation_percentage) VALUES (3, 1003, 4, 100);

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;