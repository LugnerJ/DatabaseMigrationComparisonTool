DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(150) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    progress_percentage INTEGER DEFAULT 0,
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT ON users TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON project_members TO report_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@corp.com');
INSERT INTO users (username, email) VALUES ('tester', 'tester@corp.com');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'active');
INSERT INTO projects (owner_id, title, budget, status) VALUES (2, 'Beta Project', 75000.00, 'planning');
INSERT INTO tasks (project_id, assignee_id, task_name, priority) VALUES (1, 2, 'Database Schema Design', 5);
INSERT INTO tasks (project_id, assignee_id, task_name, priority) VALUES (1, 3, 'Initial Unit Testing', 3);
INSERT INTO tasks (project_id, assignee_id, task_name, priority) VALUES (2, 2, 'Feature Specification', 4);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA Engineer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Architect');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimation_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN;
ALTER TABLE project_members ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(50);
UPDATE users SET department = 'IT' WHERE user_id = 1;
UPDATE users SET department = 'Engineering' WHERE user_id = 2;
UPDATE users SET department = 'QA' WHERE user_id = 3;
UPDATE projects SET client_name = 'Internal' WHERE project_id = 1;
UPDATE projects SET client_name = 'External Corp' WHERE project_id = 2;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 3;
UPDATE project_members SET permissions_level = 'admin' WHERE user_id = 1;
UPDATE project_members SET permissions_level = 'editor' WHERE user_id = 2;
UPDATE project_members SET permissions_level = 'viewer' WHERE user_id = 3;
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users ADD COLUMN audit_log_id UUID;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_impact BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_bug BOOLEAN;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN;
ALTER TABLE tasks ADD COLUMN peer_reviewed BOOLEAN;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN timezone_offset INTEGER;
ALTER TABLE project_members ADD COLUMN contact_frequency VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_method VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hardware_assigned VARCHAR(50)