DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_worker;
DROP USER IF EXISTS reporting_analyst;

CREATE USER service_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    failed_attempts INTEGER DEFAULT 0,
    force_password_reset BOOLEAN DEFAULT FALSE,
    system_role VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    timezone VARCHAR(50),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    created_by INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_in_project VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES application_users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    comment_text TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN authentication_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

GRANT SELECT ON application_users TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_worker;
GRANT SELECT, INSERT ON task_comments TO service_worker;
GRANT SELECT, INSERT ON project_assignments TO service_worker;

INSERT INTO application_users (username, email, system_role) VALUES ('admin_sys', 'admin@internal.corp', 'admin');
INSERT INTO projects (project_name, project_code, start_date) VALUES ('Migration Alpha', 'MIG-001', '2023-01-01');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Data Setup', 'COMPLETED');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Sync', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Permission Revamp', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Cleanup', 'TODO');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Task completed successfully');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for external access');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Security check needed');

-- Repeat inserts for size requirement
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 1', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 2', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 3', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 4', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 5', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 6', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 7', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 8', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 9', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 10', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 11', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 12', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 13', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 14', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 15', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 16', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 17', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 18', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 19', 'TODO');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secondary Task 20', 'TODO');