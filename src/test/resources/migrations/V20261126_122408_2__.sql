DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_developer;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url TEXT,
    phone_number TEXT,
    address_city TEXT,
    address_zip TEXT,
    preferences_theme TEXT DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    department_id INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users_profiles(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    archive_status BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned TEXT,
    joined_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    department_code TEXT,
    security_clearance INTEGER DEFAULT 0,
    assigned_by INTEGER REFERENCES users_profiles(user_id),
    note TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title TEXT NOT NULL,
    details TEXT,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    deadline TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'todo',
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_modified_by INTEGER REFERENCES users_profiles(user_id)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_developer;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO projects (name, description, status) VALUES ('Initial Project', 'Migration Project', 'active');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup Database', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Refactor Tables', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Audit', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tuning', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Write Documentation', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Create Backup Scripts', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup CI/CD', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Finalize Migration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cleanup Old Data', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Update Permissions', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Add Constraints', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Optimize Queries', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Test Migration', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deploy to Prod', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Monitor Logs', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Verify Integrity', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Sync Systems', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Notify Stakeholders', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Archiving Logs', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Close Tickets', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Clear Cache', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Review', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Release Note', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Update Version', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Verify Deploy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Finalize Task', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Post Mortem', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Close Sprint', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Update Docs', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cleanup Temp', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Sanity', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'End Process', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'System Shutdown', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Review Code', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Merge PR', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Release Tag', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Close Task', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Done', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Verify', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Report', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Archive', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Submit', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Validate', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Analyze', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Prepare', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Construct', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Refine', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Complete', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Finalize', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Submit PR', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Review', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Approve', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deploy', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Launch', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Check', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Debug', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Solve', 'todo');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Resolve', 'todo');