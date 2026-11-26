DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget DECIMAL(15, 2),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_points INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    allocated_hours DECIMAL(10, 2),
    start_date DATE,
    end_date DATE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks, task_comments, projects, project_members TO app_user;

INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@example.com', 'iAmAHighlySecure!Password!1');
INSERT INTO users (username, email, password_hash) VALUES ('standard_user', 'user@example.com', 'iAmAHighlySecure!Password!1');

INSERT INTO projects (owner_id, name, description, start_date, budget) VALUES (1, 'Alpha Project', 'Core system infrastructure', '2024-01-01', 50000.00);
INSERT INTO projects (owner_id, name, description, start_date, budget) VALUES (1, 'Beta Project', 'Frontend migration', '2024-02-01', 25000.00);

INSERT INTO tasks (project_id, title, description, status) VALUES (1, 'Setup DB', 'Initialize base schema', 'completed');
INSERT INTO tasks (project_id, title, description, status) VALUES (1, 'Configure CI', 'Setup pipelines', 'in_progress');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20) DEFAULT 'v1.0';
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code UUID DEFAULT gen_random_uuid();
ALTER TABLE profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN address_line1 TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE users ADD COLUMN bio_summary TEXT;
ALTER TABLE profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN meta_data TEXT;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN category_type VARCHAR(50);
ALTER TABLE profiles ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN website_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN sprint_length_weeks INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN hidden_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE users ADD COLUMN password_last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE profiles ADD COLUMN skills_list TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate DECIMAL(10, 2);
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN auto_close_tasks BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN temporary_password_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score DECIMAL(3, 2);
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE users ADD COLUMN status_code VARCHAR(10);
ALTER TABLE profiles ADD COLUMN work_address TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE users ADD COLUMN sso_provider VARCHAR(50);
ALTER TABLE profiles ADD COLUMN public_profile BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_members ADD COLUMN last_accessed TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE users ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN custom_theme_id INTEGER;
ALTER TABLE users ADD COLUMN is_superuser BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN profile_theme VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN total_cost DECIMAL(15, 2);
ALTER TABLE tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50)