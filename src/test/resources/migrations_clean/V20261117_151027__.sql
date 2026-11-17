DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_app(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users_app (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 100000.00, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
ALTER TABLE users_app ADD COLUMN full_name VARCHAR(500);
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN department VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects RENAME COLUMN budget TO project_cost;
ALTER TABLE tasks RENAME COLUMN details TO description_text;
ALTER TABLE users_app ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(1000);
INSERT INTO users_app (username, email, full_name) VALUES ('dev_lead', 'lead@company.com', 'Development Lead');
INSERT INTO projects (project_name, project_cost, status, department) VALUES ('Beta Project', 50000.00, 'pending', 'Engineering');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Database Migration', 20);
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_user_email ON users_app(email);
ALTER TABLE users_app ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN comment_log TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE users_app ALTER COLUMN is_active SET DEFAULT FALSE;
INSERT INTO users_app (username, email, full_name) VALUES ('guest', 'guest@corp.com', 'Guest User');
INSERT INTO projects (project_name, project_cost) VALUES ('Gamma', 0.00);
UPDATE tasks SET actual_hours = 5 WHERE task_id = 1;
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;
UPDATE users_app SET is_active = TRUE WHERE username = 'admin_user';
ALTER TABLE projects ADD COLUMN audit_stamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN audit_stamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_app ADD COLUMN audit_stamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN audit_stamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN audit_stamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE users_app ADD COLUMN access_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'assigned';
ALTER TABLE users_app ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_assignments ADD COLUMN priority_offset INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN metadata_json VARCHAR(4000);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER;
ALTER TABLE task_assignments ADD COLUMN sequence_order INTEGER;
ALTER TABLE users_app ADD COLUMN theme_setting VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(255);
ALTER TABLE users_app ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE task_assignments ADD COLUMN review_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN blockers VARCHAR(1000);
ALTER TABLE users_app ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN sub_team VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective VARCHAR(2000);
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(2000);
ALTER TABLE users_app ADD COLUMN referral_source VARCHAR(255);
ALTER TABLE project_members ADD COLUMN certification_date DATE;
ALTER TABLE task_assignments ADD COLUMN approval_id INTEGER;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users_app ADD COLUMN social_handle VARCHAR(255);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN work_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50)