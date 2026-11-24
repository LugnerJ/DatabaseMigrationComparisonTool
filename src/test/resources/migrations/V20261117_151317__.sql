DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS auditor;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;
GRANT SELECT ON users TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON project_tasks TO auditor;

INSERT INTO users (username, email, access_level) VALUES ('admin', 'admin@corp.com', 99);
INSERT INTO users (username, email, access_level) VALUES ('dev_lead', 'lead@corp.com', 50);

INSERT INTO projects (owner_id, name, description, budget, start_date, status) 
VALUES (1, 'Alpha Project', 'Database Migration Suite', 50000.00, '2023-01-01', 'active');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours)
VALUES (1, 2, 'Design Schema', 1, 40);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours)
VALUES (1, 2, 'Configure Roles', 2, 20);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN audit_notes TEXT;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE users SET department = 'Engineering' WHERE username = 'dev_lead';
UPDATE projects SET category = 'Infrastructure' WHERE name = 'Alpha Project';

INSERT INTO users (username, email, access_level) VALUES ('tester_1', 't1@corp.com', 10);
INSERT INTO users (username, email, access_level) VALUES ('tester_2', 't2@corp.com', 10);
INSERT INTO users (username, email, access_level) VALUES ('manager_1', 'm1@corp.com', 30);
INSERT INTO users (username, email, access_level) VALUES ('guest_user', 'guest@corp.com', 1);

INSERT INTO projects (owner_id, name, budget, status) VALUES (2, 'Beta Project', 15000.00, 'planned');
INSERT INTO projects (owner_id, name, budget, status) VALUES (2, 'Gamma Project', 25000.00, 'active');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Requirement Gathering', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'API Integration', 3);

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;