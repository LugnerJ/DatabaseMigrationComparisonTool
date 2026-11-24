DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    bio TEXT,
    profile_picture_url VARCHAR(1024),
    department VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50) NOT NULL
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    file_path VARCHAR(2048) NOT NULL,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users, users_metadata, projects, project_members, project_tasks, task_attachments, task_comments, project_assignments TO application_svc;
GRANT SELECT ON system_users, users_metadata, projects, project_members, project_tasks, task_attachments, task_comments, project_assignments TO reporting_analyst;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Migration', '2023-01-01', 500000.00);

ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);

INSERT INTO system_users (username, email) VALUES ('dev_one', 'dev1@company.com');
INSERT INTO system_users (username, email) VALUES ('dev_two', 'dev2@company.com');
INSERT INTO system_users (username, email) VALUES ('dev_three', 'dev3@company.com');
INSERT INTO system_users (username, email) VALUES ('dev_four', 'dev4@company.com');
INSERT INTO system_users (username, email) VALUES ('dev_five', 'dev5@company.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Data Warehouse', '2023-06-01', 250000.00);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Setup Environment');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Configure Database');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Migrate Schemas');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Define Architecture');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'ETL Development');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Still pending approval');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Database configuration complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 4, 'Waiting for production access');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Reviewing requirements');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Starting ETL work');
INSERT INTO task_attachments (task_id, file_path) VALUES (1, '/uploads/docs/setup.pdf');
INSERT INTO task_attachments (task_id, file_path) VALUES (2, '/uploads/docs/db_config.txt');
INSERT INTO task_attachments (task_id, file_path) VALUES (5, '/uploads/docs/etl_spec.xlsx');

UPDATE system_users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE system_users SET phone_number = '555-0102' WHERE username = 'dev_one';
UPDATE system_users SET phone_number = '555-0103' WHERE username = 'dev_two';
UPDATE system_users SET phone_number = '555-0104' WHERE username = 'dev_three';
UPDATE system_users SET phone_number = '555-0105' WHERE username = 'dev_four';
UPDATE system_users SET phone_number = '555-0106' WHERE username = 'dev_five';

ALTER TABLE task_comments ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Tester');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'Analyst');

ALTER TABLE users_metadata ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN file_size_bytes INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

UPDATE project_tasks SET description = 'Task related to system setup' WHERE task_id = 1;
UPDATE project_tasks SET description = 'Task related to db config' WHERE task_id = 2;
UPDATE project_tasks SET description = 'Task related to schema migration' WHERE task_id = 3;
UPDATE project_tasks SET description = 'Architecture definition' WHERE task_id = 4;
UPDATE project_tasks SET description = 'ETL pipeline coding' WHERE task_id = 5;

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN uploader_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_assignments ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_metadata ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN created_by INTEGER REFERENCES system_users(user_id);