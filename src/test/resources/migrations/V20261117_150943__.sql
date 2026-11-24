DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS organization_projects;
DROP TABLE IF EXISTS system_organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);

CREATE TABLE system_organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(200) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE organization_projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES system_organizations(org_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_details (
    detail_id SERIAL PRIMARY KEY,
    task_id INTEGER UNIQUE REFERENCES project_tasks(task_id),
    full_description TEXT,
    acceptance_criteria TEXT,
    notes TEXT
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    performed_by INTEGER REFERENCES application_users(user_id),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    data_snapshot TEXT
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    log_entry TEXT,
    log_severity VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE application_users, user_profiles, system_organizations, organization_projects, project_members, project_tasks, task_details, task_assignments, audit_trails, project_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE application_users, user_profiles, organization_projects, project_tasks, task_details, task_assignments, project_logs TO app_user;

ALTER TABLE application_users ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE system_organizations ADD COLUMN max_users INTEGER DEFAULT 100;
ALTER TABLE organization_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_details ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_details ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_assignments ADD COLUMN workload_factor NUMERIC(3, 2);
ALTER TABLE task_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN sender_id INTEGER;
ALTER TABLE project_logs ADD COLUMN error_code INTEGER;

INSERT INTO system_organizations (org_name, industry) VALUES ('Default Tech Inc', 'Software');
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@tech.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

COMMENT ON TABLE application_users IS 'Core user entity for the organization';
COMMENT ON TABLE audit_trails IS 'Security and auditing logs';
COMMENT ON TABLE project_tasks IS 'Task breakdown for projects';