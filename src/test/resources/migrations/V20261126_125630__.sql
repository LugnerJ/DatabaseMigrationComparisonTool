DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    department VARCHAR(50),
    salary_grade INTEGER DEFAULT 1,
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    job_title VARCHAR(50),
    start_date DATE,
    years_of_service INTEGER,
    certification_level VARCHAR(20)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    team_name VARCHAR(50),
    role_description VARCHAR(200),
    join_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    performance_rating NUMERIC(3,2),
    assigned_region VARCHAR(50),
    access_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15,2),
    status VARCHAR(20),
    priority_rank INTEGER,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER,
    currency_code VARCHAR(3)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150),
    deadline TIMESTAMP,
    estimated_hours NUMERIC(5,1),
    actual_hours NUMERIC(5,1),
    progress_percentage INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    task_type VARCHAR(30),
    notes TEXT,
    blocker_exists BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    quality_score NUMERIC(3,1)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    visibility_scope VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50),
    hours_allocated NUMERIC(5,1),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON team_members TO application_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON team_members TO data_analyst;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferences_json VARCHAR(500);
ALTER TABLE users ADD COLUMN authentication_token VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question VARCHAR(200);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(200);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(200);
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(10);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE team_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE team_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE team_members ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE team_members ADD COLUMN shift_pattern VARCHAR(50)