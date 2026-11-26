DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    department_code VARCHAR(10),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    difficulty_level INT,
    estimated_hours INT,
    actual_hours INT,
    is_urgent BOOLEAN DEFAULT FALSE,
    milestone_id INT,
    dependency_task_id INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INT,
    is_lead BOOLEAN DEFAULT FALSE,
    contribution_score INT
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;

GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;

INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@example.com', 'IT');
INSERT INTO projects (name, status, budget) VALUES ('Migration Alpha', 'Active', 10000.00);
INSERT INTO project_tasks (title, status, estimated_hours) VALUES ('Init DB', 'Done', 5);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE users ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);

ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);

ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN vacation_days_available INT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN specialty_area VARCHAR(100);
ALTER TABLE project_members ADD COLUMN certifications VARCHAR(255);
ALTER TABLE project_members ADD COLUMN internal_rank INT;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE project_members ADD COLUMN secondary_skill VARCHAR(100);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_viewer;

COMMIT;