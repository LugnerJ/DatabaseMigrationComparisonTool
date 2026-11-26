DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    address_line2 VARCHAR(100),
    city VARCHAR(50),
    zip_code VARCHAR(20),
    country VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority VARCHAR(10),
    manager_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_deleted BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE,
    client_name VARCHAR(100),
    billing_type VARCHAR(20),
    currency_code VARCHAR(3),
    region VARCHAR(50),
    is_internal BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    work_capacity_hours_per_week INTEGER,
    hourly_rate NUMERIC(10, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    labels TEXT[],
    parent_task_id INTEGER REFERENCES tasks(task_id),
    version_number INTEGER DEFAULT 1,
    environment VARCHAR(20),
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    edited_at TIMESTAMP WITH TIME ZONE,
    sentiment_score NUMERIC(3, 2),
    visibility VARCHAR(10),
    attachment_path VARCHAR(255),
    ip_address VARCHAR(45),
    user_agent TEXT,
    is_pinned BOOLEAN DEFAULT FALSE,
    reaction_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assignment_type VARCHAR(20),
    alloc_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT, UPDATE ON tasks, task_comments TO developer_role;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN language_code VARCHAR(5) DEFAULT 'en';
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE users ADD COLUMN password_reset_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN preferred_notification_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_history_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER DEFAULT 365;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN automated_test_result VARCHAR(20);
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_weight INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN skill_requirement_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN required_certification_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_assignments ADD COLUMN approver_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN compliance_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN archival_status VARCHAR(10) DEFAULT 'active';
ALTER TABLE project_assignments ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN legacy_system_id INTEGER;