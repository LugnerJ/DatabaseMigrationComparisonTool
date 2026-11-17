DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50),
    CONSTRAINT fk_user_profile FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL UNIQUE,
    tags TEXT[],
    configuration_blob BYTEA,
    priority_level INTEGER,
    CONSTRAINT fk_project_meta FOREIGN KEY (project_id) REFERENCES system_projects(project_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_mem_project FOREIGN KEY (project_id) REFERENCES system_projects(project_id),
    CONSTRAINT fk_mem_user FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER,
    created_by INTEGER,
    status VARCHAR(50),
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES system_projects(project_id),
    CONSTRAINT fk_task_user_assign FOREIGN KEY (assigned_to) REFERENCES system_users(user_id),
    CONSTRAINT fk_task_user_create FOREIGN KEY (created_by) REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_comment_task FOREIGN KEY (task_id) REFERENCES system_tasks(task_id),
    CONSTRAINT fk_comment_user FOREIGN KEY (author_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    is_critical BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    CONSTRAINT fk_assign_project FOREIGN KEY (project_id) REFERENCES system_projects(project_id),
    CONSTRAINT fk_assign_task FOREIGN KEY (task_id) REFERENCES system_tasks(task_id)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_metadata TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;

GRANT SELECT ON TABLE system_users TO reporting_user;
GRANT SELECT ON TABLE user_profiles TO reporting_user;
GRANT SELECT ON TABLE system_projects TO reporting_user;
GRANT SELECT ON TABLE project_metadata TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE system_tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_code INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS employment_type VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);

ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS client_contact VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS contract_value NUMERIC(15, 2);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;

ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS difficulty_score INTEGER;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS feedback_rating INTEGER;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_projects (project_name, status) VALUES ('Migration Project', 'Active');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO system_tasks (project_id, title, created_by) VALUES (1, 'Initialize DB', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Migration started successfully');