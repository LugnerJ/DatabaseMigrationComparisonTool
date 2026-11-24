DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    role_level INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority_score INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'pending'
);
commit;
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    access_level TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, role_level) VALUES ('admin_root', 'admin@corp.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('dev_one', 'dev1@corp.com', 5);
commit;
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha Strategy', 500000.00, '2024-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Beta Integration', 250000.00, '2024-02-15', 1);

INSERT INTO project_tasks (project_id, task_name, priority_score, assigned_user_id) VALUES (1, 'Initial Setup', 10, 2);
INSERT INTO project_tasks (project_id, task_name, priority_score, assigned_user_id) VALUES (1, 'Database Schema Design', 8, 2);
INSERT INTO project_tasks (project_id, task_name, priority_score, assigned_user_id) VALUES (2, 'API Documentation', 7, 2);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting phase one', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Refining index structure', 2);

INSERT INTO project_assignments (user_id, project_id, access_level) VALUES (2, 1, 'READ_WRITE');
INSERT INTO project_assignments (user_id, project_id, access_level) VALUES (2, 2, 'READ_ONLY');

ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN status TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;

UPDATE users SET department = 'Engineering' WHERE username = 'dev_one';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Alpha Strategy';
UPDATE project_tasks SET due_date = '2024-12-31' WHERE priority_score > 5;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
commit;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO users (username, email, role_level, department) VALUES ('manager_pro', 'pm@corp.com', 8, 'Management');
INSERT INTO projects (project_name, budget, start_date, manager_id, status) VALUES ('Gamma Research', 100000.00, '2024-05-01', 3, 'PLANNED');

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE project_tasks SET estimated_hours = 40 WHERE priority_score > 5;
UPDATE project_tasks SET actual_hours = 10 WHERE status = 'pending';

CREATE TABLE system_audit (
    audit_id SERIAL PRIMARY KEY,
    event_type TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

INSERT INTO system_audit (event_type, description) VALUES ('MIGRATION', 'Completed baseline schema creation');
INSERT INTO system_audit (event_type, description) VALUES ('MIGRATION', 'Applied secondary index adjustments');
INSERT INTO system_audit (event_type, description) VALUES ('MIGRATION', 'Populated initial system records');

GRANT SELECT ON system_audit TO project_manager;
GRANT SELECT ON system_audit TO developer_user;
commit;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE projects ADD COLUMN priority_level_tag TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE users SET job_title = 'Lead Engineer' WHERE username = 'dev_one';
UPDATE projects SET priority_level_tag = 'HIGH' WHERE project_name = 'Alpha Strategy';

CREATE INDEX idx_audit_event ON system_audit(event_type);
CREATE INDEX idx_task_status ON project_tasks(status);

ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;

SELECT * FROM users WHERE role_level > 1;
SELECT * FROM projects WHERE budget > 200000;

INSERT INTO system_audit (event_type, description) VALUES ('MAINTENANCE', 'Finished final schema validation');