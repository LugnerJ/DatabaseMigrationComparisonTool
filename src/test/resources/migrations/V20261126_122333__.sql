DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@corp.com', 'Developer One');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Project', '2023-01-01', 50000.00, 'Active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Cloud Infra', '2023-06-01', 75000.00, 'Planning');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Schema Design', 'Define table structure', 1, '2023-12-31');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Data Migration', 'Execute sql scripts', 2, '2024-01-15');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Setup VPC', 'Configure network routes', 1, '2023-08-01');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting the schema work.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Draft complete.');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Support');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE users ALTER COLUMN full_name SET DATA TYPE TEXT;
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE TEXT;
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE TEXT;
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role SET DATA TYPE TEXT;
ALTER TABLE projects RENAME TO project_metadata;
ALTER TABLE project_metadata RENAME COLUMN project_name TO title;
ALTER TABLE project_metadata RENAME COLUMN status TO project_status;
ALTER TABLE project_metadata RENAME COLUMN start_date TO initial_start;
ALTER TABLE project_metadata RENAME COLUMN budget TO allocated_budget;
ALTER TABLE project_metadata RENAME COLUMN priority_level TO criticality;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_tasks RENAME COLUMN due_date TO completion_deadline;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO man_hours;
ALTER TABLE users RENAME COLUMN full_name TO display_name;
ALTER TABLE users RENAME COLUMN last_login TO last_access;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role TO job_function;
ALTER TABLE project_assignments RENAME COLUMN assigned_date TO entry_date;
ALTER TABLE project_metadata ALTER COLUMN criticality SET DEFAULT 'Medium';
ALTER TABLE project_tasks ALTER COLUMN man_hours SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN job_function SET DEFAULT 'Standard';
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users RENAME COLUMN department TO team;
ALTER TABLE project_metadata RENAME COLUMN manager_id TO owner_id;
ALTER TABLE project_tasks RENAME COLUMN is_blocked TO is_paused;
ALTER TABLE task_comments RENAME COLUMN revision_number TO ver;
ALTER TABLE project_assignments RENAME COLUMN active_status TO is_enabled;
ALTER TABLE project_metadata ALTER COLUMN allocated_budget TYPE NUMERIC(20,2);
ALTER TABLE project_tasks ALTER COLUMN man_hours TYPE NUMERIC(10,2);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE project_metadata ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN body TYPE VARCHAR(2000);
ALTER TABLE project_assignments ALTER COLUMN job_function TYPE VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_level INTEGER;
ALTER TABLE users ADD COLUMN access_level INTEGER;
ALTER TABLE task_comments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE project_metadata RENAME COLUMN complexity_score TO difficulty;
ALTER TABLE project_tasks RENAME COLUMN impact_level TO severity;
ALTER TABLE users RENAME COLUMN access_level TO clearance;
ALTER TABLE task_comments RENAME COLUMN approved_by TO reviewer_id;
ALTER TABLE project_assignments RENAME COLUMN duration_days TO tenure;
ALTER TABLE project_metadata ADD COLUMN location_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN ref_code VARCHAR(20);
ALTER TABLE users ADD COLUMN location_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN metadata_json VARCHAR(5000);
ALTER TABLE project_assignments ADD COLUMN internal_note VARCHAR(1000);
ALTER TABLE project_metadata RENAME COLUMN location_code TO site_id;
ALTER TABLE project_tasks RENAME COLUMN ref_code TO tag;
ALTER TABLE users RENAME COLUMN location_code TO region;
ALTER TABLE task_comments RENAME COLUMN metadata_json TO payload;
ALTER TABLE project_assignments RENAME COLUMN internal_note TO memo;
ALTER TABLE project_metadata ALTER COLUMN site_id TYPE VARCHAR(20);
ALTER TABLE project_tasks ALTER COLUMN tag TYPE VARCHAR(50);
ALTER TABLE users ALTER COLUMN region TYPE VARCHAR(20);
ALTER TABLE task_comments ALTER COLUMN payload TYPE VARCHAR(10000);
ALTER TABLE project_assignments ALTER COLUMN memo TYPE VARCHAR(2000);