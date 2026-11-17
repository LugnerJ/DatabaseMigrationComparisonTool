DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority_weight REAL DEFAULT 1.0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    edit_count INTEGER DEFAULT 0,
    is_flagged BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(20) DEFAULT 'read_only'
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON task_comments TO task_analyst;
GRANT SELECT ON tasks TO task_analyst;
INSERT INTO users (username, email, role_level) VALUES ('admin', 'admin@corp.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('pm_user', 'pm@corp.com', 5);
INSERT INTO projects (project_name, description, budget, priority) VALUES ('Alpha Phase', 'Core architecture', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, priority) VALUES ('Beta Phase', 'UI Overhaul', 25000.00, 2);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Design DB Schema', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup CI/CD', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Draft UI Wireframes', 15);
INSERT INTO project_assignments (user_id, project_id, access_level) VALUES (2, 1, 'admin');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial analysis started');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Schema looks good, proceed with migration');
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN sentiment_score REAL;
UPDATE users SET department = 'Engineering' WHERE username = 'admin';
UPDATE users SET department = 'Management' WHERE username = 'pm_user';
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;
UPDATE projects SET version_tag = 'v0.1.0' WHERE project_id = 2;
UPDATE tasks SET severity_level = 'high' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'medium' WHERE task_id = 2;
UPDATE tasks SET severity_level = 'low' WHERE task_id = 3;
UPDATE task_comments SET sentiment_score = 0.85 WHERE comment_id = 1;
UPDATE task_comments SET sentiment_score = 0.95 WHERE comment_id = 2;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, role_level, department) VALUES ('dev_junior', 'dev@corp.com', 1, 'Engineering');
INSERT INTO projects (project_name, description, budget, priority, internal_code) VALUES ('Maintenance', 'General patches', 5000.00, 3, 'MAINT-001');
INSERT INTO tasks (project_id, title, estimated_hours, severity_level) VALUES (3, 'Patch security holes', 8, 'critical');
INSERT INTO task_comments (task_id, user_id, content, sentiment_score) VALUES (4, 3, 'Found vulnerability', 0.1);
INSERT INTO project_assignments (user_id, project_id, access_level, is_primary) VALUES (3, 3, 'write', TRUE);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'pm_user';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 2;
UPDATE projects SET status = 'completed' WHERE project_id = 1;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(200);
UPDATE projects SET is_public = TRUE WHERE project_id = 2;
UPDATE tasks SET dependencies = '1,2' WHERE task_id = 3;
UPDATE users SET address = '123 Tech Lane, Silicon Valley' WHERE username = 'admin';
UPDATE users SET address = '456 Management Ave, New York' WHERE username = 'pm_user';
UPDATE users SET address = '789 Code St, Austin' WHERE username = 'dev_junior';
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_log TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
UPDATE users SET salary_grade = 5 WHERE username = 'admin';
UPDATE users SET salary_grade = 4 WHERE username = 'pm_user';
UPDATE users SET salary_grade = 2 WHERE username = 'dev_junior';
UPDATE projects SET owner_id = 1 WHERE project_id = 1;
UPDATE projects SET owner_id = 2 WHERE project_id = 2;
UPDATE projects SET owner_id = 1 WHERE project_id = 3;
UPDATE tasks SET audit_log = 'Task created via bulk upload' WHERE task_id = 1;
UPDATE tasks SET audit_log = 'Task created via bulk upload' WHERE task_id = 2;
UPDATE tasks SET audit_log = 'Task created via bulk upload' WHERE task_id = 3;
UPDATE tasks SET audit_log = 'Task created manually' WHERE task_id = 4;
UPDATE task_comments SET ip_address = '192.168.1.10' WHERE comment_id = 1;
UPDATE task_comments SET ip_address = '192.168.1.11' WHERE comment_id = 2;
UPDATE task_comments SET ip_address = '192.168.1.12' WHERE comment_id = 3;