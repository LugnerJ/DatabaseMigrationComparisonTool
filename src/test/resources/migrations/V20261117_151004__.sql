DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    department_code VARCHAR(10),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    login_attempts INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    owner_id INT REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level INT,
    confidentiality_level INT,
    archived BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INT,
    notes TEXT,
    access_granted_at TIMESTAMP,
    revoked_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    status VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    priority VARCHAR(10),
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, department_code, preferred_language) VALUES ('admin', 'admin@sys.local', 'IT', 'en');
INSERT INTO users (username, email, department_code, preferred_language) VALUES ('manager', 'manager@sys.local', 'MGMT', 'en');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Alpha Strategy', 50000.00, 'OPEN', 1);
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Beta Migration', 75000.00, 'PLANNING', 2);
INSERT INTO project_members (project_id, user_id, role, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_members (project_id, user_id, role, allocation_percentage) VALUES (2, 2, 'Lead', 100);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Setup Database', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Clean Data', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Configure Security', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Validate Migration', 20);
UPDATE users SET login_attempts = 0 WHERE username = 'admin';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Alpha Strategy';
UPDATE project_tasks SET priority = 'HIGH' WHERE estimated_hours > 30;
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE task_name = 'Setup Database';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_req INT;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE users ADD COLUMN theme VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN team_size INT;
ALTER TABLE project_members ADD COLUMN security_clearance_granted INT;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE project_members ADD COLUMN department VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN subtask_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;