DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(id),
    client_name VARCHAR(255),
    priority_level INTEGER,
    tags TEXT[]
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    estimated_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO service_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Data Science', 'DS');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_data', 'bob@company.com', 2);

INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 50000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('AI Model Training', 75000.00, 'active');

INSERT INTO project_metadata (project_id, client_name, priority_level, tags) VALUES (1, 'GlobalCorp', 1, ARRAY['cloud', 'aws']);
INSERT INTO project_metadata (project_id, client_name, priority_level, tags) VALUES (2, 'StartupX', 2, ARRAY['ai', 'python']);

INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Configure VPC', 'Set up networking for the new cluster', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (2, 'Data Cleaning', 'Normalize raw input datasets', 2, 80);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Senior Data Scientist');

INSERT INTO project_assignments (task_id, user_id, notes) VALUES (1, 1, 'Initial setup');
INSERT INTO project_assignments (task_id, user_id, notes) VALUES (2, 2, 'Normalization phase');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_metadata ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Handles all external communications');
INSERT INTO users (username, email, department_id, is_locked) VALUES ('charlie_mkt', 'charlie@company.com', 3, FALSE);
INSERT INTO projects (name, budget, status, version_number) VALUES ('Brand Refresh', 25000.00, 'pending', 1);

UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE project_tasks SET priority = 'high' WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE project_metadata SET internal_notes = 'High visibility project' WHERE project_id = 1;
UPDATE project_assignments SET completion_status = 'finished' WHERE id = 1;
UPDATE departments SET description = 'Main Engineering department' WHERE id = 1;
UPDATE users SET phone_number = '555-0101' WHERE id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE id = 1;
UPDATE project_members SET hours_allocated = 40.00 WHERE id = 1;
UPDATE projects SET version_number = 2 WHERE id = 1;

INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours, priority, complexity_score) 
VALUES (3, 'Campaign Setup', 'Create social media templates', 3, 20, 'medium', 3);

INSERT INTO project_assignments (task_id, user_id, notes, completion_status) VALUES (3, 3, 'Drafting phase', 'in-progress');

UPDATE project_tasks SET priority = 'urgent' WHERE priority = 'high';
UPDATE project_metadata SET tags = array_append(tags, 'marketing') WHERE project_id = 3;

GRANT SELECT ON TABLE departments TO analyst_role;
GRANT SELECT ON TABLE users TO analyst_role;
GRANT SELECT ON TABLE projects TO analyst_role;
GRANT SELECT ON TABLE project_metadata TO analyst_role;
GRANT SELECT ON TABLE project_tasks TO analyst_role;
GRANT SELECT ON TABLE project_members TO analyst_role;
GRANT SELECT ON TABLE project_assignments TO analyst_role;

REVOKE INSERT ON TABLE departments FROM analyst_role;
REVOKE INSERT ON TABLE users FROM analyst_role;
REVOKE INSERT ON TABLE projects FROM analyst_role;

INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours, priority, complexity_score) VALUES (3, 'Review Copy', 'Review internal press release', 3, 5, 'medium', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours, priority, complexity_score) VALUES (2, 'Model Validation', 'Run cross-validation on test set', 2, 30, 'high', 8);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 3;
UPDATE project_members SET hours_allocated = 10.5 WHERE id = 3;
UPDATE projects SET budget = 26000.00 WHERE id = 3;

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_message TEXT,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO project_logs (project_id, log_message) VALUES (1, 'Project marked as completed');
INSERT INTO project_logs (project_id, log_message) VALUES (3, 'Initial task created');

ALTER TABLE project_logs ADD COLUMN severity VARCHAR(10) DEFAULT 'info';
UPDATE project_logs SET severity = 'notice' WHERE id = 1;
GRANT SELECT ON TABLE project_logs TO analyst_role;
GRANT SELECT, INSERT ON TABLE project_logs TO developer_role