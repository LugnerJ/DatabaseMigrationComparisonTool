DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS audit_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    department VARCHAR(100),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    effort_estimate_hours INT,
    actual_hours INT,
    task_type VARCHAR(50),
    phase VARCHAR(50)
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON users TO audit_user;
GRANT SELECT ON projects TO audit_user;
GRANT SELECT ON project_members TO audit_user;
GRANT SELECT ON project_tasks TO audit_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN legacy_id VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN industry_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN governance_policy TEXT;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN service_level_agreement TEXT;
ALTER TABLE project_members ADD COLUMN external_contributor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_expiry DATE;
ALTER TABLE project_members ADD COLUMN billing_rate_per_hour NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE project_members ADD COLUMN primary_skillset TEXT;
ALTER TABLE project_members ADD COLUMN secondary_skillset TEXT;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_members ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN related_url TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@corp.com', 'IT', 'Administrator');
INSERT INTO users (username, email, department, job_title) VALUES ('manager', 'manager@corp.com', 'Management', 'Project Lead');
INSERT INTO projects (title, project_code, status, budget) VALUES ('Migration Alpha', 'MIG-001', 'Active', 50000.00);
INSERT INTO projects (title, project_code, status, budget) VALUES ('Infrastructure Beta', 'INF-002', 'Planning', 120000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Editor');
INSERT INTO project_tasks (project_id, title, task_type) VALUES (1, 'Database Initialization', 'Setup');
INSERT INTO project_tasks (project_id, title, task_type) VALUES (1, 'User Migration', 'Data');
UPDATE users SET login_count = 1 WHERE username = 'admin';
UPDATE projects SET risk_score = 5 WHERE project_code = 'MIG-001';
UPDATE project_tasks SET effort_estimate_hours = 10 WHERE task_type = 'Setup';
UPDATE project_tasks SET effort_estimate_hours = 40 WHERE task_type = 'Data';