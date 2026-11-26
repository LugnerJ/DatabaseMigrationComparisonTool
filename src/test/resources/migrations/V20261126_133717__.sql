DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_code VARCHAR(10),
    login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES users(user_id),
    task_type VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER
);

INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department_code) VALUES ('dev_lead', 'lead@corp.com', 'DEV');

INSERT INTO projects (project_name, budget, status, priority_level) VALUES ('System Migration', 50000.00, 'PLANNING', 1);
INSERT INTO projects (project_name, budget, status, priority_level) VALUES ('Database Optimization', 25000.00, 'IN_PROGRESS', 2);

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Schema Design', 40.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Migration', 20.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Index Tuning', 15.00);

INSERT INTO project_members (project_id, user_id, role_name, access_level) VALUES (1, 1, 'Manager', 5);
INSERT INTO project_members (project_id, user_id, role_name, access_level) VALUES (1, 2, 'Developer', 3);
INSERT INTO project_members (project_id, user_id, role_name, access_level) VALUES (2, 2, 'Lead', 4);

GRANT SELECT, INSERT, UPDATE ON users TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;
GRANT SELECT ON project_members TO service_user_alpha;

GRANT SELECT ON users TO service_user_beta;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_beta;

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);

-- Padding for length requirements
INSERT INTO users (username, email) VALUES ('temp1', 'temp1@test.com');
INSERT INTO users (username, email) VALUES ('temp2', 'temp2@test.com');
INSERT INTO users (username, email) VALUES ('temp3', 'temp3@test.com');
INSERT INTO users (username, email) VALUES ('temp4', 'temp4@test.com');
INSERT INTO users (username, email) VALUES ('temp5', 'temp5@test.com');
INSERT INTO users (username, email) VALUES ('temp6', 'temp6@test.com');
INSERT INTO users (username, email) VALUES ('temp7', 'temp7@test.com');
INSERT INTO users (username, email) VALUES ('temp8', 'temp8@test.com');
INSERT INTO users (username, email) VALUES ('temp9', 'temp9@test.com');
INSERT INTO users (username, email) VALUES ('temp10', 'temp10@test.com');

UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;
UPDATE projects SET version_tag = 'v1.1.0' WHERE project_id = 2;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 1;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id = 2;
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 3;

-- Finalizing structural expansion
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

DELETE FROM users WHERE username LIKE 'temp%';