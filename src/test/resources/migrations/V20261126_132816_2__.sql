DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    actual_hours INT,
    progress_percentage INT DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users, projects, project_members, project_tasks, task_comments, project_assignments TO application_user;
GRANT SELECT ON users, projects, project_members, project_tasks, task_comments, project_assignments TO reporting_user;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (owner_id, project_name, start_date) VALUES (1, 'Initial Project', CURRENT_DATE);

ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permissions_level INT DEFAULT 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN department_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN manager_id INT;
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN story_points INT;
ALTER TABLE task_comments ADD COLUMN read_by_user_id INT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE projects ADD COLUMN contract_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN internal_grade VARCHAR(10);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN suffix VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN executive_sponsor VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN source_code_branch VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN shift_identifier VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(100);