DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user_admin;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER REFERENCES users_system(id),
    description TEXT,
    priority_level INTEGER
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_system(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    tags TEXT[]
);
GRANT SELECT, INSERT, UPDATE ON users_system TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON users_system TO viewer_role;
GRANT SELECT ON projects TO viewer_role;
GRANT SELECT ON project_members TO viewer_role;
GRANT SELECT ON project_tasks TO viewer_role;
GRANT manager_role TO app_user_admin;
INSERT INTO users_system (username, email, user_metadata) VALUES ('admin_user', 'admin@internal.corp', 'Superuser account');
INSERT INTO projects (project_name, start_date, budget, status, owner_id) VALUES ('Alpha Project', '2023-01-01', 50000.00, 'active', 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Initial Analysis', 5, 40);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Database Design', 8, 80);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'API Development', 7, 120);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Frontend Integration', 6, 100);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Quality Assurance', 9, 60);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Documentation', 3, 20);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Deployment Prep', 4, 15);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Load Testing', 7, 30);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Security Review', 8, 45);
INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Final Build', 5, 10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address_line_1 TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_sort_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP;