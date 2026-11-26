DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    date_of_birth DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by_id INTEGER REFERENCES users_profiles(profile_id),
    is_public BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    profile_id INTEGER REFERENCES users_profiles(profile_id),
    role_id INTEGER REFERENCES roles(role_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    assigned_to_id INTEGER REFERENCES users_profiles(profile_id),
    status VARCHAR(50) DEFAULT 'todo',
    priority VARCHAR(20) DEFAULT 'medium',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO roles (role_name, description, priority_level) VALUES ('Admin', 'Full System Access', 100);
INSERT INTO roles (role_name, description, priority_level) VALUES ('Manager', 'Can create and edit projects', 50);
INSERT INTO roles (role_name, description, priority_level) VALUES ('Viewer', 'Read only access', 10);

INSERT INTO users_profiles (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO users_profiles (username, email, full_name) VALUES ('dev_user', 'dev@corp.com', 'Developer User');

INSERT INTO projects (project_code, project_name, budget, start_date) VALUES ('PRJ-001', 'Data Migration Alpha', 50000.00, '2023-01-01');
INSERT INTO projects (project_code, project_name, budget, start_date) VALUES ('PRJ-002', 'Infrastructure Upgrade', 125000.00, '2023-06-01');

INSERT INTO project_tasks (project_id, task_name, task_details, priority, estimated_hours) VALUES (1, 'Initial Analysis', 'Review existing schemas', 'high', 20);
INSERT INTO project_tasks (project_id, task_name, task_details, priority, estimated_hours) VALUES (1, 'Documentation', 'Create migration guides', 'low', 10);
INSERT INTO project_tasks (project_id, task_name, task_details, priority, estimated_hours) VALUES (2, 'Server Patching', 'Update OS packages', 'high', 40);

ALTER TABLE users_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);

UPDATE users_profiles SET department = 'Engineering' WHERE username = 'admin_user';
UPDATE users_profiles SET department = 'IT Ops' WHERE username = 'dev_user';
UPDATE projects SET version_number = '1.0.0' WHERE project_code = 'PRJ-001';
UPDATE projects SET category = 'Database' WHERE project_code = 'PRJ-001';
UPDATE project_tasks SET verification_code = 'V-101' WHERE task_name = 'Initial Analysis';

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_project_members_profile ON project_members(profile_id);

INSERT INTO project_members (project_id, profile_id, role_id, is_lead) VALUES (1, 1, 1, TRUE);
INSERT INTO project_members (project_id, profile_id, role_id, is_lead) VALUES (2, 2, 2, FALSE);

COMMENT ON TABLE projects IS 'Main repository for project metadata';
COMMENT ON TABLE project_tasks IS 'Individual tasks associated with projects';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget for the project in USD';
COMMENT ON COLUMN users_profiles.last_login IS 'Timestamp of the last successful authentication';