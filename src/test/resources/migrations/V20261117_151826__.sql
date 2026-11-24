DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_user;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    dept_id INTEGER NOT NULL,
    role_title VARCHAR(100),
    CONSTRAINT fk_user_member FOREIGN KEY (user_id) REFERENCES system_users(user_id),
    CONSTRAINT fk_dept_member FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    milestone_name VARCHAR(255),
    due_date DATE,
    CONSTRAINT fk_project_milestone FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_task FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_comment FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_user_comment FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    file_path VARCHAR(500),
    upload_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_attachment FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_assign FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_assign FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN password_hash TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE system_users ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_attachments ALTER COLUMN file_path SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET NOT NULL;
ALTER TABLE departments ADD COLUMN created_by INTEGER;
ALTER TABLE departments ADD COLUMN updated_by INTEGER;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN country_code VARCHAR(5);
ALTER TABLE task_attachments ADD COLUMN uploaded_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;