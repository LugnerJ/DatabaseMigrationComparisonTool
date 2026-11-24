DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_code INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
INSERT INTO users (username, email, role, department, office_code) VALUES ('admin_user', 'admin@corp.com', 'admin', 'IT', 101);
INSERT INTO users (username, email, role, department, office_code) VALUES ('dev_lead', 'lead@corp.com', 'manager', 'Engineering', 202);
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Alpha Project', 50000.00, 'in_progress', 1);
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Beta Initiative', 75000.00, 'planning', 1);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Database Schema', 'Design the initial tables', 1, 20);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'API Setup', 'Initialize REST endpoints', 2, 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Starting the schema work now.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need more requirements for API.');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
UPDATE tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE project_id = 1;
UPDATE projects SET priority_level = 5 WHERE name = 'Alpha Project';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
INSERT INTO users (username, email, role, department, office_code) VALUES ('junior_dev', 'junior@corp.com', 'developer', 'Engineering', 202);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, assigned_to) VALUES (2, 'Bug Fix', 'Resolve UI issues', 3, 10, 3);
UPDATE projects SET status = 'completed' WHERE project_id = 1 AND budget < 60000;
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Checking the UI for bugs.');
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2) DEFAULT 0.00;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
INSERT INTO users (username, email, role, department, office_code) VALUES ('tester_one', 'test@corp.com', 'qa', 'Quality Assurance', 303);
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Gamma Research', 150000.00, 'active', 1);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Security Audit', 'Review code for vulnerabilities', 1, 15);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Starting the audit process.');
UPDATE projects SET risk_factor = 0.25 WHERE project_id = 3;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 4;
UPDATE tasks SET assigned_to = 4 WHERE task_id = 4;
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Ensure documentation is updated.');
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
INSERT INTO users (username, email, role, department, office_code) VALUES ('data_analyst', 'data@corp.com', 'analyst', 'Analytics', 404);
INSERT INTO projects (name, budget, status, owner_id, category) VALUES ('Delta Data', 90000.00, 'active', 1, 'Data Engineering');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, tags) VALUES (4, 'Pipeline Build', 'Configure ETL flow', 2, 60, 'etl,data');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Setting up airflow nodes.');
UPDATE projects SET risk_factor = 0.10 WHERE project_id = 4;
UPDATE tasks SET complexity_score = 10 WHERE task_id = 5;
UPDATE tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '14 days' WHERE task_id = 5;
INSERT INTO project_assignments (project_id, user_id) VALUES (4, 5);
COMMIT;