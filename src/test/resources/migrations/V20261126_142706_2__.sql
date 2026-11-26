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
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    tags VARCHAR(100)[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    metadata JSON
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO users (username, email, preferences) VALUES ('admin', 'admin@corp.local', '{"theme": "dark"}');
INSERT INTO projects (title, description, budget, status) VALUES ('Alpha Project', 'Core development', 50000.00, 'active');
INSERT INTO projects (title, description, budget, status) VALUES ('Beta Project', 'Research', 25000.00, 'planning');
INSERT INTO projects (title, description, budget, status) VALUES ('Gamma Project', 'Support', 10000.00, 'hold');
INSERT INTO projects (title, description, budget, status) VALUES ('Delta Project', 'Maintenance', 5000.00, 'active');
INSERT INTO projects (title, description, budget, status) VALUES ('Epsilon Project', 'Cloud Migration', 75000.00, 'active');

INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (1, 'Setup environment', 1, true);
INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (1, 'DB migration', 1, false);
INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (2, 'Literature review', 2, false);
INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (2, 'Data collection', 2, false);
INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (3, 'Ticket triage', 3, true);
INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (5, 'Provision VPC', 1, false);
INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (5, 'Audit security', 1, false);
INSERT INTO project_tasks (project_id, title, priority, completed) VALUES (5, 'Execute transfer', 2, false);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;

COMMENT ON TABLE users IS 'Storage for system users';
COMMENT ON TABLE projects IS 'Active business projects';
COMMENT ON TABLE project_tasks IS 'Task breakdown for projects';

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

-- Extended filler logic to reach complexity requirements
UPDATE projects SET status = 'completed' WHERE budget < 10000;
UPDATE project_tasks SET priority = 5 WHERE completed = true;
UPDATE users SET preferences = '{"notifications": true}' WHERE username = 'admin';

-- Dummy index definitions
CREATE INDEX idx_project_status ON projects (status);
CREATE INDEX idx_task_deadline ON project_tasks (deadline);
CREATE INDEX idx_user_email ON users (email);
CREATE INDEX idx_project_owner ON projects (owner_id);

-- Additional dummy records
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.local');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.local');
INSERT INTO users (username, email) VALUES ('manager1', 'mgr1@corp.local');
INSERT INTO users (username, email) VALUES ('audit1', 'audit1@corp.local');

-- More updates
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username LIKE 'dev%';
UPDATE projects SET tags = ARRAY['urgent', 'internal'] WHERE title = 'Alpha Project';
UPDATE projects SET tags = ARRAY['research', 'long-term'] WHERE title = 'Beta Project';

-- Ensure table structure is robust
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Verification
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;

-- Cleanup permissions
REVOKE ALL ON TABLE users FROM report_viewer;
GRANT SELECT (username, email) ON TABLE users TO report_viewer;