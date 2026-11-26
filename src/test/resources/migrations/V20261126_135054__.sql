DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_priorities;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    department_code VARCHAR(50),
    employee_grade INTEGER,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status_flag CHAR(1),
    project_metadata VARCHAR(1000)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_user_id INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN
);
CREATE TABLE task_priorities (
    priority_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    priority_level VARCHAR(50),
    impact_score FLOAT,
    urgency_score FLOAT,
    last_updated TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_on TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
INSERT INTO users (username, email, department_code, employee_grade, access_level) VALUES ('admin_user', 'admin@company.com', 'MGMT', 10, 1);
INSERT INTO users (username, email, department_code, employee_grade, access_level) VALUES ('dev_user', 'dev@company.com', 'DEV', 5, 2);
INSERT INTO projects (project_name, budget, start_date, manager_id, status_flag) VALUES ('Database Migration', 50000.00, '2023-01-01', 1, 'A');
INSERT INTO tasks (project_id, title, description, assigned_user_id, estimated_hours, is_completed) VALUES (1, 'Initialize DB', 'Run initial schema scripts', 2, 40, FALSE);
INSERT INTO task_priorities (task_id, priority_level, impact_score, urgency_score) VALUES (1, 'HIGH', 9.5, 9.0);
INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (1, 1, 'Initial setup looks good.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_on) VALUES (1, 2, 'Lead Developer', CURRENT_TIMESTAMP);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_flag VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status_flag = 'B' WHERE project_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE task_priorities SET impact_score = 10.0 WHERE task_id = 1;
UPDATE task_comments SET visibility_flag = 'PUBLIC' WHERE comment_id = 1;
UPDATE project_assignments SET skill_required = 'SQL' WHERE assignment_id = 1;
INSERT INTO users (username, email, department_code, employee_grade, access_level) VALUES ('hr_user', 'hr@company.com', 'HR', 7, 3);
INSERT INTO projects (project_name, budget, start_date, manager_id, status_flag) VALUES ('Security Audit', 25000.00, '2023-06-01', 1, 'P');
INSERT INTO tasks (project_id, title, description, assigned_user_id, estimated_hours, is_completed) VALUES (2, 'Audit Tables', 'Review table permissions', 1, 20, FALSE);
INSERT INTO task_priorities (task_id, priority_level, impact_score, urgency_score) VALUES (2, 'CRITICAL', 10.0, 10.0);
INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (2, 3, 'Audit in progress', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_on) VALUES (2, 3, 'HR Consultant', CURRENT_TIMESTAMP);
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
UPDATE users SET profile_summary = 'Senior Administrator' WHERE username = 'admin_user';
UPDATE projects SET region_code = 'US-EAST' WHERE project_id = 1;
UPDATE tasks SET tags = 'infrastructure' WHERE task_id = 1;
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 1;
UPDATE project_assignments SET skill_required = 'Compliance' WHERE assignment_id = 2;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO users (username, email, department_code, employee_grade, access_level) VALUES ('temp_dev', 'temp@company.com', 'DEV', 2, 4);
INSERT INTO projects (project_name, budget, start_date, manager_id, status_flag) VALUES ('Cloud Migration', 100000.00, '2023-12-01', 1, 'N');
INSERT INTO tasks (project_id, title, description, assigned_user_id, estimated_hours, is_completed) VALUES (3, 'Plan Migration', 'Draft cloud strategy', 4, 80, FALSE);
INSERT INTO task_priorities (task_id, priority_level, impact_score, urgency_score) VALUES (3, 'MEDIUM', 5.0, 5.0);
INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (3, 4, 'Cloud architecture needed', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_on) VALUES (3, 4, 'Cloud Engineer', CURRENT_TIMESTAMP);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
UPDATE users SET emergency_contact = 'N/A' WHERE user_id > 0;
UPDATE projects SET priority_rank = 1 WHERE project_id = 1;
UPDATE tasks SET reviewer_id = 1 WHERE task_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET skill_required = 'AWS' WHERE assignment_id = 3;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
INSERT INTO users (username, email, department_code, employee_grade, access_level) VALUES ('audit_user', 'audit@company.com', 'AUDIT', 8, 5);
INSERT INTO projects (project_name, budget, start_date, manager_id, status_flag) VALUES ('Finance Review', 15000.00, '2024-01-01', 1, 'P');
INSERT INTO tasks (project_id, title, description, assigned_user_id, estimated_hours, is_completed) VALUES (4, 'Check Budget', 'Verify project budgets', 5, 30, FALSE);
INSERT INTO task_priorities (task_id, priority_level, impact_score, urgency_score) VALUES (4, 'HIGH', 8.0, 7.0);
INSERT INTO task_comments (task_id, user_id, comment_text, created_at) VALUES (4, 5, 'Financial audit start', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_on) VALUES (4, 5, 'Auditor', CURRENT_TIMESTAMP);
ALTER TABLE users ADD COLUMN badge_number INTEGER;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN original_comment_id INTEGER;
UPDATE users SET badge_number = 1001 WHERE username = 'admin_user';
UPDATE projects SET classification = 'CONFIDENTIAL' WHERE project_id = 1;
UPDATE tasks SET complexity_rating = 3 WHERE task_id = 1;
UPDATE task_comments SET original_comment_id = 1 WHERE comment_id = 1;
UPDATE project_assignments SET skill_required = 'Accounting' WHERE assignment_id = 4;