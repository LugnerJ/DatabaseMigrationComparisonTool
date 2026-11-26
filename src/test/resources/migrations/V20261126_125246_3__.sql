DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role VARCHAR(50),
    department VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    owner_id INT REFERENCES users(user_id),
    client_name VARCHAR(255),
    created_by INT,
    modified_at TIMESTAMP
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_in_project VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

ALTER TABLE users ADD COLUMN age INT;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN security_level INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN completion_notes TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required INT;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_categories ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'SUPERUSER');
INSERT INTO project_categories (category_name, color_code) VALUES ('Development', '#FF5733');
INSERT INTO project_categories (category_name, color_code) VALUES ('Marketing', '#33FF57');
INSERT INTO project_categories (category_name, color_code) VALUES ('Research', '#3357FF');
INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Brand Refresh', 'PLANNED', 2);

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Cloud Migration';
UPDATE users SET role = 'MANAGER' WHERE username = 'admin';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_id SERIAL PRIMARY KEY,
    key VARCHAR(100) UNIQUE,
    value VARCHAR(255),
    updated_at TIMESTAMP
);

INSERT INTO system_settings (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (key, value) VALUES ('max_connections', '100');
INSERT INTO system_settings (key, value) VALUES ('session_timeout', '3600');