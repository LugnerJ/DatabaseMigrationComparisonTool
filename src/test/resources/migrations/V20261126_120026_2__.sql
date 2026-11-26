DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    biography TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    progress_percentage INTEGER DEFAULT 0,
    estimated_hours INTEGER
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assignment_role VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO users_profiles (username, email, biography) VALUES ('admin_user', 'admin@corp.com', 'System administrator account');
INSERT INTO projects (project_name, budget_allocated, status) VALUES ('Alpha migration', 50000.00, 'In Progress');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Database Schema Setup', 40);
INSERT INTO team_members (user_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema design completed');

INSERT INTO users_profiles (username, email, biography) VALUES ('dev_one', 'dev1@corp.com', 'Backend developer');
INSERT INTO users_profiles (username, email, biography) VALUES ('dev_two', 'dev2@corp.com', 'Frontend developer');
INSERT INTO users_profiles (username, email, biography) VALUES ('dev_three', 'dev3@corp.com', 'QA Specialist');
INSERT INTO users_profiles (username, email, biography) VALUES ('dev_four', 'dev4@corp.com', 'DevOps Engineer');
INSERT INTO users_profiles (username, email, biography) VALUES ('dev_five', 'dev5@corp.com', 'Technical Writer');

INSERT INTO projects (project_name, budget_allocated, status) VALUES ('Beta deployment', 25000.00, 'Planning');
INSERT INTO projects (project_name, budget_allocated, status) VALUES ('Gamma upgrade', 10000.00, 'On Hold');
INSERT INTO projects (project_name, budget_allocated, status) VALUES ('Delta research', 75000.00, 'Active');

INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (2, 'Setup environment', 2, 80);
INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (2, 'CI/CD pipeline', 5, 50);
INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (3, 'Patch management', 3, 20);
INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (4, 'Algorithm design', 4, 90);

INSERT INTO team_members (user_id, project_id, role_description) VALUES (2, 2, 'Developer');
INSERT INTO team_members (user_id, project_id, role_description) VALUES (5, 2, 'Engineer');
INSERT INTO team_members (user_id, project_id, role_description) VALUES (3, 3, 'Analyst');
INSERT INTO team_members (user_id, project_id, role_description) VALUES (4, 4, 'Lead');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for permissions');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Pipeline is green');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 3, 'Refactoring code');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 4, 'Ready for review');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'Low';
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE team_members ADD COLUMN security_clearance VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN entry_log_id SERIAL;

INSERT INTO users_profiles (username, email) VALUES ('temp_user_1', 'temp1@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_2', 'temp2@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_3', 'temp3@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_4', 'temp4@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_5', 'temp5@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_6', 'temp6@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_7', 'temp7@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_8', 'temp8@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_9', 'temp9@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp_user_10', 'temp10@test.com');

INSERT INTO projects (project_name) VALUES ('Project X');
INSERT INTO projects (project_name) VALUES ('Project Y');
INSERT INTO projects (project_name) VALUES ('Project Z');
INSERT INTO projects (project_name) VALUES ('Project A');
INSERT INTO projects (project_name) VALUES ('Project B');
INSERT INTO projects (project_name) VALUES ('Project C');
INSERT INTO projects (project_name) VALUES ('Project D');
INSERT INTO projects (project_name) VALUES ('Project E');
INSERT INTO projects (project_name) VALUES ('Project F');
INSERT INTO projects (project_name) VALUES ('Project G');

UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 2;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 3;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 4;
UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 5;

UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE projects SET status = 'Completed' WHERE project_id = 3;
UPDATE projects SET status = 'Completed' WHERE project_id = 4;

GRANT ALL ON TABLE users_profiles TO manager_role;
GRANT ALL ON TABLE projects TO manager_role;
GRANT ALL ON TABLE tasks TO manager_role;
GRANT ALL ON TABLE team_members TO manager_role;
GRANT ALL ON TABLE task_comments TO manager_role;
GRANT ALL ON TABLE project_assignments TO manager_role;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE team_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE users_profiles SET internal_rank = 5 WHERE username = 'admin_user';
UPDATE users_profiles SET internal_rank = 3 WHERE username LIKE 'dev_%';
UPDATE projects SET owner_id = 1 WHERE project_id > 0;
UPDATE tasks SET created_by = 1 WHERE task_id > 0;
UPDATE team_members SET security_clearance = 'Level 1' WHERE member_id > 0;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id > 0;
UPDATE project_assignments SET active_status = TRUE WHERE assignment_id > 0;

INSERT INTO task_comments (task_id, author_id, comment_text) SELECT task_id, 1, 'Auto-generated follow-up' FROM tasks LIMIT 5;
INSERT INTO team_members (user_id, project_id, role_description) SELECT user_id, 1, 'General member' FROM users_profiles LIMIT 5;