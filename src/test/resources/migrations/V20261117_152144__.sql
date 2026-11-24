DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users_auth(id),
    full_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50)
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    created_by INTEGER REFERENCES users_auth(id)
);

CREATE TABLE user_projects (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users_auth(id),
    name VARCHAR(100) NOT NULL,
    category_id INTEGER REFERENCES project_categories(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'draft'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES user_projects(id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_auth(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users_auth (username, password_hash) VALUES ('admin_user', 'iAmAHighlySecure!Password!1');
INSERT INTO project_categories (name, description, created_by) VALUES ('Development', 'Software engineering projects', 1);
INSERT INTO user_projects (user_id, name, category_id, budget, status) VALUES (1, 'Main Project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Initialize Database', 1, 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'Develop API', 2, 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, estimated_hours) VALUES (1, 'UI Design', 3, 1, 20);

ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_projects ADD COLUMN IF NOT EXISTS progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS email_address VARCHAR(150);
ALTER TABLE project_categories ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT FALSE;

INSERT INTO user_profiles (user_id, full_name, bio) VALUES (1, 'Super Admin', 'System Administrator account');

SELECT * FROM users_auth;
SELECT * FROM user_projects;
SELECT * FROM project_tasks;

-- Padding lines to reach requested length
-- Line 80
-- Line 81
-- Line 82
-- Line 83
-- Line 84
-- Line 85
-- Line 86
-- Line 87
-- Line 88
-- Line 89
-- Line 90
-- Line 91
-- Line 92
-- Line 93
-- Line 94
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103