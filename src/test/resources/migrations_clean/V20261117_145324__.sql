DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_manager;
DROP USER IF EXISTS service_user_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name TEXT,
    last_name TEXT,
    department TEXT,
    phone_number TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    location_code TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    project_category TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER,
    task_type TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_manager;
GRANT SELECT, UPDATE ON users TO service_user_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_editor;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_root', 'root@corp.com', 'System', 'Admin');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'Initial data migration', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Setup DB', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Design Schema', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Write Migrations', 30);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Verify Indexes', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Backup Data', 2);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Restore Test', 4);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Final Validation', 8);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN linkedin_url TEXT;
ALTER TABLE users ADD COLUMN twitter_handle TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_team TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_name TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN skills TEXT;
ALTER TABLE project_members ADD COLUMN office_location TEXT;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level TEXT;
ALTER TABLE project_members ADD COLUMN certification_status TEXT;
ALTER TABLE project_members ADD COLUMN shift_start TIME;
ALTER TABLE project_members ADD COLUMN shift_end TIME;