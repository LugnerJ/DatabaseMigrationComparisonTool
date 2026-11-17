DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_member_user FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    status VARCHAR(20) DEFAULT 'todo',
    due_date DATE,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned_user FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comment_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_comment_user FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_assign_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assign_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO system_users (username, email) VALUES ('dev_two', 'dev2@corp.com');

INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Refactoring Task', '2023-02-01', 25000.00);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Backend Developer');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Initial Schema Design', 2, 1, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Database Normalization', 2, 2, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (2, 'Clean Legacy Code', 3, 1, 40);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Started working on the schema design.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Normalization phase pending approval.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Need more documentation to proceed.');

INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 3);

ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'Internal';
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE system_users ADD COLUMN is_ldap_user BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN milestone_id INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50) DEFAULT 'Global';
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);

UPDATE projects SET category = 'Engineering' WHERE project_id = 1;
UPDATE projects SET category = 'Maintenance' WHERE project_id = 2;
UPDATE project_tasks SET difficulty_level = 5 WHERE task_id = 1;
UPDATE project_tasks SET difficulty_level = 3 WHERE task_id = 2;
UPDATE project_tasks SET difficulty_level = 2 WHERE task_id = 3;
UPDATE project_members SET hours_allocated = 100 WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 200 WHERE member_id = 2;
UPDATE project_members SET hours_allocated = 150 WHERE member_id = 3;
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 1;
UPDATE user_profiles SET internal_id = 'EMP-001' WHERE user_id = 1;
UPDATE user_profiles SET internal_id = 'EMP-002' WHERE user_id = 2;
UPDATE user_profiles SET internal_id = 'EMP-003' WHERE user_id = 3;
UPDATE system_users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE system_users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE system_users SET phone_number = '555-0103' WHERE user_id = 3;
UPDATE projects SET tags = 'high-priority,migration' WHERE project_id = 1;
UPDATE projects SET tags = 'maintenance,cleanup' WHERE project_id = 2;
UPDATE project_assignments SET milestone_id = 10 WHERE assignment_id = 1;
UPDATE project_assignments SET milestone_id = 11 WHERE assignment_id = 2;
UPDATE project_assignments SET milestone_id = 12 WHERE assignment_id = 3;
UPDATE system_users SET is_ldap_user = TRUE WHERE user_id = 1;
UPDATE system_users SET is_ldap_user = TRUE WHERE user_id = 2;
UPDATE system_users SET is_ldap_user = FALSE WHERE user_id = 3;