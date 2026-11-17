DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1,
    client_name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(30),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    details TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    severity VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    project_id INT REFERENCES projects(project_id),
    assigned_by INT REFERENCES users(user_id),
    hours_allocated INT DEFAULT 0,
    start_date DATE,
    end_date DATE,
    note TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

INSERT INTO users (username, email, preferences) VALUES ('admin_user', 'admin@example.com', 'theme:dark');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Project', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, severity) VALUES (1, 'Initialize Schema', 'high');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup complete.');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN employee_id INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN skill_level INT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);

INSERT INTO users (username, email, preferences) VALUES ('dev_user', 'dev@example.com', 'theme:light');
INSERT INTO users (username, email, preferences) VALUES ('qa_user', 'qa@example.com', 'theme:dark');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Integration', 75000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Data Pipeline', 25000.00, 'pending');
INSERT INTO project_tasks (project_id, title, severity) VALUES (2, 'Setup AWS', 'critical');
INSERT INTO project_tasks (project_id, title, severity) VALUES (3, 'Clean Data', 'medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'AWS infrastructure ready.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Cleaning process initialized.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Engineer');
INSERT INTO project_assignments (user_id, project_id, assigned_by) VALUES (2, 2, 1);
INSERT INTO project_assignments (user_id, project_id, assigned_by) VALUES (3, 3, 1);

UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Migration Project';
UPDATE project_tasks SET completion_percentage = 100 WHERE title = 'Initialize Schema';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Setup AWS';
UPDATE project_tasks SET actual_hours = 35 WHERE title = 'Setup AWS';

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project_id ON project_tasks(project_id);
CREATE INDEX idx_comment_task_id ON task_comments(task_id);
CREATE INDEX idx_assignment_user_id ON project_assignments(user_id);
CREATE INDEX idx_project_members_user_id ON project_members(user_id);

INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 'temp3@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 'temp4@example.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 'temp5@example.com');

UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Beta Inc' WHERE project_id = 2;
UPDATE projects SET client_name = 'Gamma Ltd' WHERE project_id = 3;