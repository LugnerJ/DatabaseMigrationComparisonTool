DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITHOUT TIME ZONE
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha', 'Primary Project', 10000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority) VALUES (1, 1, 'Initial Setup', 'completed', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority) VALUES (1, 1, 'Documentation', 'in-progress', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority) VALUES (1, 1, 'Review', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority) VALUES (1, 1, 'Deployment', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority) VALUES (1, 1, 'Security Audit', 'pending', 5);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_id_seq TO service_app;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN name SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(100);
INSERT INTO users (username, email) VALUES ('tester_1', 't1@example.com');
INSERT INTO users (username, email) VALUES ('tester_2', 't2@example.com');
INSERT INTO users (username, email) VALUES ('tester_3', 't3@example.com');
INSERT INTO users (username, email) VALUES ('tester_4', 't4@example.com');
INSERT INTO users (username, email) VALUES ('tester_5', 't5@example.com');
INSERT INTO users (username, email) VALUES ('tester_6', 't6@example.com');
INSERT INTO users (username, email) VALUES ('tester_7', 't7@example.com');
INSERT INTO users (username, email) VALUES ('tester_8', 't8@example.com');
INSERT INTO users (username, email) VALUES ('tester_9', 't9@example.com');
INSERT INTO users (username, email) VALUES ('tester_10', 't10@example.com');
INSERT INTO project_tasks (project_id, assigned_to, title, status, priority) SELECT 1, id, 'Bulk Task ' || id, 'pending', 1 FROM users WHERE id > 1;
UPDATE project_tasks SET status = 'completed' WHERE id % 2 = 0;
UPDATE projects SET progress_percentage = 50 WHERE id = 1;
ALTER TABLE users RENAME COLUMN is_active TO enabled;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE project_tasks RENAME COLUMN priority TO importance;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
INSERT INTO users (username, email) VALUES ('temp_user_a', 'a@ex.com');
INSERT INTO users (username, email) VALUES ('temp_user_b', 'b@ex.com');
INSERT INTO users (username, email) VALUES ('temp_user_c', 'c@ex.com');
INSERT INTO users (username, email) VALUES ('temp_user_d', 'd@ex.com');
INSERT INTO users (username, email) VALUES ('temp_user_e', 'e@ex.com');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup A');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup B');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup C');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup D');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Cleanup E');
UPDATE projects SET category = 'IT' WHERE id = 1;
UPDATE project_tasks SET tags = 'urgent' WHERE importance = 5;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('audit_bot', 'bot@system.com');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Auto-Scan');
UPDATE project_tasks SET archived = TRUE WHERE id > 10;
ALTER TABLE users ALTER COLUMN enabled SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE project_tasks ALTER COLUMN archived SET DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('migration_user', 'mig@db.com');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Post-Migration Cleanup');
UPDATE projects SET priority_level = 1 WHERE id = 1;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN metadata_info TEXT;
UPDATE users SET preferred_language = 'en' WHERE id > 0;
UPDATE projects SET internal_code = 'PRJ-001' WHERE id = 1;
UPDATE project_tasks SET metadata_info = 'none' WHERE id > 0;
INSERT INTO users (username, email) VALUES ('final_user', 'final@sys.com');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Finalization Task');
UPDATE project_tasks SET archived = TRUE WHERE title LIKE 'Cleanup%';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_count INTEGER DEFAULT 0;
UPDATE projects SET target_market = 'Global' WHERE id = 1;
UPDATE project_tasks SET review_count = 1 WHERE id < 5;
INSERT INTO users (username, email) VALUES ('maintenance', 'maint@db.com');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Maintenance check');
UPDATE project_tasks SET metadata_info = 'reviewed' WHERE review_count > 0;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE users SET department = 'Engineering' WHERE id = 1;
UPDATE projects SET funding_source = 'Internal' WHERE id = 1;
UPDATE project_tasks SET complexity_score = 10 WHERE importance = 5;
INSERT INTO users (username, email) VALUES ('super_admin', 'super@db.com');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Security patch');
UPDATE projects SET priority_level = 2 WHERE id = 1;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN compliance_checked BOOLEAN DEFAULT FALSE;
UPDATE users SET timezone = 'UTC' WHERE id = 1;
UPDATE projects SET compliance_level = 'High' WHERE id = 1;
UPDATE project_tasks SET compliance_checked = TRUE WHERE importance > 3;
INSERT INTO users (username, email) VALUES ('last_test', 'last@test.com');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Last test task');
UPDATE project_tasks SET archived = FALSE WHERE importance = 1;
ALTER TABLE users ALTER COLUMN nickname SET DEFAULT 'Guest';
ALTER TABLE projects ALTER COLUMN compliance_level SET DEFAULT 'Low';
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;