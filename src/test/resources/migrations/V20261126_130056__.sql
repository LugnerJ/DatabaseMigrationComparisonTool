DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(500),
    department VARCHAR(100),
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending',
    tags TEXT,
    comments TEXT,
    difficulty_score INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(50) DEFAULT 'read',
    is_lead BOOLEAN DEFAULT FALSE,
    last_login_interaction TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
INSERT INTO users (username, email, full_name, department, role_level) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'IT', 10);
INSERT INTO users (username, email, full_name, department, role_level) VALUES ('dev_one', 'dev1@corp.com', 'Developer One', 'Engineering', 5);
INSERT INTO projects (project_name, project_code, budget, status, manager_id) VALUES ('Core Migration', 'PROJ-001', 50000.00, 'active', 1);
INSERT INTO projects (project_name, project_code, budget, status, manager_id) VALUES ('Legacy Cleanup', 'PROJ-002', 12000.00, 'planned', 1);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, status, difficulty_score) VALUES (1, 'Schema Design', 2, '2024-12-31 23:59:59', 'in_progress', 8);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, status, difficulty_score) VALUES (1, 'User Auth Implementation', 2, '2025-01-15 17:00:00', 'pending', 7);
INSERT INTO project_members (project_id, user_id, access_level, is_lead) VALUES (1, 1, 'admin', TRUE);
INSERT INTO project_members (project_id, user_id, access_level, is_lead) VALUES (1, 2, 'write', FALSE);
INSERT INTO project_members (project_id, user_id, access_level, is_lead) VALUES (2, 2, 'read', FALSE);
UPDATE users SET bio = 'Primary System Administrator with full access' WHERE username = 'admin_user';
UPDATE users SET bio = 'Backend Developer focused on database migrations' WHERE username = 'dev_one';
UPDATE projects SET description = 'Main database migration project for core services' WHERE project_code = 'PROJ-001';
UPDATE tasks SET internal_notes = 'High priority task for phase 1' WHERE task_name = 'Schema Design';
UPDATE tasks SET sequence_order = 1 WHERE task_name = 'Schema Design';
UPDATE tasks SET sequence_order = 2 WHERE task_name = 'User Auth Implementation';
UPDATE project_members SET last_login_interaction = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE project_members SET last_login_interaction = CURRENT_TIMESTAMP WHERE user_id = 2;
INSERT INTO users (username, email, full_name, department) VALUES ('tester_user', 'qa@corp.com', 'Quality Assurance', 'Testing');
INSERT INTO projects (project_name, project_code, status) VALUES ('Performance Testing', 'PROJ-003', 'planning');
INSERT INTO tasks (project_id, task_name, status, difficulty_score) VALUES (3, 'Load Testing', 'pending', 5);
UPDATE users SET role_level = 3 WHERE username = 'tester_user';
UPDATE projects SET budget = 25000.00 WHERE project_code = 'PROJ-003';
UPDATE tasks SET tags = 'qa,performance' WHERE task_name = 'Load Testing';
INSERT INTO project_members (project_id, user_id, access_level) VALUES (3, 3, 'read');
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
INSERT INTO users (username, email, full_name) VALUES ('viewer_user', 'view@corp.com', 'Guest Viewer');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 4, 'read');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE project_code = 'PROJ-001';
UPDATE tasks SET last_updated = CURRENT_TIMESTAMP WHERE task_name = 'Schema Design';
UPDATE users SET updated_at = CURRENT_TIMESTAMP WHERE username = 'admin_user';
INSERT INTO projects (project_name, project_code) VALUES ('Documentation Project', 'PROJ-004');
UPDATE projects SET description = 'Updating technical documentation for all systems' WHERE project_code = 'PROJ-004';
INSERT INTO tasks (project_id, task_name, difficulty_score) VALUES (4, 'Wiki Creation', 3);
UPDATE tasks SET internal_notes = 'Use standard template' WHERE task_name = 'Wiki Creation';
INSERT INTO project_members (project_id, user_id, access_level) VALUES (4, 4, 'read');
UPDATE tasks SET sequence_order = 1 WHERE task_name = 'Wiki Creation';
UPDATE users SET department = 'Management' WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_code = 'PROJ-004';
UPDATE projects SET budget = 5000.00 WHERE project_code = 'PROJ-004';
INSERT INTO users (username, email, full_name) VALUES ('manager_user', 'mng@corp.com', 'Project Manager');
UPDATE users SET role_level = 8 WHERE username = 'manager_user';
UPDATE projects SET manager_id = 5 WHERE project_code = 'PROJ-002';
UPDATE projects SET manager_id = 5 WHERE project_code = 'PROJ-003';
UPDATE projects SET manager_id = 5 WHERE project_code = 'PROJ-004';
UPDATE users SET bio = 'Overseeing project lifecycles' WHERE username = 'manager_user';
UPDATE users SET updated_at = CURRENT_TIMESTAMP WHERE username = 'manager_user';
INSERT INTO project_members (project_id, user_id, access_level, is_lead) VALUES (2, 5, 'admin', TRUE);
INSERT INTO project_members (project_id, user_id, access_level, is_lead) VALUES (3, 5, 'admin', TRUE);
INSERT INTO project_members (project_id, user_id, access_level, is_lead) VALUES (4, 5, 'admin', TRUE);
UPDATE tasks SET status = 'completed' WHERE task_name = 'Schema Design';
UPDATE tasks SET last_updated = CURRENT_TIMESTAMP WHERE task_name = 'Schema Design';
UPDATE tasks SET status = 'in_progress' WHERE task_name = 'User Auth Implementation';
UPDATE tasks SET last_updated = CURRENT_TIMESTAMP WHERE task_name = 'User Auth Implementation';
UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE project_code = 'PROJ-002';
UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE project_code = 'PROJ-003';
UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE project_code = 'PROJ-004';
UPDATE users SET updated_at = CURRENT_TIMESTAMP WHERE username = 'tester_user';
UPDATE users SET updated_at = CURRENT_TIMESTAMP WHERE username = 'viewer_user';
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_one';
UPDATE users SET phone_number = '555-0103' WHERE username = 'tester_user';
UPDATE users SET phone_number = '555-0104' WHERE username = 'manager_user';
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_code = 'PROJ-001';
UPDATE projects SET version_tag = 'v0.1.0' WHERE project_code = 'PROJ-002';
UPDATE projects SET version_tag = 'v0.5.0' WHERE project_code = 'PROJ-003';
UPDATE projects SET version_tag = 'v0.0.1' WHERE project_code = 'PROJ-004';
UPDATE tasks SET comments = 'Initial design reviewed by senior staff' WHERE task_name = 'Schema Design';
UPDATE tasks SET comments = 'Pending peer review' WHERE task_name = 'User Auth Implementation';
UPDATE tasks SET comments = 'Setting up test environment' WHERE task_name = 'Load Testing';
UPDATE tasks SET comments = 'First draft' WHERE task_name = 'Wiki Creation';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'manager_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'tester_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'viewer_user'