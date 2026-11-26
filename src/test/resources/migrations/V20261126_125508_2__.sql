DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    account_status TEXT DEFAULT 'verified'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    location TEXT,
    birth_date DATE,
    department TEXT,
    job_title TEXT,
    phone_number TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    preferred_language TEXT DEFAULT 'en',
    timezone TEXT DEFAULT 'UTC',
    profile_picture_url TEXT,
    social_handle TEXT,
    internal_rating NUMERIC(5,2) DEFAULT 0.00
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    due_date DATE,
    budget NUMERIC(15,2),
    client_name TEXT,
    status TEXT DEFAULT 'planning',
    priority_level INTEGER DEFAULT 1,
    lead_user_id INTEGER REFERENCES application_users(user_id),
    is_archived BOOLEAN DEFAULT FALSE,
    project_code TEXT UNIQUE,
    confidentiality_level INTEGER DEFAULT 1,
    tags TEXT[],
    documentation_path TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES application_users(user_id),
    status TEXT DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    priority INTEGER DEFAULT 2,
    completion_percentage INTEGER DEFAULT 0,
    is_blocking BOOLEAN DEFAULT FALSE,
    milestone_id INTEGER,
    created_by INTEGER REFERENCES application_users(user_id),
    task_category TEXT,
    complexity_score INTEGER DEFAULT 1
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_name TEXT,
    access_level TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INTEGER DEFAULT 40,
    notes TEXT,
    assignment_status TEXT DEFAULT 'active'
);
GRANT SELECT, INSERT, UPDATE ON application_users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT ON application_users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO projects (project_name, start_date, project_code) VALUES ('Core System Refactor', '2024-01-01', 'CSR-001');
INSERT INTO projects (project_name, start_date, project_code) VALUES ('Database Migration', '2024-02-01', 'DM-002');
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (1, 'Indexing Strategy', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (2, 'Data Extraction', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (2, 'Data Transformation', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (2, 'Validation Logic', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (1, 'Documentation Draft', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (1, 'Initial Audit', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (2, 'Error Handling', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, task_name, created_by) VALUES (2, 'Cleanup Scripts', 1);
ALTER TABLE application_users ADD COLUMN middle_name TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_id TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;