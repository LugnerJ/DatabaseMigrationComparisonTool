DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS viewer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100)
);

GRANT SELECT ON users_app TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;

ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_app ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN changed_by_user VARCHAR(100);

INSERT INTO users_app (username, email, department) VALUES ('admin', 'admin@corp.com', 'IT');
INSERT INTO users_app (username, email, department) VALUES ('manager', 'mgr@corp.com', 'PMO');
INSERT INTO projects (name, description, budget, start_date) VALUES ('Project Alpha', 'Deployment of cloud infra', 50000.00, '2023-01-01');
INSERT INTO projects (name, description, budget, start_date) VALUES ('Project Beta', 'Internal training portal', 20000.00, '2023-06-01');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Setup Load Balancer', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Configure Database', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Draft Requirements', 1, 'Completed');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'UI Design', 2, 'In Progress');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 Completion', '2023-03-31');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Design Approval', '2023-07-15');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Design looks good');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Coordinator');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'INSERT', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'DELETE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'INSERT', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'DELETE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'INSERT', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'DELETE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'INSERT', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_milestones', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_assignments', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('users_app', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('projects', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('project_tasks', 'UPDATE', 'manager');
INSERT INTO audit_logs (table_name, action_type, changed_by_user) VALUES ('task_comments', 'DELETE', 'admin')