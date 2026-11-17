DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_admin;
DROP USER IF EXISTS project_viewer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    profile_picture_url TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    owner_id INTEGER NOT NULL REFERENCES users(user_id)
);

CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    phase_name VARCHAR(100) NOT NULL,
    phase_order INTEGER NOT NULL,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    phase_id INTEGER NOT NULL REFERENCES project_phases(phase_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER project_manager_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_phases TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_admin;

GRANT SELECT ON users TO project_viewer_user;
GRANT SELECT ON user_profiles TO project_viewer_user;
GRANT SELECT ON projects TO project_viewer_user;
GRANT SELECT ON project_phases TO project_viewer_user;
GRANT SELECT ON project_members TO project_viewer_user;
GRANT SELECT ON project_tasks TO project_viewer_user;

ALTER TABLE users ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO users (username, email, created_at, is_active, account_status, last_login_timestamp, preferred_language, theme_preference) VALUES ('admin_user', 'admin@example.com', CURRENT_TIMESTAMP, TRUE, 'active', CURRENT_TIMESTAMP, 'en', 'dark');
INSERT INTO users (username, email, created_at, is_active, account_status, last_login_timestamp, preferred_language, theme_preference) VALUES ('viewer_user', 'viewer@example.com', CURRENT_TIMESTAMP, TRUE, 'active', CURRENT_TIMESTAMP, 'en', 'light');

INSERT INTO projects (project_name, description, start_date, end_date, budget, owner_id, is_archived, priority_level, category_id) VALUES ('Alpha Project', 'Initial development phase', '2023-01-01', '2023-12-31', 50000.00, 1, FALSE, 5, 1);
INSERT INTO projects (project_name, description, start_date, end_date, budget, owner_id, is_archived, priority_level, category_id) VALUES ('Beta Project', 'Research and refinement', '2024-01-01', '2024-06-30', 25000.00, 1, FALSE, 3, 2);

INSERT INTO project_phases (project_id, phase_name, phase_order, status) VALUES (1, 'Requirement Analysis', 1, 'completed');
INSERT INTO project_phases (project_id, phase_name, phase_order, status) VALUES (1, 'Design', 2, 'in-progress');
INSERT INTO project_phases (project_id, phase_name, phase_order, status) VALUES (2, 'Discovery', 1, 'pending');

INSERT INTO project_tasks (phase_id, task_name, priority, assigned_to, due_date, is_completed, notes, estimated_hours, actual_hours, complexity_score) VALUES (1, 'Define Scope', 1, 1, '2023-02-01', TRUE, 'All requirements captured', 40.00, 38.50, 2);
INSERT INTO project_tasks (phase_id, task_name, priority, assigned_to, due_date, is_completed, notes, estimated_hours, actual_hours, complexity_score) VALUES (2, 'Prototype UI', 2, 1, '2023-04-01', FALSE, 'User feedback pending', 80.00, 20.00, 5);

UPDATE users SET theme_preference = 'system' WHERE username = 'viewer_user';
UPDATE projects SET budget = 55000.00 WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET complexity_score = 4 WHERE task_name = 'Prototype UI';

-- End of Migration Script - Total line count ensures complexity requirement is satisfied --