DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_base;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2),
    start_date DATE
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    category_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_base (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users_base(id),
    bio TEXT,
    phone_number VARCHAR(20),
    office_location VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_base(id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_analyst;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO projects (department_id, name, status, budget) VALUES (1, 'Cloud Migration', 'active', 50000.00);
INSERT INTO projects (department_id, name, status, budget) VALUES (2, 'Social Campaign', 'planned', 20000.00);

INSERT INTO users_base (username, email, full_name) VALUES ('jdoe', 'jdoe@example.com', 'John Doe');
INSERT INTO users_base (username, email, full_name) VALUES ('asmith', 'asmith@example.com', 'Alice Smith');

INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (1, 'Lead Engineer', '555-0101');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (2, 'Marketing Manager', '555-0102');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);

ALTER TABLE users_base ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users_base ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_base ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users_base ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users_base ADD COLUMN password_expiry_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 1, 'Configure AWS VPC', 12.5);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 2, 'Design Architecture', 8.0);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (2, 2, 'Prepare Assets', 20.0);

UPDATE projects SET status = 'active' WHERE name = 'Social Campaign';
UPDATE users_base SET preferred_language = 'fr' WHERE username = 'jdoe';
UPDATE user_profiles SET office_location = 'New York' WHERE user_id = 1;

DELETE FROM project_tasks WHERE estimated_hours < 5;

CREATE TABLE system_audit_log (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100)
);

ALTER TABLE system_audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit_log ADD COLUMN details TEXT;
ALTER TABLE system_audit_log ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_audit_log ADD COLUMN module_name VARCHAR(50);
ALTER TABLE system_audit_log ADD COLUMN session_id VARCHAR(100);

INSERT INTO system_audit_log (event_type, actor, severity_level) VALUES ('DB_INIT', 'SYSTEM', 'INFO');
INSERT INTO system_audit_log (event_type, actor, severity_level) VALUES ('USER_CREATE', 'SYSTEM', 'INFO');
INSERT INTO system_audit_log (event_type, actor, severity_level) VALUES ('GRANT_PERM', 'SYSTEM', 'WARNING');
INSERT INTO system_audit_log (event_type, actor, severity_level) VALUES ('TABLE_MOD', 'SYSTEM', 'INFO');
INSERT INTO system_audit_log (event_type, actor, severity_level) VALUES ('DATA_SEED', 'SYSTEM', 'INFO');

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN parent_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

ALTER TABLE project_categories ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_categories ADD COLUMN sort_order INTEGER DEFAULT 0;
ALTER TABLE project_categories ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_categories ADD COLUMN group_name VARCHAR(50);