DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department VARCHAR(100),
    employee_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE user_projects (
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    user_triggering VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('dev_lead', 'lead@corp.com', 'Engineering');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Legacy Cleanup', 15000.50, 'planned');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Schema Design', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Import Module', 8);
INSERT INTO user_projects (user_id, project_id, role_assigned) VALUES (1, 1, 'Owner');
INSERT INTO user_projects (user_id, project_id, role_assigned) VALUES (2, 1, 'Lead Dev');
INSERT INTO audit_logs (table_name, operation_type, user_triggering) VALUES ('users', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, user_triggering) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (2, 1, 80);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE audit_logs ADD COLUMN extra_info TEXT;

INSERT INTO users (username, email, department) VALUES ('tester_01', 'test1@corp.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('tester_02', 'test2@corp.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('deployer', 'deploy@corp.com', 'Ops');
INSERT INTO projects (project_name, budget, status) VALUES ('UI Refresh', 25000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Component Library', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Accessibility Audit', 7);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started migration');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Design approved');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Module ready for review');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Component library looks good');
INSERT INTO audit_logs (table_name, operation_type, user_triggering) VALUES ('tasks', 'UPDATE', 'deployer');
INSERT INTO audit_logs (table_name, operation_type, user_triggering) VALUES ('comments', 'INSERT', 'tester_01');

ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN created_by_user INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE user_projects ADD COLUMN access_level INTEGER DEFAULT 1;

INSERT INTO users (username, email, department) VALUES ('manager_01', 'mgmt@corp.com', 'Management');
INSERT INTO users (username, email, department) VALUES ('manager_02', 'mgmt2@corp.com', 'Management');
INSERT INTO projects (project_name, budget, status) VALUES ('Q4 Roadmap', 100000.00, 'planned');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (4, 'Market Research', 9);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Planning phase initiated');
INSERT INTO audit_logs (table_name, operation_type, user_triggering) VALUES ('projects', 'UPDATE', 'manager_01');
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (4, 4, 120);

UPDATE users SET department = 'Management' WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1;
UPDATE task_comments SET comment_text = 'Migration success' WHERE comment_id = 1;
UPDATE audit_logs SET extra_info = 'Batch processed' WHERE log_id = 1;
UPDATE project_assignments SET hours_allocated = 50 WHERE assignment_id = 1;
UPDATE user_projects SET access_level = 5 WHERE user_id = 1;

INSERT INTO users (username, email, department) VALUES ('consultant_01', 'cons@corp.com', 'External');
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (6, 3, 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 6, 'External feedback applied');
INSERT INTO audit_logs (table_name, operation_type, user_triggering) VALUES ('tasks', 'INSERT', 'consultant_01');