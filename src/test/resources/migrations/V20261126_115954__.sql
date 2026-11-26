DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_code INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER,
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    external_ref_id VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hours_allocated INTEGER,
    department_unit VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    severity VARCHAR(20),
    task_type VARCHAR(20),
    notes TEXT,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estimated_effort_hours NUMERIC(10, 2)
);

INSERT INTO users (username, email, internal_code) VALUES ('admin', 'admin@sys.com', 1001);
INSERT INTO users (username, email, internal_code) VALUES ('dev1', 'dev1@sys.com', 1002);

INSERT INTO projects (name, budget, start_date, status) VALUES ('Cloud Migration', 50000.00, '2023-01-01', 'active');
INSERT INTO projects (name, budget, start_date, status) VALUES ('Security Audit', 25000.00, '2023-06-01', 'pending');

INSERT INTO project_tasks (project_id, title, severity, estimated_effort_hours) VALUES (1, 'Initial Database Setup', 'high', 40.5);
INSERT INTO project_tasks (project_id, title, severity, estimated_effort_hours) VALUES (1, 'Cloud Infrastructure Provisioning', 'critical', 120.0);
INSERT INTO project_tasks (project_id, title, severity, estimated_effort_hours) VALUES (2, 'Access Control Review', 'medium', 60.0);

GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO users (username, email, internal_code) VALUES ('manager_a', 'm_a@corp.com', 2001);
INSERT INTO users (username, email, internal_code) VALUES ('manager_b', 'm_b@corp.com', 2002);
INSERT INTO users (username, email, internal_code) VALUES ('tester_a', 't_a@corp.com', 3001);
INSERT INTO users (username, email, internal_code) VALUES ('tester_b', 't_b@corp.com', 3002);

INSERT INTO projects (name, budget, start_date, status) VALUES ('Analytics Dashboard', 15000.00, '2023-09-01', 'planned');
INSERT INTO project_tasks (project_id, title, severity, estimated_effort_hours) VALUES (3, 'Define KPIs', 'low', 10.0);
INSERT INTO project_tasks (project_id, title, severity, estimated_effort_hours) VALUES (3, 'Visualize Data', 'medium', 45.0);

ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE users SET active = FALSE WHERE username = 'admin';
UPDATE project_tasks SET completion_percentage = 100 WHERE project_id = 1 AND title = 'Initial Database Setup';

GRANT USAGE ON SCHEMA public TO service_app;
GRANT USAGE ON SCHEMA public TO report_viewer;