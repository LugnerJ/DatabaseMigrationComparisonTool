DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    created_by INTEGER REFERENCES user_profiles(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE,
    category VARCHAR(100),
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    department VARCHAR(100),
    weekly_hours INTEGER,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    parent_task_id INTEGER,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;

GRANT manager_role TO app_user;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN milestone VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER REFERENCES user_profiles(user_id);

ALTER TABLE projects ADD COLUMN version_major INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_minor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN organization_id INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN build_server_id INTEGER;
ALTER TABLE projects ADD COLUMN auto_close_tasks BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN manager_user_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE user_profiles ADD COLUMN skills TEXT[];
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN browser_info TEXT;
ALTER TABLE user_profiles ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE project_members ADD COLUMN vacation_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN reports_to INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN left_date DATE;
ALTER TABLE project_members ADD COLUMN internal_rating INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN DEFAULT FALSE;