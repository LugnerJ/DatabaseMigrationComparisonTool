DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP,
    login_attempts INT DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    preferences_theme VARCHAR(20) DEFAULT 'light',
    FOREIGN KEY (user_id) REFERENCES app_users (user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (owner_id) REFERENCES app_users (user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role VARCHAR(50) DEFAULT 'contributor',
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects (project_id),
    FOREIGN KEY (user_id) REFERENCES app_users (user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    assigned_user_id INT,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    status VARCHAR(50) DEFAULT 'todo',
    progress_percentage INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects (project_id),
    FOREIGN KEY (assigned_user_id) REFERENCES app_users (user_id)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@internal.system');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

INSERT INTO projects (owner_id, project_name, description, budget, status) 
VALUES (1, 'Initial System Setup', 'Migration and user initialization', 0.00, 'completed');

INSERT INTO project_tasks (project_id, task_title, status) 
VALUES (1, 'Configure Database Roles', 'completed');
INSERT INTO project_tasks (project_id, task_title, status) 
VALUES (1, 'Verify Foreign Keys', 'completed');
INSERT INTO project_tasks (project_id, task_title, status) 
VALUES (1, 'Initialize Administrative Account', 'completed');
INSERT INTO project_tasks (project_id, task_title, status) 
VALUES (1, 'Set up Schema Permissions', 'completed');
INSERT INTO project_tasks (project_id, task_title, status) 
VALUES (1, 'Audit Logging Setup', 'in-progress');
INSERT INTO project_tasks (project_id, task_title, status) 
VALUES (1, 'Optimization Review', 'todo');

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS difficulty_level INT DEFAULT 1;

INSERT INTO app_users (username, email) VALUES ('dev_user', 'dev@internal.system');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Development', 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'admin');

COMMENT ON TABLE app_users IS 'Core system users table';
COMMENT ON TABLE projects IS 'Project management container';
COMMENT ON TABLE project_tasks IS 'Individual tasks within projects';

UPDATE app_users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Initial System Setup';

INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Cleanup temporary tables', 'todo');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Backup data schemas', 'todo');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Finalize access control', 'todo');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Enable transaction logging', 'todo');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Verify constraints', 'todo');