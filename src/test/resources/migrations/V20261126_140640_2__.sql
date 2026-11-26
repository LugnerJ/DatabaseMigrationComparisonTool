DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending',
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_name TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_assignments TO developer_role;
GRANT SELECT ON project_members TO developer_role;
INSERT INTO users (username, email, full_name, bio) VALUES ('admin_user', 'admin@corp.com', 'Admin User', 'System Administrator');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'Initial database migration project', 50000.00, 'in_progress');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Setup Database', 'Configure initial schema', 10, 'completed');
INSERT INTO task_assignments (task_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN verification_code TEXT;
ALTER TABLE task_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE task_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
INSERT INTO users (username, email, full_name, bio, department, office_location) VALUES ('dev_one', 'dev1@corp.com', 'Developer One', 'Backend Engineer', 'Engineering', 'Building A');
INSERT INTO users (username, email, full_name, bio, department, office_location) VALUES ('dev_two', 'dev2@corp.com', 'Developer Two', 'Frontend Engineer', 'Engineering', 'Building B');
INSERT INTO projects (project_name, description, budget, status, client_name, priority_level) VALUES ('Beta Release', 'Second phase', 75000.00, 'active', 'Acme Corp', 2);
INSERT INTO tasks (project_id, title, description, priority, status, category) VALUES (2, 'API Integration', 'Connect to legacy system', 5, 'in_progress', 'Backend');
INSERT INTO tasks (project_id, title, description, priority, status, category) VALUES (2, 'UI Components', 'Design system update', 3, 'planned', 'Frontend');
INSERT INTO task_assignments (task_id, user_id, role_name, efficiency_rating) VALUES (2, 2, 'Backend Developer', 9);
INSERT INTO task_assignments (task_id, user_id, role_name, efficiency_rating) VALUES (3, 3, 'Frontend Developer', 8);
INSERT INTO project_members (project_id, user_id, security_clearance) VALUES (2, 2, 1);
INSERT INTO project_members (project_id, user_id, security_clearance) VALUES (2, 3, 1);
UPDATE users SET bio = 'Senior Systems Architect' WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET status = 'completed' WHERE title = 'Setup Database';
UPDATE task_assignments SET comments = 'Optimized SQL queries during task' WHERE assignment_id = 1;
UPDATE project_members SET project_role_description = 'Overseeing project integrity' WHERE member_id = 1;
ALTER TABLE users ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN owner_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN temporary_login_token TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN hours_logged NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN task_approval_status TEXT;
ALTER TABLE project_members ADD COLUMN emergency_access BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN notification_preference TEXT;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN social_security_fragment TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE project_members ADD COLUMN meeting_availability BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN geo_region TEXT;
ALTER TABLE tasks ADD COLUMN incident_report_ref TEXT;
ALTER TABLE task_assignments ADD COLUMN review_deadline DATE;
ALTER TABLE project_members ADD COLUMN training_completed_date DATE;
ALTER TABLE users ADD COLUMN security_question_answer TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_contact TEXT;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE task_assignments ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN department_assignment_date DATE;
ALTER TABLE users ADD COLUMN password_reset_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager_contact TEXT;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE task_assignments ADD COLUMN equipment_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE