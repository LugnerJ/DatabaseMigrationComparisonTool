DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    department_id INTEGER,
    security_level INTEGER DEFAULT 1,
    theme_preference VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50) DEFAULT 'UTC',
    phone_number VARCHAR(20),
    job_title VARCHAR(100)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    linkedin_url VARCHAR(500),
    github_url VARCHAR(500),
    location VARCHAR(200),
    date_of_birth DATE,
    years_experience INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT TRUE,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(200),
    status VARCHAR(50) DEFAULT 'planning',
    priority VARCHAR(20) DEFAULT 'medium',
    manager_id INTEGER REFERENCES system_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(200) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'to-do',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    severity VARCHAR(20) DEFAULT 'normal'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT ON system_users TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS salary_bracket VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score REAL;
ALTER TABLE system_users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_milestones ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ALTER COLUMN is_public SET DEFAULT TRUE;
ALTER TABLE system_users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE system_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE system_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 'medium';
ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN is_edited SET DEFAULT FALSE;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE system_users ALTER COLUMN security_level SET DEFAULT 1;
ALTER TABLE user_profiles ALTER COLUMN years_experience SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE system_users ALTER COLUMN timezone SET DEFAULT 'UTC';
ALTER TABLE projects ALTER COLUMN manager_id DROP DEFAULT;
ALTER TABLE project_tasks ALTER COLUMN task_id SET DEFAULT nextval('project_tasks_task_id_seq');
ALTER TABLE task_comments ALTER COLUMN comment_id SET DEFAULT nextval('task_comments_comment_id_seq');
ALTER TABLE project_milestones ALTER COLUMN milestone_id SET DEFAULT nextval('project_milestones_milestone_id_seq');
ALTER TABLE user_profiles ALTER COLUMN profile_id SET DEFAULT nextval('user_profiles_profile_id_seq');
ALTER TABLE system_users ALTER COLUMN user_id SET DEFAULT nextval('system_users_user_id_seq');
ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq');
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq')