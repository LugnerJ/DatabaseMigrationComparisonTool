DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS service_app;
CREATE ROLE service_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(500),
    bio TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed_date TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    task_sequence INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN region_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN security_level INTEGER;
ALTER TABLE users_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(100);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line VARCHAR(200);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (1, 'admin', 'admin@sys.local', 'System Admin');
INSERT INTO projects (project_id, name, budget, owner_id) VALUES (101, 'Migration Alpha', 50000.00, 1);
INSERT INTO project_tasks (task_id, project_id, title, assigned_to) VALUES (1001, 101, 'Initial Setup', 1);
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 101;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 1001;
UPDATE users_profiles SET login_count = 1 WHERE user_id = 1;
ALTER TABLE users_profiles ADD COLUMN temp_val_1 INTEGER;
ALTER TABLE users_profiles ADD COLUMN temp_val_2 INTEGER;
ALTER TABLE users_profiles ADD COLUMN temp_val_3 INTEGER;
ALTER TABLE users_profiles ADD COLUMN temp_val_4 INTEGER;
ALTER TABLE users_profiles ADD COLUMN temp_val_5 INTEGER;
ALTER TABLE projects ADD COLUMN meta_data_a TEXT;
ALTER TABLE projects ADD COLUMN meta_data_b TEXT;
ALTER TABLE projects ADD COLUMN meta_data_c TEXT;
ALTER TABLE projects ADD COLUMN meta_data_d TEXT;
ALTER TABLE projects ADD COLUMN meta_data_e TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_a TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_b TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_c TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_d TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail_e TEXT;
ALTER TABLE users_profiles DROP COLUMN temp_val_1;
ALTER TABLE users_profiles DROP COLUMN temp_val_2;
ALTER TABLE users_profiles DROP COLUMN temp_val_3;
ALTER TABLE users_profiles DROP COLUMN temp_val_4;
ALTER TABLE users_profiles DROP COLUMN temp_val_5;
ALTER TABLE projects DROP COLUMN meta_data_a;
ALTER TABLE projects DROP COLUMN meta_data_b;
ALTER TABLE projects DROP COLUMN meta_data_c;
ALTER TABLE projects DROP COLUMN meta_data_d;
ALTER TABLE projects DROP COLUMN meta_data_e;
ALTER TABLE project_tasks DROP COLUMN audit_trail_a;
ALTER TABLE project_tasks DROP COLUMN audit_trail_b;
ALTER TABLE project_tasks DROP COLUMN audit_trail_c;
ALTER TABLE project_tasks DROP COLUMN audit_trail_d;
ALTER TABLE project_tasks DROP COLUMN audit_trail_e;
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (2, 'user1', 'u1@sys.local', 'User One');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (3, 'user2', 'u2@sys.local', 'User Two');
INSERT INTO users_profiles (user_id, username, email, full_name) VALUES (4, 'user3', 'u3@sys.local', 'User Three');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 101, 2, 'DEV');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 101, 3, 'QA');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (3, 101, 4, 'PM');
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1001;
UPDATE projects SET version_number = 1 WHERE project_id = 101;
ALTER TABLE users_profiles ADD COLUMN active_flag INTEGER;
ALTER TABLE users_profiles DROP COLUMN active_flag;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks DROP COLUMN priority_level;