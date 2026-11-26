DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO app_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50),
    department_code INTEGER,
    last_login_date TIMESTAMP,
    profile_bio TEXT,
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INTEGER REFERENCES users(user_id),
    category_id INTEGER,
    tags VARCHAR(500),
    version_label VARCHAR(50),
    completion_percentage INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status_flag VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP,
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20),
    reaction_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_gate_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@internal.corp', 'ACTIVE');
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Core System Refactor', 500000.00, 1);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Initialize Schema', 'IN_PROGRESS', 40);
INSERT INTO task_comments (comment_body) VALUES ('Project initialization commenced.');
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Project Manager', TRUE);
INSERT INTO users (username, email, account_status) VALUES ('dev_one', 'dev1@internal.corp', 'ACTIVE');
INSERT INTO users (username, email, account_status) VALUES ('dev_two', 'dev2@internal.corp', 'ACTIVE');
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Data Pipeline Migration', 250000.00, 2);
INSERT INTO projects (project_name, budget, priority_level) VALUES ('User Auth Service', 125000.00, 3);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Database Indexing', 'PENDING', 20);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Security Patching', 'COMPLETED', 15);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Unit Test Coverage', 'PENDING', 60);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Logging Implementation', 'IN_PROGRESS', 30);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('API Documentation', 'PENDING', 25);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Performance Tuning', 'PENDING', 40);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Frontend Integration', 'PENDING', 50);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Cache Layer Setup', 'COMPLETED', 20);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Queue System Setup', 'PENDING', 35);
INSERT INTO tasks (title, status_flag, estimated_hours) VALUES ('Load Testing', 'PENDING', 45);
INSERT INTO task_comments (comment_body) VALUES ('Discussing requirements.');
INSERT INTO task_comments (comment_body) VALUES ('Drafting technical specifications.');
INSERT INTO task_comments (comment_body) VALUES ('Waiting for code review.');
INSERT INTO task_comments (comment_body) VALUES ('Review comments addressed.');
INSERT INTO task_comments (comment_body) VALUES ('Deployed to staging.');
INSERT INTO task_comments (comment_body) VALUES ('Performance metrics look good.');
INSERT INTO task_comments (comment_body) VALUES ('Fixing minor bugs.');
INSERT INTO task_comments (comment_body) VALUES ('Final sign-off requested.');
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Lead Developer', TRUE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Senior Engineer', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('QA Specialist', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Security Architect', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('DevOps Engineer', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('System Administrator', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Business Analyst', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('UI Designer', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Support Lead', FALSE);
INSERT INTO project_assignments (role_name, is_lead) VALUES ('Database Admin', FALSE);