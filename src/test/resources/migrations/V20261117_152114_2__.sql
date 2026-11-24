DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_auth(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_description TEXT,
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);
INSERT INTO users_auth (username, email, access_level) VALUES ('admin', 'admin@system.local', 10);
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Alpha Expansion', 1, 50000.00, 'OPEN');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Core Module', 2, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'UI Interface', 3, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Migration', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Review', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Documentation', 4, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API Integration', 2, 25);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Deployment', 1, 8);
GRANT SELECT, INSERT, UPDATE ON users_auth TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_ref_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN password_hash_strategy VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN department VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN hire_date DATE;
ALTER TABLE users_auth ADD COLUMN reports_to_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER REFERENCES users_auth(user_id);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);
UPDATE projects SET complexity_score = 5 WHERE budget > 10000;
UPDATE project_tasks SET priority = 5 WHERE estimated_hours > 50;
UPDATE users_auth SET department = 'IT' WHERE access_level > 5;
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 15000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Project', 25000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta Project', 35000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Epsilon Project', 45000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Zeta Project', 55000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Eta Project', 65000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Theta Project', 75000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Iota Project', 85000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Kappa Project', 95000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Lambda Project', 105000.00, 'PLANNING');
INSERT INTO users_auth (username, email) VALUES ('user1', 'u1@test.com');
INSERT INTO users_auth (username, email) VALUES ('user2', 'u2@test.com');
INSERT INTO users_auth (username, email) VALUES ('user3', 'u3@test.com');
INSERT INTO users_auth (username, email) VALUES ('user4', 'u4@test.com');
INSERT INTO users_auth (username, email) VALUES ('user5', 'u5@test.com');
INSERT INTO users_auth (username, email) VALUES ('user6', 'u6@test.com');
INSERT INTO users_auth (username, email) VALUES ('user7', 'u7@test.com');
INSERT INTO users_auth (username, email) VALUES ('user8', 'u8@test.com');
INSERT INTO users_auth (username, email) VALUES ('user9', 'u9@test.com');
INSERT INTO users_auth (username, email) VALUES ('user10', 'u10@test.com');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (3, 3, 'Designer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (4, 4, 'Tester');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (5, 5, 'Consultant');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (6, 6, 'Architect');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (7, 7, 'Support');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (8, 8, 'Lead');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (9, 9, 'Intern');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (10, 10, 'Director');
UPDATE projects SET is_confidential = TRUE WHERE budget > 90000;
UPDATE project_tasks SET actual_hours = estimated_hours WHERE completed = TRUE;
UPDATE users_auth SET mfa_enabled = TRUE WHERE access_level > 8;
UPDATE projects SET region = 'EMEA' WHERE project_id % 2 = 0;
UPDATE projects SET region = 'APAC' WHERE project_id % 2 != 0;
UPDATE users_auth SET office_location = 'London' WHERE user_id < 5;
UPDATE users_auth SET office_location = 'Tokyo' WHERE user_id >= 5;