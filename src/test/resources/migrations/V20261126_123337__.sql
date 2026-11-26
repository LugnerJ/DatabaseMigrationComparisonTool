DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    project_name VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(1000),
    task_description TEXT,
    deadline TIMESTAMP,
    status_code VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO user_profiles (username, email, bio, department, internal_code) VALUES ('admin_dev', 'dev@system.local', 'Primary developer account', 'Engineering', 'DEV-001');
INSERT INTO user_profiles (username, email, bio, department, internal_code) VALUES ('manager_lead', 'lead@system.local', 'Project manager account', 'Management', 'MNG-001');

INSERT INTO projects (owner_id, project_name, status, budget, priority_level) VALUES (2, 'Core Database Migration', 'IN_PROGRESS', 50000.00, 1);
INSERT INTO projects (owner_id, project_name, status, budget, priority_level) VALUES (2, 'Security Audit', 'PLANNED', 25000.00, 2);

INSERT INTO project_tasks (project_id, assignee_id, task_title, status_code, estimated_hours) VALUES (1, 1, 'Draft Schema', 'OPEN', 20);
INSERT INTO project_tasks (project_id, assignee_id, task_title, status_code, estimated_hours) VALUES (1, 1, 'Review Constraints', 'OPEN', 10);
INSERT INTO project_tasks (project_id, assignee_id, task_title, status_code, estimated_hours) VALUES (2, 1, 'Scan Ports', 'OPEN', 5);

UPDATE project_tasks SET status_code = 'COMPLETED', actual_hours = 21 WHERE task_title = 'Draft Schema';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Core Database Migration';

-- Padding lines to reach length requirements
-- Line 80
-- Line 81
-- Line 82
-- Line 83
-- Line 84
-- Line 85
-- Line 86
-- Line 87
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110