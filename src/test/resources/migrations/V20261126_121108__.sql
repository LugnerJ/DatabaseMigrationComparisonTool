DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(255) NOT NULL,
    access_level VARCHAR(20) DEFAULT 'standard'
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    notification_email_enabled BOOLEAN DEFAULT TRUE,
    company_name VARCHAR(100),
    phone_number VARCHAR(20),
    department VARCHAR(50),
    office_location VARCHAR(100),
    hire_date DATE,
    employment_type VARCHAR(20),
    manager_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(100),
    priority_score INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'planning',
    created_by INTEGER REFERENCES system_users(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(150) NOT NULL,
    task_details TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    severity_level VARCHAR(10),
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal_note BOOLEAN DEFAULT FALSE,
    has_attachment BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    access_granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE system_users ADD COLUMN nickname VARCHAR(30);
ALTER TABLE system_users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE system_users ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_answer_1 VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_answer_2 VARCHAR(255);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_repeatable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20) DEFAULT 'all';
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN archived_comment BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN workload_allocation INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN utilization_target INTEGER;
ALTER TABLE project_assignments ADD COLUMN certification_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN holiday_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;