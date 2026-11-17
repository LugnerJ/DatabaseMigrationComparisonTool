DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('dev_lead', 'lead@corp.com', 'lead');

INSERT INTO projects (project_name, budget, status_code) VALUES ('Alpha Project', 50000.00, 'ACTIVE');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Beta Project', 75000.00, 'PLANNING');

INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Setup DB', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Configure Server', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Design API', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Migration verified');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Server specs finalized');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description_short VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;

INSERT INTO project_assignments (task_id, user_id, allocation_percentage) VALUES (1, 2, 100);
INSERT INTO project_assignments (task_id, user_id, allocation_percentage) VALUES (2, 2, 50);

UPDATE projects SET status_code = 'COMPLETED' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET is_critical = TRUE WHERE priority_level = 1;

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 2, 'Developer');

DELETE FROM task_comments WHERE comment_text = 'Invalid entry';

-- End of Migration Script --