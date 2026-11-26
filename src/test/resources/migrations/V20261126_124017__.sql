DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users_auth(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_assignment VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_auth(user_id),
    task_title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_user_id INTEGER REFERENCES users_auth(user_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_auth TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON users_auth TO read_only_analyst;
GRANT SELECT ON users_profiles TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON project_members TO read_only_analyst;
GRANT SELECT ON project_tasks TO read_only_analyst;
GRANT SELECT ON task_comments TO read_only_analyst;
GRANT SELECT ON project_assignments TO read_only_analyst;

INSERT INTO users_auth (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Alpha Project', 50000.00, 1);
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Beta Project', 75000.00, 2);
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Gamma Project', 120000.00, 3);

INSERT INTO users_profiles (user_id, first_name, last_name, department) VALUES (1, 'John', 'Doe', 'Engineering');

INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Setup Database Schema');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Configure Migration Scripts');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (2, 1, 'Analyze Requirements');

INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (1, 1, 'Initial commit of the database schema.');
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (1, 1, 'Refined foreign key constraints.');

ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);

INSERT INTO users_auth (username, email) VALUES ('dev_one', 'dev1@company.com');
INSERT INTO users_auth (username, email) VALUES ('dev_two', 'dev2@company.com');
INSERT INTO users_auth (username, email) VALUES ('manager_one', 'mgr1@company.com');

INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (2, 4, 'Manager');

INSERT INTO project_assignments (project_id, user_id, hours_allocated, is_lead) VALUES (1, 2, 40, TRUE);
INSERT INTO project_assignments (project_id, user_id, hours_allocated, is_lead) VALUES (1, 3, 20, FALSE);
INSERT INTO project_assignments (project_id, user_id, hours_allocated, is_lead) VALUES (2, 4, 100, TRUE);

COMMENT ON TABLE users_auth IS 'Stores authentication credentials for system access';
COMMENT ON TABLE projects IS 'Contains metadata regarding internal company projects';
COMMENT ON TABLE project_tasks IS 'Tracks specific work items assigned to users';

ALTER TABLE users_auth ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE users_profiles ALTER COLUMN first_name TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN task_title TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(200);

SELECT * FROM users_auth;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM task_comments;
SELECT * FROM project_members;
SELECT * FROM project_assignments;
SELECT * FROM users_profiles;