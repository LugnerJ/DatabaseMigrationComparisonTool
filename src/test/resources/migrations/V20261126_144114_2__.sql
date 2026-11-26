DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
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
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_name VARCHAR(255),
    allocation_percentage INTEGER,
    start_week INTEGER,
    end_week INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO projects (name, description, owner_id) VALUES ('Alpha', 'Primary Project', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);

INSERT INTO project_members (project_id, user_id, role) SELECT 1, user_id, 'Lead' FROM users WHERE username = 'admin';

UPDATE projects SET status = 'active' WHERE name = 'Alpha';

UPDATE tasks SET priority = 5 WHERE title = 'Initial Setup';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting phase one');

INSERT INTO project_assignments (project_id, resource_name, allocation_percentage, start_week, end_week) VALUES (1, 'Server Infrastructure', 100, 1, 4);

INSERT INTO project_assignments (project_id, resource_name, allocation_percentage, start_week, end_week) VALUES (1, 'Development Team', 50, 2, 10);

INSERT INTO project_assignments (project_id, resource_name, allocation_percentage, start_week, end_week) VALUES (1, 'QA Testing', 25, 8, 12);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Reviewing documentation');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Approval received');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';

ALTER TABLE users ADD COLUMN department VARCHAR(100);

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);

ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;

INSERT INTO users (username, email, full_name, department) VALUES ('dev1', 'dev1@corp.com', 'Developer One', 'Engineering');

INSERT INTO project_members (project_id, user_id, role) SELECT 1, user_id, 'Developer' FROM users WHERE username = 'dev1';

UPDATE tasks SET difficulty_score = 3 WHERE title = 'Initial Setup';

UPDATE projects SET version_code = 'v1.0.0' WHERE name = 'Alpha';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on this task');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);

UPDATE project_assignments SET cost_center = 'CC-100' WHERE resource_name = 'Server Infrastructure';

UPDATE project_assignments SET cost_center = 'CC-200' WHERE resource_name = 'Development Team';

UPDATE project_assignments SET cost_center = 'CC-300' WHERE resource_name = 'QA Testing';

ALTER TABLE tasks ADD COLUMN category VARCHAR(50);

UPDATE tasks SET category = 'Deployment' WHERE title = 'Initial Setup';

INSERT INTO users (username, email, full_name, department) VALUES ('manager1', 'manager1@corp.com', 'Manager One', 'Management');

INSERT INTO project_members (project_id, user_id, role) SELECT 1, user_id, 'Manager' FROM users WHERE username = 'manager1';

ALTER TABLE users ADD COLUMN office_location VARCHAR(100);

UPDATE users SET office_location = 'HQ-Building-A' WHERE username = 'admin';

UPDATE users SET office_location = 'Remote' WHERE username = 'dev1';

UPDATE users SET office_location = 'HQ-Building-B' WHERE username = 'manager1';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Noted, proceeding to the next stage');

ALTER TABLE projects ADD COLUMN priority_level INTEGER;

UPDATE projects SET priority_level = 1 WHERE name = 'Alpha';

INSERT INTO projects (name, description, owner_id, status) VALUES ('Beta', 'Secondary Project', 3, 'pending');

INSERT INTO project_members (project_id, user_id, role) SELECT 2, user_id, 'Lead' FROM users WHERE username = 'manager1';

UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE title = 'Initial Setup';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Finalizing the schedule');

ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);

UPDATE projects SET contact_person = 'John Doe' WHERE name = 'Alpha';

UPDATE projects SET contact_person = 'Jane Smith' WHERE name = 'Beta';

INSERT INTO tasks (project_id, title, assigned_to, priority, category) VALUES (2, 'Setup environment', 2, 2, 'Preparation');

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

UPDATE tasks SET estimated_hours = 20 WHERE title = 'Initial Setup';

UPDATE tasks SET estimated_hours = 15 WHERE title = 'Setup environment';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Environment setup started');

ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);

UPDATE task_comments SET importance_level = 'high' WHERE comment_text LIKE 'Approval%';

UPDATE task_comments SET importance_level = 'medium' WHERE importance_level IS NULL;

INSERT INTO users (username, email, full_name, department, office_location) VALUES ('intern1', 'intern1@corp.com', 'Intern One', 'Engineering', 'Remote');

INSERT INTO project_members (project_id, user_id, role) SELECT 2, user_id, 'Trainee' FROM users WHERE username = 'intern1';

INSERT INTO tasks (project_id, title, assigned_to, priority, category, estimated_hours) VALUES (2, 'Documentation update', 4, 1, 'Documentation', 5);

INSERT INTO task_comments (task_id, user_id, comment_text, importance_level) VALUES (3, 4, 'Reading docs', 'low');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);

UPDATE users SET phone_number = '555-0101' WHERE username = 'admin';

UPDATE users SET phone_number = '555-0102' WHERE username = 'dev1';

UPDATE users SET phone_number = '555-0103' WHERE username = 'manager1';

UPDATE users SET phone_number = '555-0104' WHERE username = 'intern1';

UPDATE tasks SET completed_at = CURRENT_TIMESTAMP WHERE title = 'Documentation update';

INSERT INTO task_comments (task_id, user_id, comment_text, importance_level) VALUES (3, 1, 'Review complete', 'medium');

ALTER TABLE projects ADD COLUMN tags VARCHAR(255);

UPDATE projects SET tags = 'Infrastructure,Internal' WHERE name = 'Alpha';

UPDATE projects SET tags = 'Design,Client' WHERE name = 'Beta';

COMMIT;