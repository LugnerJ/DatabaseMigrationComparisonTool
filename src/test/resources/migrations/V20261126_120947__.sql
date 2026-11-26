DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    department_code VARCHAR(10) UNIQUE,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE application_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES application_users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    hobbies TEXT[]
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES application_users(id),
    assigned_role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES application_users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE companies TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE company_departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE application_users TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE companies TO app_read_only;
GRANT SELECT ON TABLE company_departments TO app_read_only;
GRANT SELECT ON TABLE application_users TO app_read_only;
GRANT SELECT ON TABLE user_profiles TO app_read_only;
GRANT SELECT ON TABLE projects TO app_read_only;
GRANT SELECT ON TABLE project_members TO app_read_only;
GRANT SELECT ON TABLE project_tasks TO app_read_only;

ALTER TABLE companies ADD COLUMN created_by VARCHAR(50);
ALTER TABLE companies ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE companies ADD COLUMN audit_log TEXT;
ALTER TABLE companies ADD COLUMN region_code VARCHAR(5);
ALTER TABLE companies ADD COLUMN website_url TEXT;

ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN has_external_contractors BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN project_capacity INTEGER;

ALTER TABLE application_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE application_users ADD COLUMN timezone_offset VARCHAR(10);

ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN linkedin_profile TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN office_desk_id VARCHAR(20);

ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN department_assignment_id INTEGER;
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_update_note TEXT;