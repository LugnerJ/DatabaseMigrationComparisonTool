DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_status_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_status_history TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;

GRANT SELECT ON system_users TO application_viewer;
GRANT SELECT ON user_profiles TO application_viewer;
GRANT SELECT ON projects TO application_viewer;
GRANT SELECT ON project_members TO application_viewer;
GRANT SELECT ON project_tasks TO application_viewer;
GRANT SELECT ON task_status_history TO application_viewer;
GRANT SELECT ON task_comments TO application_viewer;
GRANT SELECT ON project_assignments TO application_viewer;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Core Migration', 50000.00, '2023-01-01');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Initial Schema', 'Design database schema');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration started successfully');

INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');

INSERT INTO system_users (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Project', 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Lead');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 40.5 WHERE task_id = 1;

DELETE FROM task_comments WHERE comment_text LIKE '%deprecated%';

INSERT INTO task_status_history (task_id, old_status, new_status, changed_by) VALUES (1, 'planned', 'in-progress', 1);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by INTEGER,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 1);
INSERT INTO audit_log (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'project_tasks', 1, 1);

ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN department VARCHAR(50);
ALTER TABLE system_users ADD COLUMN last_access TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN address TEXT;