DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS project_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    department TEXT,
    bio TEXT,
    preferences_data TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_archived BOOLEAN DEFAULT FALSE,
    project_code TEXT UNIQUE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_name TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES app_users(user_id),
    task_description TEXT,
    task_status TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('analyst_user', 'analyst@example.com');
INSERT INTO projects (owner_id, project_name, start_date, project_code, priority_level) 
VALUES (1, 'Alpha Project', '2023-01-01', 'ALPH-001', 1);

GRANT SELECT, INSERT, UPDATE ON app_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;
GRANT SELECT ON project_members TO project_analyst;

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_project_code ON projects(project_code);

ALTER TABLE app_users ADD COLUMN phone_number TEXT;
ALTER TABLE app_users ADD COLUMN middle_name TEXT;
ALTER TABLE app_users ADD COLUMN address_line1 TEXT;
ALTER TABLE app_users ADD COLUMN address_line2 TEXT;
ALTER TABLE app_users ADD COLUMN city TEXT;
ALTER TABLE app_users ADD COLUMN state_province TEXT;
ALTER TABLE app_users ADD COLUMN zip_code TEXT;
ALTER TABLE app_users ADD COLUMN country TEXT;
ALTER TABLE projects ADD COLUMN project_manager_name TEXT;
ALTER TABLE projects ADD COLUMN client_company TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE users_metadata ADD COLUMN office_location TEXT;
ALTER TABLE users_metadata ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE users_metadata ADD COLUMN hire_date DATE;
ALTER TABLE users_metadata ADD COLUMN job_title TEXT;
ALTER TABLE users_metadata ADD COLUMN salary_grade INTEGER;
ALTER TABLE users_metadata ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE users_metadata ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users_metadata ADD COLUMN emergency_contact_phone TEXT;

INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'Initial Setup', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'Database Schema', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'API Design', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'UI Prototyping', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'Security Review', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'Performance Testing', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'Deployment Planning', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'Compliance Check', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'User Documentation', 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, task_status) VALUES (1, 'Final Release', 'PLANNED');

INSERT INTO users_metadata (user_id, department, job_title) VALUES (1, 'IT', 'Administrator');
INSERT INTO users_metadata (user_id, department, job_title) VALUES (2, 'Analytics', 'Analyst');