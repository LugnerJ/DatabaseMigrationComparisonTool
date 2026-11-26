DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS dev_user_01;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_admin;
GRANT developer_role TO dev_user_01;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    job_title VARCHAR(50),
    office_location VARCHAR(50),
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(12, 2),
    status VARCHAR(20),
    priority_level INTEGER,
    created_by_user_id INTEGER REFERENCES users_profiles(user_id),
    client_name VARCHAR(100),
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to_user_id INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);

ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE users_profiles ADD COLUMN salary_grade INTEGER;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN reviewer_user_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;

ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN device_info VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);

INSERT INTO users_profiles (username, email, department, job_title) VALUES ('admin_user', 'admin@corp.com', 'IT', 'Administrator');
INSERT INTO projects (project_name, project_code, budget) VALUES ('Migration Project', 'MIG-001', 50000.00);
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Schema Migration', 'In Progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup complete.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');

INSERT INTO users_profiles (username, email, department, job_title) VALUES ('dev_one', 'dev1@corp.com', 'Engineering', 'Developer');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Setup Database Users', 'Open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Starting the user role implementation.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'System Engineer');

INSERT INTO users_profiles (username, email, department, job_title) VALUES ('pm_user', 'pm@corp.com', 'Management', 'Project Manager');
INSERT INTO projects (project_name, project_code, budget) VALUES ('Cloud Transition', 'CLD-002', 150000.00);
INSERT INTO tasks (project_id, task_title, status) VALUES (2, 'Review Security Policy', 'Pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Please ensure encryption at rest.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Project Coordinator');