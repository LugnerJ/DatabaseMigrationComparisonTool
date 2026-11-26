DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_1;
DROP USER IF EXISTS application_user_2;

CREATE USER application_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'member',
    account_status VARCHAR(50) DEFAULT 'pending',
    bio TEXT,
    profile_picture_url VARCHAR(1024),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    security_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    owner_id INTEGER NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    repo_url VARCHAR(1024),
    documentation_url VARCHAR(1024),
    archived BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP WITH TIME ZONE,
    task_status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER DEFAULT 1,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    task_type VARCHAR(50),
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assigned_user FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1,
    is_invited BOOLEAN DEFAULT TRUE,
    invitation_token VARCHAR(255),
    CONSTRAINT fk_project_mem FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_mem FOREIGN KEY (user_id) REFERENCES users(user_id)
);

GRANT SELECT, INSERT, UPDATE ON users TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_1;

GRANT SELECT ON users TO application_user_2;
GRANT SELECT ON projects TO application_user_2;
GRANT SELECT ON project_tasks TO application_user_2;
GRANT SELECT ON project_members TO application_user_2;

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN password_reset_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN location VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@system.local', 'Primary system administrator account');
INSERT INTO projects (name, owner_id, budget) VALUES ('Initialization Project', 1, 100000.00);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Setup Database Schema', 1);