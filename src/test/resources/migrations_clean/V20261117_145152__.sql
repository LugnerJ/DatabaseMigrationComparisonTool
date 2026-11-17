DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level VARCHAR(50) DEFAULT 'read_only'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    tag_key VARCHAR(100),
    tag_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO project_manager;

GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('manager_user', 'manager@company.com', 'manager');
INSERT INTO users (username, email, role) VALUES ('viewer_user', 'viewer@company.com', 'viewer');

INSERT INTO projects (project_name, description, start_date, budget, owner_id) 
VALUES ('Apollo', 'Moon mission', '2024-01-01', 500000.00, 1);
INSERT INTO projects (project_name, description, start_date, budget, owner_id) 
VALUES ('Zeta', 'Deep sea exploration', '2024-02-15', 250000.50, 1);
INSERT INTO projects (project_name, description, start_date, budget, owner_id) 
VALUES ('Sigma', 'AI research', '2024-03-10', 1000000.00, 2);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to, status) 
VALUES (1, 'Develop navigation module', 1, 40, 2, 'in_progress');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to, status) 
VALUES (1, 'Design housing', 2, 20, 2, 'todo');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to, status) 
VALUES (2, 'Sonar calibration', 1, 15, 2, 'done');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to, status) 
VALUES (3, 'Algorithm optimization', 1, 100, 2, 'in_progress');

INSERT INTO project_metadata (project_id, tag_key, tag_value) VALUES (1, 'env', 'prod');
INSERT INTO project_metadata (project_id, tag_key, tag_value) VALUES (1, 'priority', 'high');
INSERT INTO project_metadata (project_id, tag_key, tag_value) VALUES (2, 'env', 'dev');
INSERT INTO project_metadata (project_id, tag_key, tag_value) VALUES (3, 'confidentiality', 'top_secret');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN created_by VARCHAR(100) DEFAULT 'system';

INSERT INTO users (username, email, role) VALUES ('dev_1', 'dev1@company.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_2', 'dev2@company.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_3', 'dev3@company.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('tester_1', 'test1@company.com', 'tester');
INSERT INTO users (username, email, role) VALUES ('tester_2', 'test2@company.com', 'tester');

INSERT INTO project_members (project_id, user_id, permission_level, is_remote) VALUES (1, 4, 'contributor', TRUE);
INSERT INTO project_members (project_id, user_id, permission_level, is_remote) VALUES (1, 5, 'contributor', FALSE);
INSERT INTO project_members (project_id, user_id, permission_level, is_remote) VALUES (2, 6, 'contributor', TRUE);
INSERT INTO project_members (project_id, user_id, permission_level, is_remote) VALUES (3, 7, 'auditor', FALSE);
INSERT INTO project_members (project_id, user_id, permission_level, is_remote) VALUES (3, 8, 'auditor', FALSE);

UPDATE project_tasks SET description_text = 'Perform deep analysis of navigation algorithms' WHERE task_id = 1;
UPDATE project_tasks SET description_text = 'Prepare CAD files for manufacturing' WHERE task_id = 2;
UPDATE project_tasks SET description_text = 'Ensure sensor data integrity' WHERE task_id = 3;
UPDATE project_tasks SET description_text = 'Optimize GPU utilization' WHERE task_id = 4;

UPDATE project_metadata SET created_by = 'manager_user' WHERE tag_key = 'env';
UPDATE project_metadata SET created_by = 'admin_user' WHERE tag_key = 'confidentiality';

INSERT INTO project_metadata (project_id, tag_key, tag_value, created_by) VALUES (2, 'location', 'pacific', 'manager_user');
INSERT INTO project_metadata (project_id, tag_key, tag_value, created_by) VALUES (3, 'security_clearance', 'level_5', 'admin_user');

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN status TYPE VARCHAR(60);

-- Finalizing infrastructure
COMMENT ON TABLE users IS 'Master table for user management';
COMMENT ON TABLE projects IS 'List of all active and archived projects';
COMMENT ON TABLE project_tasks IS 'Task breakdown for project tracking';