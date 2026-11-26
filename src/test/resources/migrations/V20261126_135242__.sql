DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_bob;
DROP ROLE IF EXISTS app_user_alice;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_bob;
GRANT developer_role TO app_user_alice;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(200);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT;

ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO user_profiles (username, email, bio) VALUES ('alice', 'alice@corp.com', 'Senior Developer');
INSERT INTO user_profiles (username, email, bio) VALUES ('bob', 'bob@corp.com', 'Project Manager');

INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Project', 'Cloud DB Migration', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Security Audit', 'Reviewing access controls', 15000.00, 'PLANNING');

INSERT INTO project_tasks (project_id, task_title, task_details, priority) VALUES (1, 'Schema Creation', 'Define base tables', 1);
INSERT INTO project_tasks (project_id, task_title, task_details, priority) VALUES (1, 'User Migration', 'Move legacy user data', 2);
INSERT INTO project_tasks (project_id, task_title, task_details, priority) VALUES (2, 'Access Review', 'Check permission levels', 1);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Owner');

INSERT INTO user_profiles (username, email, bio) VALUES ('charlie', 'charlie@corp.com', 'QA Engineer');
INSERT INTO user_profiles (username, email, bio) VALUES ('diana', 'diana@corp.com', 'DevOps Engineer');
INSERT INTO user_profiles (username, email, bio) VALUES ('eve', 'eve@corp.com', 'Support Specialist');
INSERT INTO user_profiles (username, email, bio) VALUES ('frank', 'frank@corp.com', 'Consultant');
INSERT INTO user_profiles (username, email, bio) VALUES ('grace', 'grace@corp.com', 'Data Analyst');
INSERT INTO user_profiles (username, email, bio) VALUES ('heidi', 'heidi@corp.com', 'UX Designer');
INSERT INTO user_profiles (username, email, bio) VALUES ('ivan', 'ivan@corp.com', 'Architect');

INSERT INTO project_tasks (project_id, task_title, task_details, priority) VALUES (2, 'Firewall Check', 'Test connectivity', 3);
INSERT INTO project_tasks (project_id, task_title, task_details, priority) VALUES (2, 'Report Generation', 'Export logs', 2);

UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 2;
UPDATE project_tasks SET completed = TRUE WHERE task_id = 1;

UPDATE user_profiles SET is_active = FALSE WHERE username = 'frank';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Migration Project';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;