DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(50),
    priority_index INTEGER,
    status_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    phase_identifier VARCHAR(10)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    visibility_mode VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    access_granted TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON tasks TO project_viewer;
GRANT SELECT ON task_comments TO project_viewer;
GRANT SELECT ON project_assignments TO project_viewer;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(12, 2);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_title SET NOT NULL;
INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@company.local', 10);
INSERT INTO projects (project_name, budget, status_code) VALUES ('Alpha Project', 50000.00, 'OPEN');
INSERT INTO tasks (task_title, estimated_hours) VALUES ('Initial Setup', 40);
INSERT INTO task_comments (comment_body) VALUES ('Starting development phase');
INSERT INTO project_assignments (assignment_role) VALUES ('Lead Developer');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@company.local');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@company.local');
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 75000.00);
INSERT INTO tasks (task_title, estimated_hours) VALUES ('Refactoring', 20);
INSERT INTO task_comments (comment_body) VALUES ('Refactoring the core module');
INSERT INTO project_assignments (assignment_role) VALUES ('Consultant');
INSERT INTO users (username, email) VALUES ('intern_a', 'intern@company.local');
INSERT INTO users (username, email) VALUES ('manager_a', 'manager@company.local');
INSERT INTO projects (project_name, budget) VALUES ('Gamma Project', 12000.00);
INSERT INTO tasks (task_title, estimated_hours) VALUES ('Documentation', 10);
INSERT INTO task_comments (comment_body) VALUES ('Drafting API docs');
INSERT INTO project_assignments (assignment_role) VALUES ('Technical Writer');
INSERT INTO users (username, email) VALUES ('hr_lead', 'hr@company.local');
INSERT INTO users (username, email) VALUES ('tester_one', 'tester@company.local');
INSERT INTO projects (project_name, budget) VALUES ('Delta Project', 99000.00);
INSERT INTO tasks (task_title, estimated_hours) VALUES ('Unit Testing', 30);
INSERT INTO task_comments (comment_body) VALUES ('Executing tests');
INSERT INTO project_assignments (assignment_role) VALUES ('QA Specialist');
INSERT INTO users (username, email) VALUES ('security_lead', 'sec@company.local');
INSERT INTO users (username, email) VALUES ('dev_ops', 'ops@company.local');
INSERT INTO projects (project_name, budget) VALUES ('Epsilon Project', 45000.00);
INSERT INTO tasks (task_title, estimated_hours) VALUES ('CI/CD Setup', 25);
INSERT INTO task_comments (comment_body) VALUES ('Pipeline configured');
INSERT INTO project_assignments (assignment_role) VALUES ('DevOps Engineer');
INSERT INTO users (username, email) VALUES ('support_lead', 'support@company.local');
INSERT INTO users (username, email) VALUES ('designer_one', 'design@company.local');
INSERT INTO projects (project_name, budget) VALUES ('Zeta Project', 55000.00);
INSERT INTO tasks (task_title, estimated_hours) VALUES ('UI/UX Review', 15);
INSERT INTO task_comments (comment_body) VALUES ('Finished design review');
INSERT INTO project_assignments (assignment_role) VALUES ('UI Designer');
INSERT INTO users (username, email) VALUES ('architect_a', 'arch@company.local');
INSERT INTO users (username, email) VALUES ('data_eng', 'data@company.local');
INSERT INTO projects (project_name, budget) VALUES ('Eta Project', 80000.00);
INSERT INTO tasks (task_title, estimated_hours) VALUES ('Database Migration', 50);
INSERT INTO task_comments (comment_body) VALUES ('Migration scripts ready');
INSERT INTO project_assignments (assignment_role) VALUES ('Data Architect');
INSERT INTO users (username, email) VALUES ('legal_adviser', 'legal@company.local');
INSERT INTO users (username, email) VALUES ('sys_admin', 'sysadmin@company.local');
INSERT INTO projects (project_name, budget) VALUES ('Theta Project', 20000.00);
INSERT INTO tasks (task_title, estimated_hours) VALUES ('Compliance Check', 5);
INSERT INTO task_comments (comment_body) VALUES ('Audit passed');
INSERT INTO project_assignments (assignment_role) VALUES ('Compliance Auditor');