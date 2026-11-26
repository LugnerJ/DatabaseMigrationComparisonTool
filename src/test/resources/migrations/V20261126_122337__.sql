DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT,
    preferences_code VARCHAR(50),
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    priority_score INTEGER,
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    version_label VARCHAR(20)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    access_token VARCHAR(255)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    task_details TEXT,
    effort_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    verification_code VARCHAR(100),
    category_label VARCHAR(50),
    severity_level VARCHAR(20),
    completion_note TEXT
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN manager_id INTEGER;
INSERT INTO users (username, email, is_active, profile_data, security_level) VALUES ('admin_user', 'admin@example.com', TRUE, 'System Administrator', 10);
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Initial Setup', 10000.00, 'OPEN');
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (1, 'Initialize Database', 5);
INSERT INTO users (username, email, is_active, security_level) SELECT 'user_01', 'u01@test.com', TRUE, 1;
INSERT INTO users (username, email, is_active, security_level) SELECT 'user_02', 'u02@test.com', TRUE, 1;
INSERT INTO users (username, email, is_active, security_level) SELECT 'user_03', 'u03@test.com', TRUE, 1;
INSERT INTO users (username, email, is_active, security_level) SELECT 'user_04', 'u04@test.com', TRUE, 1;
INSERT INTO users (username, email, is_active, security_level) SELECT 'user_05', 'u05@test.com', TRUE, 1;
INSERT INTO projects (owner_id, title, budget, status) VALUES (2, 'Alpha Project', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (owner_id, title, budget, status) VALUES (3, 'Beta Project', 75000.00, 'PLANNING');
INSERT INTO projects (owner_id, title, budget, status) VALUES (4, 'Gamma Project', 12000.00, 'CLOSED');
INSERT INTO projects (owner_id, title, budget, status) VALUES (5, 'Delta Project', 99000.00, 'REVIEW');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Analyst');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (4, 4, 'Designer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (5, 5, 'Developer');
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (2, 'Planning Phase', 20);
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (3, 'Requirement Gathering', 40);
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (4, 'Architecture Design', 60);
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (5, 'Code Implementation', 120);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET version_label = 'V1.0' WHERE status = 'OPEN';
UPDATE project_tasks SET severity_level = 'HIGH' WHERE effort_hours > 50;
UPDATE project_tasks SET severity_level = 'LOW' WHERE effort_hours <= 50;
ALTER TABLE users ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN audit_performed_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_access_level INTEGER;
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
INSERT INTO users (username, email, security_level) VALUES ('temp_01', 't1@corp.com', 0);
INSERT INTO users (username, email, security_level) VALUES ('temp_02', 't2@corp.com', 0);
INSERT INTO projects (title, budget) VALUES ('Temporary Project', 0);
INSERT INTO project_tasks (task_name, effort_hours) VALUES ('Maintenance', 1);
UPDATE users SET is_active = FALSE WHERE username = 'temp_01';
UPDATE users SET is_active = FALSE WHERE username = 'temp_02';
UPDATE projects SET status = 'ARCHIVED' WHERE title = 'Temporary Project';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Maintenance';