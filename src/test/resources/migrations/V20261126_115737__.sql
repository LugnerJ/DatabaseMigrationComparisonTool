DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    hours_allocated INTEGER,
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE project_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO project_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Design', 'DSGN');

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);

INSERT INTO projects (name, description, budget, manager_id) VALUES ('Alpha', 'Core infrastructure', 50000.00, 1);
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Beta', 'Customer portal', 75000.00, 2);

INSERT INTO project_tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Database Migration', 'IN_PROGRESS', 1, 1);
INSERT INTO project_tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Load Balancer', 'TODO', 2, 2);
INSERT INTO project_tasks (project_id, title, status, priority, assigned_to) VALUES (2, 'Auth flow', 'TODO', 1, 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Developer');

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 2, 20);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE projects SET progress = 10 WHERE id = 1;
UPDATE projects SET progress = 5 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE departments SET budget_limit = 1000000.00 WHERE id = 1;
UPDATE departments SET budget_limit = 500000.00 WHERE id = 2;

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES users(id)
);

CREATE TABLE system_config (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_config (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_config (key, value) VALUES ('api_version', 'v1.2.0');
INSERT INTO system_config (key, value) VALUES ('max_connections', '100');

CREATE TABLE feature_toggles (
    feature_name VARCHAR(100) PRIMARY KEY,
    is_enabled BOOLEAN DEFAULT FALSE,
    updated_by INTEGER REFERENCES users(id)
);

INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('new_dashboard', TRUE);
INSERT INTO feature_toggles (feature_name, is_enabled) VALUES ('beta_testing', FALSE);

CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO notifications (user_id, message) VALUES (1, 'Welcome to the platform');
INSERT INTO notifications (user_id, message) VALUES (2, 'You have been assigned a task');

ALTER TABLE notifications ADD COLUMN priority_level VARCHAR(10);
UPDATE notifications SET priority_level = 'NORMAL' WHERE id > 0;

CREATE TABLE feedback (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    rating INTEGER,
    comment TEXT,
    submitted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO feedback (user_id, rating, comment) VALUES (1, 5, 'Great system');
INSERT INTO feedback (user_id, rating, comment) VALUES (2, 4, 'Very helpful');

CREATE TABLE session_data (
    session_id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    last_activity TIMESTAMP WITH TIME ZONE
);

CREATE TABLE access_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    token_string VARCHAR(512),
    expires_at TIMESTAMP WITH TIME ZONE
);

INSERT INTO access_tokens (user_id, token_string, expires_at) VALUES (1, 'token123', '2025-12-31 23:59:59');
INSERT INTO access_tokens (user_id, token_string, expires_at) VALUES (2, 'token456', '2025-12-31 23:59:59');