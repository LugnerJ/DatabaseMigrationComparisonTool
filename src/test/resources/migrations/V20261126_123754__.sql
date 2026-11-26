DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Project Alpha', 'Migration project', 50000.00, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Database Setup', 5, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 4, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Review', 3, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Permissions', 2, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Backup Scripting', 1, 8);
GRANT SELECT, INSERT, UPDATE ON users_system TO migration_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_user;
ALTER TABLE users_system ADD COLUMN phone_number TEXT;
ALTER TABLE users_system ADD COLUMN department TEXT;
ALTER TABLE users_system ADD COLUMN office_location TEXT;
ALTER TABLE users_system ADD COLUMN internal_rank INTEGER;
ALTER TABLE users_system ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_id TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN project_manager TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_code TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
INSERT INTO users_system (username, email, department) VALUES ('dev_one', 'dev1@example.com', 'Engineering');
INSERT INTO users_system (username, email, department) VALUES ('dev_two', 'dev2@example.com', 'Engineering');
INSERT INTO users_system (username, email, department) VALUES ('dev_three', 'dev3@example.com', 'Engineering');
INSERT INTO users_system (username, email, department) VALUES ('dev_four', 'dev4@example.com', 'Engineering');
INSERT INTO users_system (username, email, department) VALUES ('dev_five', 'dev5@example.com', 'Engineering');
INSERT INTO projects (name, budget, status) VALUES ('Project Beta', 75000.00, 'planning');
INSERT INTO projects (name, budget, status) VALUES ('Project Gamma', 25000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Design Phase', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Prototyping', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'User Testing', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Maintenance', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Refactoring', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Documentation', 2);
UPDATE projects SET client_name = 'Alpha Corp' WHERE name = 'Project Alpha';
UPDATE projects SET client_name = 'Beta Solutions' WHERE name = 'Project Beta';
UPDATE projects SET client_name = 'Gamma Group' WHERE name = 'Project Gamma';
UPDATE projects SET risk_score = 10 WHERE status = 'active';
UPDATE projects SET risk_score = 5 WHERE status = 'planning';
UPDATE project_tasks SET tags = ARRAY['urgent', 'core'] WHERE priority > 3;
UPDATE project_tasks SET tags = ARRAY['minor'] WHERE priority <= 2;
UPDATE users_system SET internal_rank = 1 WHERE username = 'admin_user';
UPDATE users_system SET internal_rank = 2 WHERE department = 'Engineering';
UPDATE users_system SET last_updated = CURRENT_TIMESTAMP WHERE is_active = TRUE;
UPDATE project_members SET role = 'Developer' WHERE role IS NULL;
ALTER TABLE users_system ADD COLUMN preferences TEXT;
ALTER TABLE users_system ADD COLUMN login_attempts INTEGER;
ALTER TABLE users_system ADD COLUMN recovery_email TEXT;
ALTER TABLE users_system ADD COLUMN encryption_salt TEXT;
ALTER TABLE users_system ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN project_code TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle TEXT;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
UPDATE projects SET audit_required = TRUE WHERE budget > 40000;
UPDATE projects SET audit_required = FALSE WHERE budget <= 40000;
UPDATE project_tasks SET review_needed = TRUE WHERE priority > 4;
UPDATE project_tasks SET review_needed = FALSE WHERE priority <= 4;
UPDATE users_system SET security_level = 5 WHERE username = 'admin_user';
UPDATE users_system SET security_level = 2 WHERE username != 'admin_user';
UPDATE users_system SET login_attempts = 0;
INSERT INTO projects (name, status) VALUES ('Shadow Project', 'hidden');
INSERT INTO projects (name, status) VALUES ('Cleanup Project', 'active');
INSERT INTO projects (name, status) VALUES ('DevOps Overhaul', 'active');
INSERT INTO projects (name, status) VALUES ('Legacy Migration', 'planning');
INSERT INTO projects (name, status) VALUES ('Cloud Deployment', 'active');
INSERT INTO projects (name, status) VALUES ('Infrastructure Update', 'active');
INSERT INTO projects (name, status) VALUES ('UI Refresh', 'planning');
INSERT INTO projects (name, status) VALUES ('Security Audit', 'active');
INSERT INTO projects (name, status) VALUES ('Performance Tuning', 'active');
INSERT INTO projects (name, status) VALUES ('Data Cleaning', 'active');
INSERT INTO projects (name, status) VALUES ('API Documentation', 'active');
INSERT INTO projects (name, status) VALUES ('Service Integration', 'active');
INSERT INTO projects (name, status) VALUES ('Database Partitioning', 'active');
INSERT INTO projects (name, status) VALUES ('Frontend Migration', 'active');
INSERT INTO projects (name, status) VALUES ('Backend Optimization', 'active');
INSERT INTO projects (name, status) VALUES ('Automated Testing', 'active');
INSERT INTO projects (name, status) VALUES ('Load Balancing', 'active');
INSERT INTO projects (name, status) VALUES ('Containerization', 'active');
INSERT INTO projects (name, status) VALUES ('Secret Management', 'active');
INSERT INTO projects (name, status) VALUES ('Log Aggregation', 'active');
GRANT ALL PRIVILEGES ON TABLE users_system TO migration_user;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_user