DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    sort_order INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category_id INTEGER REFERENCES project_categories(category_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    work_load_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO viewer_user;
GRANT SELECT ON user_profiles TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;
GRANT SELECT ON task_comments TO viewer_user;
GRANT SELECT ON project_categories TO viewer_user;
GRANT SELECT ON project_assignments TO viewer_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN authentication_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN backup_email VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE project_members ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN effort_estimate INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN secondary_lead INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN restriction_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notes_metadata VARCHAR(1000);