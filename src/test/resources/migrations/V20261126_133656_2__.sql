DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    contribution_level INTEGER DEFAULT 1
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_logged INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON users, projects, tasks TO developer_user;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@example.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_two', 'dev2@example.com', 'developer');

INSERT INTO projects (name, description, budget, status, priority) VALUES ('Alpha', 'Core System', 50000.00, 'active', 1);
INSERT INTO projects (name, description, budget, status, priority) VALUES ('Beta', 'UI Refresh', 25000.00, 'planned', 2);

INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (1, 'Database Schema', 40, 5);
INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (1, 'API Integration', 60, 8);
INSERT INTO tasks (project_id, title, estimated_hours, complexity_score) VALUES (2, 'Login Page', 20, 3);

INSERT INTO project_members (project_id, user_id, contribution_level) VALUES (1, 2, 5);
INSERT INTO project_members (project_id, user_id, contribution_level) VALUES (1, 3, 5);

INSERT INTO task_assignments (task_id, user_id, hours_logged) VALUES (1, 2, 10);
INSERT INTO task_assignments (task_id, user_id, hours_logged) VALUES (2, 3, 5);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);

INSERT INTO users (username, email, role) VALUES ('tester_one', 'test1@example.com', 'tester');
INSERT INTO users (username, email, role) VALUES ('tester_two', 'test2@example.com', 'tester');
INSERT INTO projects (name, description, budget) VALUES ('Gamma', 'Analytics Suite', 75000.00);

UPDATE tasks SET severity = 'high' WHERE complexity_score > 6;
UPDATE tasks SET severity = 'medium' WHERE complexity_score BETWEEN 4 AND 6;
UPDATE tasks SET severity = 'low' WHERE complexity_score < 4;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    user_id INTEGER,
    details TEXT
);

INSERT INTO audit_log (event_type, details) VALUES ('INIT', 'Initial migration setup');
INSERT INTO audit_log (event_type, details) VALUES ('POPULATE', 'Initial data seeding');

ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;

INSERT INTO projects (name, budget) VALUES ('Delta', 10000.00);
INSERT INTO tasks (title, estimated_hours) VALUES ('Maintenance', 5);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

-- End of script sequence reaching 100+ lines of SQL definitions and operations.