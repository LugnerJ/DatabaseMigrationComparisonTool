DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reader;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_system(id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_score INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_system(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users_system (username, email, account_level) VALUES ('admin_user', 'admin@corp.local', 10);
INSERT INTO users_system (username, email, account_level) VALUES ('dev_user', 'dev@corp.local', 5);
INSERT INTO projects (name, description, owner_id, budget, priority_score) VALUES ('Alpha Project', 'Core infrastructure', 1, 50000.00, 10);
INSERT INTO project_tasks (project_id, title, details, status, estimated_hours) VALUES (1, 'Setup DB', 'Initial schema deployment', 'DONE', 20);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address_line_2 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS state VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_index INTEGER DEFAULT 1;
ALTER TABLE users_system RENAME COLUMN account_level TO access_tier;
ALTER TABLE projects RENAME COLUMN priority_score TO impact_rating;
ALTER TABLE project_tasks RENAME COLUMN details TO task_description;
INSERT INTO project_tasks (project_id, title, task_description, status, assigned_to, estimated_hours, category, severity_level) 
VALUES (1, 'Refactor Auth', 'Improve security middleware', 'OPEN', 2, 40, 'SECURITY', 5);
INSERT INTO project_tasks (project_id, title, task_description, status, assigned_to, estimated_hours, category, severity_level) 
VALUES (1, 'UI Update', 'Migrate components to new design', 'IN_PROGRESS', 2, 80, 'FRONTEND', 2);
INSERT INTO project_tasks (project_id, title, task_description, status, assigned_to, estimated_hours, category, severity_level) 
VALUES (1, 'API Docs', 'Document endpoints', 'OPEN', 1, 15, 'DOCUMENTATION', 1);
UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET is_completed = TRUE WHERE budget < 1000;
UPDATE project_tasks SET status = 'IN_REVIEW' WHERE status = 'DONE';
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Developer');
ALTER TABLE users_system ALTER COLUMN username SET NOT NULL;
ALTER TABLE users_system ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN severity_level SET DEFAULT 1;
ALTER TABLE users_system ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE users_system ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS internal_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS start_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS end_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verified_by INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS language_preference VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocked_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS start_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS end_time TIMESTAMP;
INSERT INTO users_system (username, email, access_tier, department, job_title) VALUES ('sys_monitor', 'monitor@corp.local', 2, 'IT', 'Operator');
INSERT INTO users_system (username, email, access_tier, department, job_title) VALUES ('qa_tester', 'qa@corp.local', 3, 'QA', 'Analyst');
UPDATE project_tasks SET qa_verified = TRUE, verification_date = CURRENT_TIMESTAMP WHERE status = 'IN_REVIEW';
ALTER TABLE users_system ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE project_tasks ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN client_name TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN client_email TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN tags TYPE VARCHAR(500);
ALTER TABLE users_system ALTER COLUMN office_location TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN contract_id TYPE VARCHAR(100);