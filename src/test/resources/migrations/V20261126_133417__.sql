DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS department_groups;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service_user;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    occurred_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100),
    description TEXT
);

CREATE TABLE department_groups (
    group_id INTEGER PRIMARY KEY,
    group_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER,
    joined_date DATE DEFAULT CURRENT_DATE,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assignment VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users_profiles(user_id)
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_groups TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO migration_admin;

GRANT SELECT ON TABLE audit_logs TO app_service_user;
GRANT SELECT, INSERT ON TABLE department_groups TO app_service_user;
GRANT SELECT ON TABLE users_profiles TO app_service_user;
GRANT SELECT, UPDATE ON TABLE projects TO app_service_user;
GRANT SELECT ON TABLE project_members TO app_service_user;
GRANT SELECT, UPDATE ON TABLE project_tasks TO app_service_user;

INSERT INTO department_groups (group_id, group_name) VALUES (1, 'Engineering');
INSERT INTO department_groups (group_id, group_name) VALUES (2, 'Design');
INSERT INTO department_groups (group_id, group_name) VALUES (3, 'Management');

INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (101, 'john_doe', 'john@example.com', 1);
INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (102, 'jane_smith', 'jane@example.com', 1);
INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (103, 'bob_jones', 'bob@example.com', 2);

INSERT INTO projects (project_id, project_name, budget, status_code) VALUES (501, 'Database Refactor', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, budget, status_code) VALUES (502, 'UI Overhaul', 25000.00, 'PLANNING');

INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) VALUES (1001, 501, 'Schema Design', 1, 101);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) VALUES (1002, 501, 'Query Optimization', 2, 102);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) VALUES (1003, 502, 'Wireframe Mockups', 3, 103);

ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_table VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN is_account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_reason TEXT;