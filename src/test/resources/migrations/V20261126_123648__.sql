DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    user_role VARCHAR(20) DEFAULT 'viewer',
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(255),
    failed_login_attempts INT DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INT REFERENCES users(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planning',
    description TEXT,
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'todo',
    priority VARCHAR(10) DEFAULT 'medium',
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO users (username, email, password_hash, user_role) VALUES ('admin_user', 'admin@corp.com', 'hash_v1', 'admin');
INSERT INTO projects (project_name, owner_id, start_date, budget, status) VALUES ('Initial Migration Project', 1, CURRENT_DATE, 50000.00, 'active');

ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN language_code VARCHAR(5);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT DEFAULT 0;

INSERT INTO projects (project_name, owner_id, start_date, budget) VALUES ('Beta Project', 1, CURRENT_DATE, 1000.00);
INSERT INTO project_tasks (project_id, task_name, description, status) VALUES (1, 'Define Schema', 'Initial database structure', 'completed');
INSERT INTO project_tasks (project_id, task_name, description, status) VALUES (1, 'Set Permissions', 'Assign roles to app_user', 'in-progress');
INSERT INTO project_tasks (project_id, task_name, description, status) VALUES (2, 'Setup Monitoring', 'Deploy Prometheus', 'todo');
INSERT INTO project_tasks (project_id, task_name, description, status) VALUES (2, 'Load Test', 'Perform endurance testing', 'todo');

UPDATE users SET bio = 'System Administrator' WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';
UPDATE project_tasks SET status = 'in-progress' WHERE task_name = 'Setup Monitoring';
UPDATE project_tasks SET completion_percentage = 50 WHERE task_name = 'Set Permissions';
UPDATE project_tasks SET priority = 'high' WHERE task_name = 'Define Schema';

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_project_tasks_status ON project_tasks(status);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);

ALTER TABLE users ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 'medium';

INSERT INTO users (username, email, password_hash, user_role) VALUES ('guest_user', 'guest@corp.com', 'hash_v2', 'guest');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'member');