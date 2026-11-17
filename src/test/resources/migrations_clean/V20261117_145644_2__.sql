DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS department_configs;
DROP USER IF EXISTS audit_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE department_configs (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50),
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    bio TEXT,
    date_of_birth DATE,
    preferences_settings TEXT
);

CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES application_users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    author_id INTEGER REFERENCES application_users(user_id),
    comment_body TEXT,
    is_private BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    task_id INTEGER REFERENCES system_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);

CREATE USER audit_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO audit_manager;

INSERT INTO department_configs (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO department_configs (dept_id, dept_name, budget_limit) VALUES (2, 'Marketing', 250000.00);
INSERT INTO department_configs (dept_id, dept_name, budget_limit) VALUES (3, 'HR', 100000.00);
INSERT INTO department_configs (dept_id, dept_name, budget_limit) VALUES (4, 'Sales', 300000.00);
INSERT INTO department_configs (dept_id, dept_name, budget_limit) VALUES (5, 'Operations', 200000.00);

INSERT INTO application_users (username, email, password_hash, role) VALUES ('admin_root', 'admin@sys.local', 'iAmAHighlySecure!Password!1', 'SUPERADMIN');
INSERT INTO application_users (username, email, password_hash, role) VALUES ('jdoe', 'jdoe@corp.local', 'iAmAHighlySecure!Password!1', 'USER');
INSERT INTO application_users (username, email, password_hash, role) VALUES ('asmith', 'asmith@corp.local', 'iAmAHighlySecure!Password!1', 'ANALYST');
INSERT INTO application_users (username, email, password_hash, role) VALUES ('bwayne', 'bwayne@corp.local', 'iAmAHighlySecure!Password!1', 'USER');
INSERT INTO application_users (username, email, password_hash, role) VALUES ('ckent', 'ckent@corp.local', 'iAmAHighlySecure!Password!1', 'USER');

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Root account');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'John', 'Doe', 'Developer');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (3, 'Alice', 'Smith', 'Data Scientist');

INSERT INTO system_tasks (owner_id, title, description, priority, status) VALUES (1, 'Initial Setup', 'Initialize DB', 1, 'COMPLETED');
INSERT INTO system_tasks (owner_id, title, description, priority, status) VALUES (2, 'Code Refactor', 'Clean up backend', 2, 'IN_PROGRESS');
INSERT INTO system_tasks (owner_id, title, description, priority, status) VALUES (3, 'Data Analysis', 'Analyze Q4', 1, 'OPEN');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Standard init sequence');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Still working on modules');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Processing large datasets');

INSERT INTO project_assignments (user_id, task_id, role_in_project) VALUES (2, 2, 'Lead Dev');
INSERT INTO project_assignments (user_id, task_id, role_in_project) VALUES (3, 3, 'Lead Analyst');

ALTER TABLE application_users ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_tasks ADD COLUMN closed_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_user_username ON application_users(username);
CREATE INDEX idx_task_owner ON system_tasks(owner_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_dept_name ON department_configs(dept_name);
CREATE INDEX idx_task_priority ON system_tasks(priority);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_user_role ON application_users(role);
CREATE INDEX idx_task_status ON system_tasks(status);

INSERT INTO application_users (username, email, password_hash) VALUES ('service_bot', 'bot@sys.local', 'iAmAHighlySecure!Password!1');
INSERT INTO application_users (username, email, password_hash) VALUES ('dev_tester', 'test@sys.local', 'iAmAHighlySecure!Password!1');
INSERT INTO application_users (username, email, password_hash) VALUES ('manager_x', 'mx@sys.local', 'iAmAHighlySecure!Password!1');
INSERT INTO application_users (username, email, password_hash) VALUES ('hr_rep', 'hr@sys.local', 'iAmAHighlySecure!Password!1');
INSERT INTO application_users (username, email, password_hash) VALUES ('intern', 'int@sys.local', 'iAmAHighlySecure!Password!1');

UPDATE application_users SET role = 'SYSTEM' WHERE username = 'service_bot';
UPDATE application_users SET role = 'TESTER' WHERE username = 'dev_tester';
UPDATE application_users SET role = 'MANAGER' WHERE username = 'manager_x';
UPDATE application_users SET role = 'HR' WHERE username = 'hr_rep';
UPDATE application_users SET role = 'INTERN' WHERE username = 'intern';

ALTER TABLE application_users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE system_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN deadline DATE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE department_configs ADD COLUMN manager_id INTEGER;

INSERT INTO system_tasks (owner_id, title, description) VALUES (1, 'Cleanup Old Tables', 'Periodic maintenance');
INSERT INTO system_tasks (owner_id, title, description) VALUES (1, 'Update Permissions', 'Grant access');
INSERT INTO system_tasks (owner_id, title, description) VALUES (2, 'Fix UI Bug', 'Navbar overlap');
INSERT INTO system_tasks (owner_id, title, description) VALUES (3, 'Query Optimization', 'Indexes review');
INSERT INTO system_tasks (owner_id, title, description) VALUES (4, 'Security Audit', 'Review logs');

UPDATE system_tasks SET priority = 3 WHERE title = 'Fix UI Bug';
UPDATE system_tasks SET priority = 5 WHERE title = 'Security Audit';
UPDATE task_comments SET importance_score = 10 WHERE author_id = 1;
UPDATE project_assignments SET is_active = FALSE WHERE assigned_at < '2023-01-01';
UPDATE application_users SET is_locked = TRUE WHERE username = 'intern';

-- Final verification placeholder statements
SELECT count(*) FROM application_users;
SELECT count(*) FROM system_tasks;
SELECT count(*) FROM department_configs;