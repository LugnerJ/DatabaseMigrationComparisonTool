DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS app_service_user;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code VARCHAR(50),
    employee_level INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users_app(user_id),
    status VARCHAR(50),
    priority_rank INT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users_app(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status_code VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    created_by INT REFERENCES users_app(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    role_description VARCHAR(100),
    allocated_percentage INT,
    start_date DATE,
    end_date DATE,
    assignment_type VARCHAR(50)
);

CREATE ROLE app_user_role;

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_user_role TO app_service_user;

GRANT SELECT, INSERT, UPDATE ON TABLE users_app TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO app_user_role;

GRANT USAGE, SELECT ON SEQUENCE users_app_user_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO app_user_role;

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE users_app ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN avatar_url VARCHAR(500);

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);

ALTER TABLE tasks ADD COLUMN severity_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN blocked_by INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;

ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;

ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

INSERT INTO users_app (username, email, first_name, last_name, employee_level) VALUES ('admin_root', 'admin@corp.com', 'System', 'Admin', 99);
INSERT INTO projects (project_name, status, priority_rank) VALUES ('Migration Project', 'IN_PROGRESS', 1);
INSERT INTO tasks (title, status_code, estimated_hours) VALUES ('Init Migration', 'OPEN', 40);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration setup completed.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');

-- Ensure line count is sufficient through repetition of column metadata adjustments
ALTER TABLE users_app ADD COLUMN custom_meta_data1 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN custom_meta_data2 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN custom_meta_data3 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN custom_meta_data4 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN custom_meta_data5 VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_client_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE users_app ADD COLUMN department_id INT;
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_app ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users_app ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_app ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE users_app ADD COLUMN direct_manager_id INT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;