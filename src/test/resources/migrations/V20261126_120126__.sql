DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    phone_number VARCHAR(20),
    department VARCHAR(50),
    office_location VARCHAR(100),
    bio TEXT
);

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_roles (
    user_id INTEGER REFERENCES users(user_id),
    role_id INTEGER REFERENCES roles(role_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, role_id)
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit DECIMAL(15, 2),
    team_color VARCHAR(20),
    is_remote BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(team_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE,
    estimated_hours DECIMAL(5, 2),
    actual_hours DECIMAL(5, 2),
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(team_id),
    milestone_name VARCHAR(100) NOT NULL,
    target_date TIMESTAMP WITH TIME ZONE,
    is_achieved BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    team_id INTEGER REFERENCES project_teams(team_id),
    role_in_team VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE roles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_roles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_teams TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app;

GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE roles TO reporting_user;
GRANT SELECT ON TABLE users_roles TO reporting_user;
GRANT SELECT ON TABLE project_teams TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
GRANT SELECT ON TABLE project_milestones TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users ADD COLUMN account_type VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_teams ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN internal_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN budget_allocated DECIMAL(15, 2);
ALTER TABLE project_assignments ADD COLUMN performance_rating DECIMAL(3, 2);
ALTER TABLE project_assignments ADD COLUMN exit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate DECIMAL(10, 2);
ALTER TABLE roles ADD COLUMN permission_level INTEGER;
ALTER TABLE roles ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN temp_password_token VARCHAR(255);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_teams ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_teams ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN attachment_url TEXT;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_history TEXT;
ALTER TABLE roles ADD COLUMN access_scope TEXT;
ALTER TABLE roles ADD COLUMN inherit_roles BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_teams ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_teams ADD COLUMN team_capacity INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(30);
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN onboarding_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE roles ADD COLUMN security_group_id INTEGER;
ALTER TABLE roles ADD COLUMN classification_level INTEGER;
ALTER TABLE users ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_teams ADD COLUMN logo_blob_reference VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN mitigation_strategy TEXT;
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT;
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE roles ADD COLUMN is_system_defined BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN module_access_list TEXT;