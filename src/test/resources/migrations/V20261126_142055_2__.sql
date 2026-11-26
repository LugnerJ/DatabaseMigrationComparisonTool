DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS data_editor;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    department_code VARCHAR(10),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    severity_level INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE editor_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_manager;
GRANT editor_role TO data_editor;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO manager_role;

GRANT SELECT ON projects TO editor_role;
GRANT SELECT, UPDATE ON tasks TO editor_role;
GRANT SELECT ON user_profiles TO editor_role;

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;

INSERT INTO user_profiles (username, email_address, first_name, last_name, security_clearance) 
VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 'TOP_SECRET');

INSERT INTO projects (project_name, description, budget, status, priority)
VALUES ('Alpha Migration', 'Core database infrastructure migration', 50000.00, 'IN_PROGRESS', 1);

INSERT INTO tasks (project_id, title, details, status)
VALUES (1, 'Schema Creation', 'Define core tables for project', 'PENDING');

INSERT INTO task_assignments (task_id, user_id, role_description)
VALUES (1, 1, 'Lead Architect');

INSERT INTO project_members (project_id, user_id, access_level)
VALUES (1, 1, 'ADMIN');

COMMENT ON TABLE user_profiles IS 'Storage for system users and their metadata';
COMMENT ON COLUMN user_profiles.email_address IS 'Primary contact email for the user';
COMMENT ON TABLE projects IS 'Main tracking table for company projects';
COMMENT ON TABLE tasks IS 'Granular task list associated with specific projects';

ALTER TABLE user_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';

CREATE INDEX idx_user_email ON user_profiles(email_address);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_assignment_user ON task_assignments(user_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON tasks(due_date);

ALTER TABLE user_profiles ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);

SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM project_members;
SELECT * FROM task_assignments;