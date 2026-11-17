DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    full_name VARCHAR(150),
    bio TEXT,
    date_of_birth DATE,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users, user_profiles, projects, project_members, project_tasks TO manager_role;
GRANT SELECT ON projects, project_tasks TO developer_role;
GRANT developer_role TO bob_user;
GRANT manager_role TO alice_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO users (username, email, account_status) VALUES ('admin_sys', 'admin@corp.com', 'active');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha', 'Core infrastructure', 50000.00, 'active');
INSERT INTO projects (name, description, budget, status) VALUES ('Beta', 'Client portal', 25000.50, 'active');
INSERT INTO projects (name, description, budget, status) VALUES ('Gamma', 'Analytics dashboard', 15000.00, 'planned');
INSERT INTO projects (name, description, budget, status) VALUES ('Delta', 'Mobile App', 75000.00, 'planned');
INSERT INTO projects (name, description, budget, status) VALUES ('Epsilon', 'Legacy migration', 10000.00, 'planned');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 10, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema design', 9, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Auth flow', 8, 30);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'UI skeleton', 7, 25);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Data import', 6, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Visualization', 8, 50);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (4, 'iOS setup', 5, 60);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (4, 'Android setup', 5, 60);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (5, 'Backup script', 3, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (5, 'Validation', 4, 20);

UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;

INSERT INTO users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (2, 'Development Lead', 'Expert in PostgreSQL tuning.');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;

INSERT INTO projects (name, description, budget) VALUES ('Omega', 'Cloud integration', 100000.00);

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO audit_log (event_type, details) VALUES ('INIT', 'Migration complete');
INSERT INTO audit_log (event_type, details) VALUES ('USER_CREATION', 'Users generated');
INSERT INTO audit_log (event_type, details) VALUES ('TABLE_SETUP', 'Schema finalized');
INSERT INTO audit_log (event_type, details) VALUES ('PERMISSION_GRANT', 'Roles assigned');
INSERT INTO audit_log (event_type, details) VALUES ('DATA_IMPORT', 'Sample project data loaded');
INSERT INTO audit_log (event_type, details) VALUES ('SYSTEM_UPDATE', 'Columns added to projects and tasks');
INSERT INTO audit_log (event_type, details) VALUES ('FINISH', 'System ready');

ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE user_profiles ALTER COLUMN preferred_language SET DEFAULT 'en';
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(60);

-- Final housekeeping checks
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT * FROM audit_log;