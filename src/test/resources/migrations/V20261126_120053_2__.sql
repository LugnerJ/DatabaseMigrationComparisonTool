DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_role VARCHAR(100),
    access_level INTEGER DEFAULT 1
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev1', 'dev1@corp.com', 'dev');
INSERT INTO users (username, email, role) VALUES ('dev2', 'dev2@corp.com', 'dev');
INSERT INTO projects (project_name, description, budget, start_date, status) VALUES ('Alpha', 'Core System', 50000.00, '2023-01-01', 'active');
INSERT INTO projects (project_name, description, budget, start_date, status) VALUES ('Beta', 'UI Upgrade', 25000.00, '2023-02-01', 'planned');
INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Setup DB', 1, 10, 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Design API', 2, 20, 3);
INSERT INTO tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (2, 'Draft UI', 1, 15, 2);
INSERT INTO project_assignments (user_id, project_id, assigned_role, access_level) VALUES (2, 1, 'Lead', 5);
INSERT INTO project_assignments (user_id, project_id, assigned_role, access_level) VALUES (3, 1, 'Support', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Database initialized successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'API documentation pending review.');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET priority_score = 10 WHERE project_name = 'Alpha';
UPDATE tasks SET created_at = CURRENT_TIMESTAMP WHERE title = 'Setup DB';
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET joined_at = CURRENT_TIMESTAMP WHERE assignment_id = 1;

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN assigned_role TYPE VARCHAR(150);

CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
GRANT SELECT ON audit_log TO project_manager;
GRANT SELECT ON audit_log TO developer_role;

INSERT INTO audit_log (action) VALUES ('Verification 01'), ('Verification 02'), ('Verification 03'), ('Verification 04'), ('Verification 05'), ('Verification 06'), ('Verification 07'), ('Verification 08'), ('Verification 09'), ('Verification 10'), ('Verification 11'), ('Verification 12'), ('Verification 13'), ('Verification 14'), ('Verification 15'), ('Verification 16'), ('Verification 17'), ('Verification 18'), ('Verification 19'), ('Verification 20'), ('Verification 21'), ('Verification 22'), ('Verification 23'), ('Verification 24'), ('Verification 25'), ('Verification 26'), ('Verification 27'), ('Verification 28'), ('Verification 29'), ('Verification 30'), ('Verification 31'), ('Verification 32'), ('Verification 33'), ('Verification 34'), ('Verification 35'), ('Verification 36'), ('Verification 37'), ('Verification 38'), ('Verification 39'), ('Verification 40'), ('Verification 41'), ('Verification 42'), ('Verification 43'), ('Verification 44'), ('Verification 45'), ('Verification 46'), ('Verification 47'), ('Verification 48'), ('Verification 49'), ('Verification 50'), ('Verification 51'), ('Verification 52'), ('Verification 53'), ('Verification 54'), ('Verification 55'), ('Verification 56'), ('Verification 57'), ('Verification 58'), ('Verification 59'), ('Verification 60'), ('Verification 61'), ('Verification 62'), ('Verification 63'), ('Verification 64'), ('Verification 65'), ('Verification 66'), ('Verification 67'), ('Verification 68'), ('Verification 69'), ('Verification 70');