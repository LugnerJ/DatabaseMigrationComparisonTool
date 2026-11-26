DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    account_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(50),
    department_name VARCHAR(100),
    office_location VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en',
    last_login_time TIMESTAMP,
    internal_notes TEXT,
    phone_extension INT,
    security_clearance_level INT DEFAULT 1,
    emergency_contact_name VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    budget_allocation NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'planned',
    priority_level INT DEFAULT 1,
    client_name VARCHAR(200),
    contract_reference_number VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    assignment_role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    assigned_user_id INT,
    severity_rank INT,
    milestone_marker BOOLEAN DEFAULT FALSE,
    dependency_task_id INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON users_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO users_profiles (username, email_address, account_type) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (project_name, start_date, status_code) VALUES ('Alpha Deployment', '2023-01-01', 'active');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial Setup', 40.00);

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category_label VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN work_anniversary DATE;
ALTER TABLE users_profiles ADD COLUMN manager_id INT;
ALTER TABLE users_profiles ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_set_tag VARCHAR(100);
ALTER TABLE project_members ADD COLUMN evaluation_score INT;
ALTER TABLE project_members ADD COLUMN reporting_line_id INT;
ALTER TABLE project_members ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users_profiles(email_address);

INSERT INTO users_profiles (username, email_address, account_type) VALUES ('manager_01', 'mgr1@corp.com', 'manager');
INSERT INTO projects (project_name, start_date, status_code) VALUES ('Beta Migration', '2024-05-01', 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Database Schema Sync', 12.50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'API Endpoint Creation', 24.00);
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (2, 2, 'Analyst');

UPDATE projects SET budget_allocation = 50000.00 WHERE project_name = 'Alpha Deployment';
UPDATE project_tasks SET severity_rank = 1 WHERE task_name = 'Initial Setup';
UPDATE users_profiles SET department_name = 'Engineering' WHERE username = 'admin_user';

-- End of migration script sequence --