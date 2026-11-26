DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(100),
    department VARCHAR(50),
    years_of_experience INTEGER,
    certification_level VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_address TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN exit_date DATE;
ALTER TABLE users ADD COLUMN job_title VARCHAR(50);
ALTER TABLE users ADD COLUMN manager_id INTEGER;

ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN site_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_allocation INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_entry TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tool_requirement VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;

INSERT INTO users (user_id, username, email, is_active) VALUES (1, 'admin', 'admin@system.com', TRUE);
INSERT INTO users (user_id, username, email, is_active) VALUES (2, 'dev1', 'dev1@system.com', TRUE);
INSERT INTO projects (project_id, project_name, budget) VALUES (101, 'Migration Alpha', 50000.00);
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1001, 101, 'Setup Database');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1002, 101, 'Configure Networking');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1003, 101, 'Define Schemas');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1004, 101, 'Load Initial Data');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1005, 101, 'Security Review');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1006, 101, 'Optimize Queries');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1007, 101, 'Backup Strategy');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1008, 101, 'User Training');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1009, 101, 'Documentation');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1010, 101, 'Go-Live');