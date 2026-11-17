DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_system(user_id),
    name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_score INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    department_code CHAR(5)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    notes TEXT
);

INSERT INTO users_system (username, email, access_level) VALUES ('admin_root', 'admin@corp.com', 10);
INSERT INTO users_system (username, email, access_level) VALUES ('dev_user', 'dev@corp.com', 1);

INSERT INTO projects (owner_id, name, description, budget, department_code) VALUES (1, 'Alpha', 'Primary Infrastructure', 50000.00, 'INFRA');
INSERT INTO projects (owner_id, name, description, budget, department_code) VALUES (2, 'Beta', 'Client Interface', 25000.00, 'UIUX');

INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Setup Server', 'completed', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Configure DB', 'in-progress', 20);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN permission_bitmask INTEGER DEFAULT 0;

INSERT INTO users_system (username, email) VALUES ('temp_user_1', 't1@test.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_2', 't2@test.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_3', 't3@test.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_4', 't4@test.com');
INSERT INTO users_system (username, email) VALUES ('temp_user_5', 't5@test.com');

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task B');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task C');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task D');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task E');

UPDATE project_tasks SET status = 'pending' WHERE project_id = 1;
UPDATE projects SET is_public = TRUE WHERE department_code = 'INFRA';

ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN location_id INTEGER;
ALTER TABLE users_system ADD COLUMN region_id INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_name ON projects(name);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_user_email ON users_system(email);

COMMENT ON TABLE projects IS 'Stores all active project records';
COMMENT ON TABLE users_system IS 'Core user authentication and profile data';

REVOKE ALL PRIVILEGES ON TABLE users_system FROM app_user;
GRANT SELECT (username, email) ON TABLE users_system TO app_user;

ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead');

UPDATE users_system SET is_active = FALSE WHERE username LIKE 'temp_%';

ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_id VARCHAR(50);

ANALYZE users_system;
ANALYZE projects;
ANALYZE project_tasks;