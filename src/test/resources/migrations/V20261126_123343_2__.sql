DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(10, 2) DEFAULT 0.00,
    bio TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    tags TEXT[]
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20) DEFAULT 'medium'
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
GRANT manager_role TO admin_user;
GRANT employee_role TO staff_user;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO users_profiles (username, email, bio) VALUES ('staff1', 'staff1@sys.local', 'Junior Developer');

INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('System Audit', 12000.00, 'planned');

INSERT INTO project_tasks (project_id, title, severity_level) VALUES (1, 'Database Schema Design', 'high');
INSERT INTO project_tasks (project_id, title, severity_level) VALUES (1, 'API Integration', 'medium');
INSERT INTO project_tasks (project_id, title, severity_level) VALUES (2, 'Security Patching', 'high');

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50) DEFAULT 'pending';

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Project Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Contributor');

UPDATE users_profiles SET login_count = 1 WHERE username = 'admin';
UPDATE projects SET status = 'completed' WHERE project_name = 'System Audit';
UPDATE project_tasks SET actual_hours = 10 WHERE severity_level = 'high';

INSERT INTO users_profiles (username, email) VALUES ('temp1', 'temp1@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp2', 'temp2@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp3', 'temp3@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp4', 'temp4@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp5', 'temp5@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp6', 'temp6@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp7', 'temp7@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp8', 'temp8@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp9', 'temp9@test.com');
INSERT INTO users_profiles (username, email) VALUES ('temp10', 'temp10@test.com');

UPDATE projects SET description = 'Main platform overhaul' WHERE project_id = 1;
UPDATE projects SET description = 'Full security review' WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

INSERT INTO project_tasks (project_id, title, severity_level) VALUES (1, 'Legacy Cleanup', 'low');
INSERT INTO project_tasks (project_id, title, severity_level) VALUES (1, 'Docs Update', 'low');
INSERT INTO project_tasks (project_id, title, severity_level) VALUES (2, 'Log Analysis', 'medium');
INSERT INTO project_tasks (project_id, title, severity_level) VALUES (2, 'Report Generation', 'medium');
INSERT INTO project_tasks (project_id, title, severity_level) VALUES (1, 'Unit Testing', 'high');

UPDATE project_tasks SET verification_status = 'approved' WHERE severity_level = 'high';
UPDATE project_tasks SET verification_status = 'in_review' WHERE severity_level = 'medium';

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO employee_role;