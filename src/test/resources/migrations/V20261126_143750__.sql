DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS application_service_user;

CREATE USER application_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    first_name TEXT,
    last_name TEXT,
    date_of_birth DATE,
    bio TEXT,
    address_line_1 TEXT,
    address_line_2 TEXT,
    city TEXT,
    postal_code TEXT,
    country TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    role_assigned TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    task_description TEXT,
    due_date DATE,
    priority_level INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to_user_id INTEGER REFERENCES user_accounts(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service_user;

INSERT INTO user_accounts (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 50000.00);

ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS department TEXT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS job_title TEXT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS timezone TEXT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS preferred_language TEXT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS office_location TEXT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS supervisor_id INTEGER;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS employee_id TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_number TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS color_code TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_index INTEGER;

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS gender TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact_phone TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS blood_type TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS medical_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS linkedin_url TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS twitter_url TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS github_url TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS personal_website TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS resume_path TEXT;

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_location TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_end_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS base_salary NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS remarks TEXT;