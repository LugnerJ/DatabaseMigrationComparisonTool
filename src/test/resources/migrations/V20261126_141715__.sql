DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS standard_user;

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER standard_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INT REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES system_users(user_id),
    created_by INT REFERENCES system_users(user_id),
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON system_users TO project_manager;
GRANT SELECT ON users_profiles TO project_manager;

GRANT SELECT ON projects TO standard_user;
GRANT SELECT, UPDATE ON project_tasks TO standard_user;
GRANT SELECT, INSERT ON task_comments TO standard_user;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO system_users (username, email) VALUES ('worker_user', 'worker@example.com');

INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'System database migration project', 50000.00, 'In Progress');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Security Beta', 'Hardening infrastructure', 75000.00, 'Planning');

INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Setup DB', 'Initialize Postgres tables', 1, 40);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'User Sync', 'Sync LDAP users', 2, 20);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'Patch Servers', 'Update Kernel', 1, 10);

INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Project Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 2, 'Project Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 3, 'Security Engineer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initialization complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Moving to phase 2');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Patches verified');

INSERT INTO project_assignments (task_id, user_id, is_primary) VALUES (1, 1, TRUE);
INSERT INTO project_assignments (task_id, user_id, is_primary) VALUES (2, 3, TRUE);
INSERT INTO project_assignments (task_id, user_id, is_primary) VALUES (3, 3, TRUE);

ALTER TABLE system_users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10) DEFAULT 'OPEN';
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);

INSERT INTO system_users (username, email) VALUES ('dev_user_01', 'dev01@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_02', 'dev02@example.com');
INSERT INTO system_users (username, email) VALUES ('qa_user_01', 'qa01@example.com');
INSERT INTO system_users (username, email) VALUES ('qa_user_02', 'qa02@example.com');
INSERT INTO system_users (username, email) VALUES ('support_01', 'support01@example.com');
INSERT INTO system_users (username, email) VALUES ('support_02', 'support02@example.com');
INSERT INTO system_users (username, email) VALUES ('hr_user', 'hr@example.com');
INSERT INTO system_users (username, email) VALUES ('fin_user', 'finance@example.com');
INSERT INTO system_users (username, email) VALUES ('audit_user', 'audit@example.com');
INSERT INTO system_users (username, email) VALUES ('guest_user', 'guest@example.com');