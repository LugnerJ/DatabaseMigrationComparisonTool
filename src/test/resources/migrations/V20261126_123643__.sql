DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_dev;
DROP ROLE IF EXISTS app_user_mgr;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning',
    created_by INT REFERENCES user_profiles(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES user_profiles(user_id),
    title VARCHAR(250) NOT NULL,
    details TEXT,
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    task_sequence INT,
    category VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_mgr;
GRANT developer_role TO app_user_dev;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;

INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.local', 'System', 'Admin');
INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('dev_user', 'dev@corp.local', 'Developer', 'One');
INSERT INTO projects (project_name, description, budget, created_by) VALUES ('Cloud Migration', 'Moving infrastructure to AWS', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, created_by) VALUES ('Security Audit', 'Reviewing internal network security', 15000.00, 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours, category) VALUES (1, 2, 'Setup VPC', 20, 'Infra');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours, category) VALUES (1, 2, 'Config IAM', 10, 'Security');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours, category) VALUES (2, 1, 'Run Scans', 40, 'Security');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20) DEFAULT 'v1.0';
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INT DEFAULT 5;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;

INSERT INTO project_tasks (project_id, title, estimated_hours, category) VALUES (1, 'Backlog cleanup', 5, 'Admin');
INSERT INTO project_tasks (project_id, title, estimated_hours, category) VALUES (2, 'Report generation', 8, 'Management');
INSERT INTO project_tasks (project_id, title, estimated_hours, category) VALUES (2, 'Stakeholder review', 2, 'Management');
INSERT INTO project_tasks (project_id, title, estimated_hours, category) VALUES (1, 'Database optimization', 15, 'Backend');
INSERT INTO project_tasks (project_id, title, estimated_hours, category) VALUES (1, 'Load balancer config', 12, 'Infra');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 1, 'Project Owner');
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 2;

CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_profiles_username ON user_profiles(username);

ALTER TABLE user_profiles ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE user_profiles ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);

INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('tester_user', 'tester@corp.local', 'Test', 'Automator');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'QA Engineer');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours, category) VALUES (1, 3, 'End to end testing', 30, 'QA');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours, category) VALUES (1, 3, 'Manual UI testing', 10, 'QA');
INSERT INTO project_tasks (project_id, assigned_to, title, estimated_hours, category) VALUES (2, 3, 'Vulnerability scan review', 5, 'QA');

UPDATE project_tasks SET actual_hours = 22 WHERE task_id = 1;
UPDATE project_tasks SET actual_hours = 9 WHERE task_id = 2;
UPDATE project_tasks SET actual_hours = 42 WHERE task_id = 3;
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 4;
UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 5;
UPDATE project_tasks SET actual_hours = 2 WHERE task_id = 6;
UPDATE project_tasks SET actual_hours = 16 WHERE task_id = 7;
UPDATE project_tasks SET actual_hours = 11 WHERE task_id = 8;
UPDATE project_tasks SET actual_hours = 35 WHERE task_id = 9;
UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 10;
UPDATE project_tasks SET actual_hours = 4 WHERE task_id = 11;

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN employee_id INT;

UPDATE user_profiles SET department = 'Engineering' WHERE user_id = 2;
UPDATE user_profiles SET department = 'IT Ops' WHERE user_id = 1;
UPDATE user_profiles SET department = 'QA' WHERE user_id = 3;
UPDATE projects SET internal_code = 'MIG-2024' WHERE project_id = 1;
UPDATE projects SET internal_code = 'AUD-2024' WHERE project_id = 2;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 2;