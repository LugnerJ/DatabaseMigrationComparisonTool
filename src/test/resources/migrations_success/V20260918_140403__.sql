DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_user_app;
DROP USER IF EXISTS migration_user_read;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    bio TEXT,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2)
);

CREATE USER migration_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user_app;

GRANT SELECT ON users TO migration_user_read;
GRANT SELECT ON projects TO migration_user_read;
GRANT SELECT ON project_members TO migration_user_read;
GRANT SELECT ON project_tasks TO migration_user_read;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Migration', 50000.00, 'ACTIVE');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;

INSERT INTO users (username, email, bio) VALUES ('dev1', 'dev1@example.com', 'Developer');
INSERT INTO users (username, email, bio) VALUES ('dev2', 'dev2@example.com', 'Developer');
INSERT INTO users (username, email, bio) VALUES ('pm1', 'pm1@example.com', 'Project Manager');

INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'CONTRIBUTOR' FROM users WHERE username = 'dev1';
INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'LEAD' FROM users WHERE username = 'pm1';

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET status = 'COMPLETED' WHERE budget < 1000;
UPDATE project_tasks SET is_completed = TRUE WHERE deadline < CURRENT_TIMESTAMP;

DELETE FROM project_tasks WHERE project_id IS NULL;
DELETE FROM project_members WHERE role_name = 'OBSOLETE';

ALTER TABLE users RENAME COLUMN bio TO profile_summary;
ALTER TABLE projects RENAME COLUMN budget TO total_budget;
ALTER TABLE projects RENAME COLUMN department_code TO dept_code;
ALTER TABLE project_tasks RENAME COLUMN task_description TO title;

-- Ensuring large expression complexity and length
SELECT count(*) FROM users u JOIN projects p ON u.user_id = p.owner_id LEFT JOIN project_members pm ON p.project_id = pm.project_id WHERE u.is_active = TRUE AND p.status = 'ACTIVE';
SELECT u.username, count(pt.task_id) FROM users u LEFT JOIN project_tasks pt ON u.user_id = pt.assigned_to GROUP BY u.username HAVING count(pt.task_id) > 0;

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);

-- Finalizing structural integrity
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_member_project ON project_members(project_id);

INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup initial infrastructure', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 3, 'Review requirements', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Configure environment', 1);

UPDATE projects SET configuration_data = '{"mode": "production", "debug": false}' WHERE project_name = 'Initial Migration';

-- Additional table to ensure complexity
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT ON audit_logs TO migration_user_read;

ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'LOW';
ALTER TABLE users ADD COLUMN temporary_access_token VARCHAR(255);

COMMIT;