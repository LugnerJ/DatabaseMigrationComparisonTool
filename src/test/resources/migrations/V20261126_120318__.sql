DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department_code VARCHAR(10),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES users(id),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE project_teams (
    id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    project_id INTEGER REFERENCES projects(id),
    manager_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    max_weekly_hours INTEGER,
    access_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    status VARCHAR(20),
    estimated_duration INTERVAL,
    actual_duration INTERVAL,
    task_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags TEXT[]
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_teams TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT SELECT ON users TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_teams TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

INSERT INTO users (username, email, department_code, preferred_language, timezone) VALUES ('admin_user', 'admin@example.com', 'IT', 'en-US', 'UTC');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('System Migration', 50000.00, 'in_progress', 1);

INSERT INTO project_teams (team_name, project_id, manager_id) VALUES ('Engineering', 1, 1);
INSERT INTO project_members (team_id, user_id, role_name, access_level) VALUES (1, 1, 'Admin', 'full');
INSERT INTO project_tasks (project_id, task_name, status, complexity_score) VALUES (1, 'Schema Design', 'completed', 10);
INSERT INTO project_tasks (project_id, task_name, status, complexity_score) VALUES (1, 'Data Import', 'pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, complexity_score) VALUES (1, 'User Auth', 'pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, complexity_score) VALUES (1, 'Security Audit', 'pending', 7);

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 1;

UPDATE projects SET status = 'active' WHERE status = 'in_progress';
UPDATE users SET login_count = login_count + 1 WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, task_name, status, complexity_score) SELECT 1, 'Maintenance Task ' || generate_series(1, 20), 'pending', 1;

DELETE FROM project_tasks WHERE complexity_score = 0;

INSERT INTO project_members (team_id, user_id, role_name, access_level) VALUES (1, 1, 'Observer', 'read');

UPDATE project_tasks SET task_notes = 'High priority task requiring immediate review' WHERE complexity_score > 8;

INSERT INTO project_tasks (project_id, task_name, status, complexity_score) VALUES (1, 'Final Cleanup', 'pending', 2);

ALTER TABLE project_teams ADD COLUMN description TEXT;

UPDATE project_teams SET description = 'Main Engineering Team for infrastructure projects';

INSERT INTO users (username, email, department_code, preferred_language, timezone) VALUES ('dev_user', 'dev@example.com', 'DEV', 'en-GB', 'GMT');

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO auditor_user;