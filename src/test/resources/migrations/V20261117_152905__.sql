DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role TEXT DEFAULT 'staff',
    bio TEXT,
    phone_number TEXT,
    address TEXT,
    last_login TIMESTAMP,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level TEXT DEFAULT 'read'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    completed_at TIMESTAMP,
    complexity_score INTEGER DEFAULT 0
);
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Design', 'DSG'), ('Product', 'PRD'), ('Marketing', 'MKT'), ('Human Resources', 'HR');
INSERT INTO users_profiles (username, email, department_id, role) VALUES ('alice_dev', 'alice@company.com', 1, 'admin'), ('bob_designer', 'bob@company.com', 2, 'user'), ('charlie_pm', 'charlie@company.com', 3, 'admin');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'active'), ('New Interface', 25000.00, 'planned'), ('Market Outreach', 15000.00, 'active');
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Setup DB', 5), (1, 'Refactor API', 8), (2, 'Draft Wireframes', 3), (3, 'Campaign Launch', 7);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by TEXT DEFAULT 'system';
ALTER TABLE users_profiles ADD COLUMN password_hash TEXT DEFAULT 'hashed_value';
ALTER TABLE users_profiles ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN status TEXT DEFAULT 'pending';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 0.0;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
INSERT INTO projects (project_name, budget, status, version_number) VALUES ('Internal Tools', 5000.00, 'active', 1);
INSERT INTO project_tasks (project_id, title, complexity_score, status) VALUES (4, 'Documentation', 2, 'in-progress');
UPDATE users_profiles SET role = 'superuser' WHERE username = 'alice_dev';
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';
UPDATE departments SET is_active = FALSE WHERE code = 'MKT';
DELETE FROM project_tasks WHERE complexity_score < 1;
INSERT INTO departments (name, code, manager_id) SELECT 'Research', 'RND', user_id FROM users_profiles WHERE username = 'alice_dev';
ALTER TABLE project_tasks RENAME COLUMN details TO task_description;
ALTER TABLE projects RENAME COLUMN description TO overview;
ALTER TABLE users_profiles RENAME COLUMN bio TO profile_summary;
ALTER TABLE project_members RENAME COLUMN permission_level TO access_rights;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE users_profiles ALTER COLUMN role SET DEFAULT 'guest';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE departments ADD COLUMN location_region TEXT;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
INSERT INTO users_profiles (username, email, role) VALUES ('guest_user', 'guest@example.com', 'guest');
INSERT INTO project_tasks (title, complexity_score) VALUES ('General Cleanup', 1);
UPDATE projects SET tags = 'high-priority' WHERE status = 'active';
UPDATE users_profiles SET internal_rank = 100 WHERE role = 'superuser';
UPDATE project_tasks SET priority_level = 'high' WHERE complexity_score > 5;
UPDATE departments SET location_region = 'Global' WHERE name = 'Engineering';
UPDATE project_members SET is_primary_contact = TRUE WHERE joined_date > '2023-01-01';
DELETE FROM project_tasks WHERE title = 'General Cleanup';
ALTER TABLE departments ADD COLUMN cost_center TEXT;
ALTER TABLE users_profiles ADD COLUMN employment_type TEXT;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ALTER COLUMN cost_center SET DEFAULT 'UNKNOWN';
ALTER TABLE users_profiles ALTER COLUMN employment_type SET DEFAULT 'contractor';
ALTER TABLE projects ALTER COLUMN risk_level SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN impact_score SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN hourly_rate SET DEFAULT 0.0;