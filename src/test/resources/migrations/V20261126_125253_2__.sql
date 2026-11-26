DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    deadline DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_user_app;

GRANT SELECT ON TABLE users TO data_analyst_user;
GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE project_members TO data_analyst_user;
GRANT SELECT ON TABLE project_tasks TO data_analyst_user;

INSERT INTO users (username, email, first_name, last_name) VALUES 
('admin_user', 'admin@company.com', 'System', 'Admin'),
('manager_one', 'manager@company.com', 'John', 'Doe'),
('dev_one', 'dev@company.com', 'Jane', 'Smith');

INSERT INTO projects (owner_id, title, description, budget, status) VALUES 
(1, 'Cloud Migration', 'Migrating servers to AWS', 50000.00, 'active'),
(2, 'Database Optimization', 'Tuning Postgres indices', 15000.50, 'planning');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES 
(1, 3, 'Assess infrastructure', 1, 20),
(1, 3, 'Create terraform scripts', 2, 40),
(2, 3, 'Run analyze on tables', 1, 10);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;

INSERT INTO users (username, email, first_name, last_name) VALUES ('analyst_01', 'analyst@data.com', 'Alice', 'Data');

UPDATE projects SET budget = budget * 1.10 WHERE status = 'active';

UPDATE project_tasks SET completed = TRUE WHERE priority < 2;

DELETE FROM project_members WHERE role = 'deprecated';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (action_type, target_table) VALUES ('INITIALIZE', 'ALL_TABLES');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Contributor');

ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100) DEFAULT 'system';

INSERT INTO users (username, email, first_name, last_name) VALUES 
('tester_01', 'test@test.com', 'Bob', 'Tester'),
('tester_02', 'test2@test.com', 'Charlie', 'Tester');

UPDATE projects SET status = 'completed' WHERE deadline < CURRENT_DATE;

GRANT USAGE ON SCHEMA public TO service_user_app;
GRANT USAGE ON SCHEMA public TO data_analyst_user;

ALTER TABLE users RENAME TO system_users;
ALTER TABLE system_users RENAME COLUMN username TO login_name;

INSERT INTO audit_logs (action_type, target_table) VALUES ('MIGRATION_COMPLETE', 'SCHEMA_V1');