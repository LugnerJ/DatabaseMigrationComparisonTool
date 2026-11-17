DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_service_account;
DROP USER IF EXISTS report_generator_user;

CREATE USER application_service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    phone_number VARCHAR(20),
    address_street VARCHAR(100),
    address_city VARCHAR(50),
    address_zip VARCHAR(10),
    preferences_theme VARCHAR(10) DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER,
    FOREIGN KEY (manager_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    status VARCHAR(20) DEFAULT 'todo',
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_service_account;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service_account;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator_user;

ALTER TABLE app_users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE app_users ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE app_users ADD COLUMN audit_performed_by VARCHAR(50);
ALTER TABLE app_users ADD COLUMN department_id INTEGER;
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE app_users ADD COLUMN salary_grade INTEGER;
ALTER TABLE app_users ADD COLUMN primary_language VARCHAR(5);
ALTER TABLE app_users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE app_users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE app_users ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE app_users ADD COLUMN training_status VARCHAR(20);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10) DEFAULT 'low';
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN last_modified_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];

ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN team_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cost_impact NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_factor NUMERIC(3, 1);
ALTER TABLE project_tasks ADD COLUMN risk_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(50)