DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    department_code VARCHAR(10),
    employment_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(20, 2),
    priority_level INTEGER DEFAULT 1,
    client_contact VARCHAR(255)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500) NOT NULL,
    status_code VARCHAR(20) DEFAULT 'OPEN',
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE task_details (
    detail_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    technical_notes TEXT,
    complexity_score INTEGER,
    dependency_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users_system(user_id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users_system TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON users_system TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
INSERT INTO users_system (username, email, department_code, employment_date) VALUES ('admin_root', 'admin@corp.internal', 'ADM', '2023-01-01');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2024-01-01', 500000.00);
INSERT INTO tasks (project_id, task_title, estimated_hours) VALUES (1, 'Initial Schema Design', 40);
INSERT INTO tasks (project_id, task_title, estimated_hours) VALUES (1, 'Data Integrity Check', 20);
INSERT INTO task_details (task_id, technical_notes, complexity_score) VALUES (1, 'Ensure PK/FK consistency', 5);
INSERT INTO task_details (task_id, technical_notes, complexity_score) VALUES (2, 'Verify row counts', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting design phase', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Pending results', 1);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code UUID DEFAULT gen_random_uuid();
ALTER TABLE task_details ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE task_details ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;
INSERT INTO users_system (username, email, department_code) VALUES ('dev_user_01', 'dev01@corp.internal', 'DEV');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
UPDATE tasks SET status_code = 'IN_PROGRESS' WHERE task_id = 1;
UPDATE projects SET completion_status = 'ACTIVE' WHERE project_id = 1;
UPDATE task_details SET complexity_score = 7 WHERE task_id = 1;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Design review completed successfully', 2);
UPDATE tasks SET severity_level = 2 WHERE task_id = 1;
UPDATE users_system SET phone_number = '555-0101' WHERE user_id = 1;
INSERT INTO projects (project_name, start_date, budget) VALUES ('Infrastructure Update', '2024-05-01', 120000.00);
INSERT INTO tasks (project_id, task_title, estimated_hours) VALUES (2, 'Security patch application', 10);
UPDATE tasks SET severity_level = 1 WHERE task_id = 2;
INSERT INTO task_details (task_id, technical_notes, complexity_score) VALUES (3, 'Patching kernel levels', 9);
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_details ADD COLUMN auto_generated_report BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5,2) DEFAULT 100.00;
INSERT INTO task_comments (task_id, comment_text, author_id, is_pinned) VALUES (3, 'Urgent patch deployment', 1, TRUE);
UPDATE project_assignments SET allocation_percentage = 50.00 WHERE project_id = 1 AND user_id = 2;
UPDATE tasks SET milestone_marker = TRUE WHERE task_id = 3;
UPDATE task_details SET auto_generated_report = TRUE WHERE detail_id = 3;