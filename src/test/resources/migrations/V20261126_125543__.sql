DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    failed_login_count INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1,
    department_code CHAR(5)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by INTEGER REFERENCES users_system(user_id),
    updated_at TIMESTAMP WITH TIME ZONE,
    priority_rank INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    difficulty_rating SMALLINT,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    access_granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER
);
GRANT SELECT ON users_system TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;
GRANT ALL PRIVILEGES ON TABLE users_system TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_user_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_user_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_manager;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id UUID;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_pattern VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS probation_period_end DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level_label VARCHAR(50);
INSERT INTO users_system (username, email, department_code) VALUES ('admin_user', 'admin@internal.com', 'HR001');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Infrastructure Setup', 50000.00, 'ACTIVE');
INSERT INTO tasks (title, status, estimated_hours) VALUES ('DB Schema Migration', 'PENDING', 40);
INSERT INTO task_comments (comment_text) VALUES ('Initiating complex schema migration process.');
INSERT INTO project_members (role) VALUES ('Project Lead');
INSERT INTO project_assignments (permissions_mask) VALUES (777);
INSERT INTO users_system (username, email, department_code) VALUES ('auditor_user', 'audit@internal.com', 'AUD01');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Compliance Review', 15000.00, 'IN_PROGRESS');
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Log Analysis', 'OPEN', 12);
INSERT INTO task_comments (comment_text) VALUES ('Reviewing audit logs for anomalies.');
INSERT INTO project_members (role) VALUES ('Auditor');
INSERT INTO project_assignments (permissions_mask) VALUES (555);
INSERT INTO users_system (username, email, department_code) VALUES ('dev_lead', 'lead@dev.com', 'IT001');
INSERT INTO projects (project_name, budget, status) VALUES ('API Gateway Implementation', 85000.00, 'PLANNING');
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Endpoints Design', 'PENDING', 24);
INSERT INTO task_comments (comment_text) VALUES ('Finalizing Swagger definitions.');
INSERT INTO project_members (role) VALUES ('Developer');
INSERT INTO project_assignments (permissions_mask) VALUES (666);
INSERT INTO users_system (username, email, department_code) VALUES ('hr_manager', 'hr@internal.com', 'HR002');
INSERT INTO projects (project_name, budget, status) VALUES ('Employee Onboarding Portal', 25000.00, 'OPEN');
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Documentation creation', 'OPEN', 8);
INSERT INTO task_comments (comment_text) VALUES ('Uploading new policy files.');
INSERT INTO project_members (role) VALUES ('Admin');
INSERT INTO project_assignments (permissions_mask) VALUES (744);
INSERT INTO users_system (username, email, department_code) VALUES ('qa_tester', 'qa@test.com', 'QA001');
INSERT INTO projects (project_name, budget, status) VALUES ('System Regression Testing', 30000.00, 'READY');
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Unit test coverage', 'OPEN', 32);
INSERT INTO task_comments (comment_text) VALUES ('Running suite against staging environment.');
INSERT INTO project_members (role) VALUES ('Tester');
INSERT INTO project_assignments (permissions_mask) VALUES (500);