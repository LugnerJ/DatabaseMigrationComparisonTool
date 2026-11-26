DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES app_users(user_id),
    bio TEXT,
    location VARCHAR(255),
    birth_date DATE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('reporter_user', 'reporter@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Alpha Project', 50000.00);
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 75000.00);

ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN website_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN assignee_user_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE app_users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE app_users ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN active_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN job_title VARCHAR(200);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE app_users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE app_users ADD COLUMN city VARCHAR(100);
ALTER TABLE app_users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_members ADD COLUMN last_activity_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);

INSERT INTO app_users (username, email, department, job_title) VALUES ('audit_user', 'audit@example.com', 'Legal', 'Auditor');
INSERT INTO users_profiles (user_id, bio, location) VALUES (3, 'Internal Auditor', 'Room 303');
INSERT INTO projects (project_name, budget, category, priority_level, owner_group, internal_code) VALUES ('Final Audit', 5000.00, 'Legal', 'High', 'Audit', 'AUD-001')