DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    department VARCHAR(50),
    account_status VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INT,
    manager_id INT REFERENCES users(user_id),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    priority_level INT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES tasks(task_id),
    assigned_date DATE,
    notes TEXT,
    is_approved BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO users (username, email, first_name, last_name, department, account_status) VALUES ('admin_user', 'admin@org.com', 'System', 'Admin', 'IT', 'active');
INSERT INTO projects (project_name, description, budget, priority, project_code) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 50000.00, 1, 'PROJ-001');
INSERT INTO projects (project_name, description, budget, priority, project_code) VALUES ('DB Optimization', 'Improve query performance', 25000.00, 2, 'PROJ-002');
INSERT INTO tasks (project_id, title, status, priority_level, estimated_hours) VALUES (1, 'Setup VPC', 'Open', 1, 10);
INSERT INTO tasks (project_id, title, status, priority_level, estimated_hours) VALUES (1, 'Migrate DB', 'Open', 1, 20);
INSERT INTO tasks (project_id, title, status, priority_level, estimated_hours) VALUES (2, 'Index Analysis', 'Open', 2, 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting network configuration');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Need migration tools');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (2, 1, 'Lead');
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;
INSERT INTO users (username, email, first_name, last_name) SELECT 'u' || i, 'user' || i || '@test.com', 'First' || i, 'Last' || i FROM generate_series(1, 10) AS i;
UPDATE tasks SET status = 'In Progress' WHERE priority_level = 1;
UPDATE projects SET budget = budget * 1.1 WHERE priority = 1;
DELETE FROM task_comments WHERE created_at < '2023-01-01';
CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, event_type VARCHAR(50), event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (event_type) VALUES ('INITIALIZATION_COMPLETE');
CREATE TABLE system_settings (setting_key VARCHAR(100) PRIMARY KEY, setting_value VARCHAR(255));
INSERT INTO system_settings VALUES ('MAX_PROJECTS', '50');
INSERT INTO system_settings VALUES ('MAINTENANCE_MODE', 'FALSE');
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
UPDATE tasks SET complexity_score = 5 WHERE estimated_hours > 10;
UPDATE tasks SET complexity_score = 2 WHERE estimated_hours <= 10;
CREATE TABLE user_profiles (profile_id SERIAL PRIMARY KEY, user_id INT UNIQUE REFERENCES users(user_id), bio TEXT, avatar_url VARCHAR(500));
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'System Administrator');
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
INSERT INTO audit_log (event_type) VALUES ('SCHEMA_FINALIZED');