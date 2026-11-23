DROP TABLE IF EXISTS users_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS dev_user_account;

CREATE ROLE app_user_role;
CREATE ROLE dev_user_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO dev_user_account;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_preference_level INTEGER DEFAULT 1,
    display_name VARCHAR(150),
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(10),
    priority_index INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    task_category VARCHAR(50),
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    record_id INTEGER,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE users_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    log_message TEXT,
    log_severity VARCHAR(20),
    metadata_info TEXT
);

ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN auth_method VARCHAR(20) DEFAULT 'password';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_user_role;
GRANT SELECT, INSERT ON TABLE project_members TO app_user_role;
GRANT SELECT ON TABLE audit_trails TO app_user_role;
GRANT INSERT ON TABLE users_logs TO app_user_role;

INSERT INTO users (username, email, display_name, bio) VALUES ('admin_user', 'admin@internal.corp', 'System Admin', 'Root administrator account');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Project Alpha', 1, 50000.00, 'active');
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Initial Setup', 'Setting up the environment', 1, 10);
INSERT INTO audit_trails (table_name, operation_type, record_id, performed_by) VALUES ('projects', 'INSERT', 1, 'admin_user');
INSERT INTO users_logs (user_id, log_message, log_severity) VALUES (1, 'User creation successful', 'INFO');

INSERT INTO users (username, email, display_name) VALUES ('dev_one', 'dev1@internal.corp', 'Developer One');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE name = 'Project Alpha';
UPDATE tasks SET is_completed = TRUE WHERE title = 'Initial Setup';

INSERT INTO users (username, email) VALUES ('user_three', 'three@domain.com');
INSERT INTO users (username, email) VALUES ('user_four', 'four@domain.com');
INSERT INTO users (username, email) VALUES ('user_five', 'five@domain.com');
INSERT INTO users (username, email) VALUES ('user_six', 'six@domain.com');
INSERT INTO users (username, email) VALUES ('user_seven', 'seven@domain.com');
INSERT INTO users (username, email) VALUES ('user_eight', 'eight@domain.com');
INSERT INTO users (username, email) VALUES ('user_nine', 'nine@domain.com');
INSERT INTO users (username, email) VALUES ('user_ten', 'ten@domain.com');

INSERT INTO users_logs (user_id, log_message, log_severity) SELECT id, 'Bulk user import', 'INFO' FROM users WHERE id > 2;

-- Finalizing database state maintenance
COMMIT;