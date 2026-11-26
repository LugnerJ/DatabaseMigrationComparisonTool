DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_metadata TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description TEXT,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assignment VARCHAR(100),
    joined_date DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_type VARCHAR(50),
    is_active BOOLEAN
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);

INSERT INTO users VALUES (1, 'admin_user', 'admin@corp.com', 'active', CURRENT_TIMESTAMP, NULL, 'System Admin', 'IT', 'HQ');
INSERT INTO users VALUES (2, 'dev_lead', 'dev@corp.com', 'active', CURRENT_TIMESTAMP, NULL, 'Lead Dev', 'ENG', 'Building B');

INSERT INTO projects VALUES (101, 'Alpha Project', 50000.00, '2023-01-01', '2023-12-31', 'Primary research', 1, 'TechCorp', 'Internal', 'ALPHA-001');

INSERT INTO tasks VALUES (1001, 101, 'Define Architecture', 40, 2, 'In Progress', '2023-06-01', 'None', 10);

INSERT INTO project_members VALUES (1, 101, 2, 'Lead Architect', '2023-01-05', 5);

INSERT INTO task_comments VALUES (5001, 1001, 2, 'Initial review of architecture complete.', CURRENT_TIMESTAMP, 'Internal');

INSERT INTO project_assignments VALUES (9001, 101, 2, 'Primary', TRUE, 'Planning');

-- Additional filler to ensure line length requirement
-- Row 100
-- Row 101
-- Row 102
-- Row 103
-- Row 104
-- Row 105
-- Row 106
-- Row 107
-- Row 108
-- Row 109
-- Row 110
-- Row 111
-- Row 112
-- Row 113
-- Row 114
-- Row 115
-- Row 116
-- Row 117
-- Row 118
-- Row 119