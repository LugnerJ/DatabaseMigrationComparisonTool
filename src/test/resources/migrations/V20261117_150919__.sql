DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_assignee;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_assignee WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO task_assignee;
GRANT SELECT ON projects TO task_assignee;
GRANT SELECT, UPDATE(title, description) ON tasks TO task_assignee;
GRANT SELECT, INSERT ON task_comments TO task_assignee;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planning';
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('manager_one', 'manager@example.com', 'manager');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Alpha Infrastructure', 50000.00, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize primary instance', 5, 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Ensure security baseline is applied');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');

INSERT INTO users (username, email, role_name) VALUES ('temp_worker', 'temp@example.com', 'member');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Beta Frontend', 25000.00, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'UI Fixes', 'Repair navigation bar', 3, 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Nav bar fixed');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Frontend Developer');

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(250);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;

INSERT INTO users (username, email, role_name) VALUES ('observer', 'obs@example.com', 'viewer');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Gamma Research', 10000.00, 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Analyze logs', 'Security review of access logs', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'High priority review');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 1, 'Auditor');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, role_name) VALUES ('tester_one', 'test1@example.com', 'qa');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Delta Migration', 75000.00, 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (4, 'Unit tests', 'Write coverage for core API', 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Ready for deployment');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 4, 'QA Engineer');

ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO users (username, email, role_name) VALUES ('deployer', 'deploy@example.com', 'devops');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Epsilon Cloud', 90000.00, 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (5, 'Provision VM', 'Create EC2 instances', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Provisioning complete');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (5, 5, 'DevOps Lead')