DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    rank_level INTEGER DEFAULT 1,
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_score INTEGER DEFAULT 0,
    manager_id INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    complexity_rating INTEGER DEFAULT 1,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE projects TO manager_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;
GRANT SELECT ON users_profiles TO manager_user;

INSERT INTO users_profiles (username, email, department, rank_level) VALUES ('admin_root', 'admin@org.com', 'IT', 10);
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in_progress');
INSERT INTO tasks (project_id, task_description, complexity_rating) VALUES (1, 'Initial Database Schema Setup', 5);

INSERT INTO users_profiles (username, email, department, rank_level) VALUES ('analyst_01', 'a1@org.com', 'Analytics', 2);
INSERT INTO users_profiles (username, email, department, rank_level) VALUES ('analyst_02', 'a2@org.com', 'Analytics', 2);
INSERT INTO users_profiles (username, email, department, rank_level) VALUES ('manager_01', 'm1@org.com', 'Management', 8);

INSERT INTO projects (project_name, budget, status, priority_score) VALUES ('Data Warehouse', 120000.00, 'planned', 9);
INSERT INTO projects (project_name, budget, status, priority_score) VALUES ('Cloud Transition', 75000.00, 'planned', 7);
INSERT INTO projects (project_name, budget, status, priority_score) VALUES ('Security Audit', 30000.00, 'in_progress', 10);

INSERT INTO tasks (project_id, task_description, complexity_rating, is_milestone) VALUES (2, 'Define Schema', 3, TRUE);
INSERT INTO tasks (project_id, task_description, complexity_rating, is_milestone) VALUES (2, 'Setup Pipelines', 8, FALSE);
INSERT INTO tasks (project_id, task_description, complexity_rating, is_milestone) VALUES (3, 'Migrate S3 Buckets', 6, TRUE);
INSERT INTO tasks (project_id, task_description, complexity_rating, is_milestone) VALUES (4, 'Compliance Review', 9, TRUE);

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Analyst');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Data Engineer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 4, 'Project Lead');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Starting initial schema load');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 4, 'Please prioritize this');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 3, 'Pipeline setup awaiting approval');

UPDATE users_profiles SET contact_number = '555-0101' WHERE username = 'admin_root';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET estimated_hours = 40.5 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 120.0 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 200.0 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 80.0 WHERE task_id = 4;

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);

UPDATE users_profiles SET internal_code = 'U-001' WHERE user_id = 1;
UPDATE users_profiles SET internal_code = 'U-002' WHERE user_id = 2;
UPDATE users_profiles SET internal_code = 'U-003' WHERE user_id = 3;
UPDATE users_profiles SET internal_code = 'U-004' WHERE user_id = 4;

UPDATE projects SET region = 'North America' WHERE project_id = 1;
UPDATE projects SET region = 'EMEA' WHERE project_id = 2;
UPDATE projects SET region = 'APAC' WHERE project_id = 3;
UPDATE projects SET region = 'Global' WHERE project_id = 4;

UPDATE tasks SET severity = 'Medium' WHERE task_id = 1;
UPDATE tasks SET severity = 'High' WHERE task_id = 2;
UPDATE tasks SET severity = 'Critical' WHERE task_id = 3;
UPDATE tasks SET severity = 'Low' WHERE task_id = 4;

ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_email ON users_profiles(email);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 4, 'Final documentation pending.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Cloud transfer complete.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 2, 'Migration support');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Support');