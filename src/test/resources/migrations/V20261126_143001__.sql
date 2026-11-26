DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS viewer_role;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS service_user;

CREATE ROLE viewer_role;
CREATE ROLE editor_role;
CREATE ROLE manager_role;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT viewer_role TO editor_role;
GRANT editor_role TO manager_role;
GRANT manager_role TO admin_user;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_by_user_id INTEGER REFERENCES users_auth(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    status_flag VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    percentage_weight INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to_user_id INTEGER REFERENCES users_auth(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_body TEXT,
    severity_rank VARCHAR(20),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT LOCALTIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_user_id INTEGER REFERENCES users_auth(user_id),
    comment_content TEXT,
    comment_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT LOCALTIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES company_departments(department_id),
    allocation_percentage INTEGER,
    assignment_start_date DATE,
    assignment_end_date DATE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT INSERT, UPDATE ON projects, project_tasks, task_comments TO editor_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_reference_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users_auth ADD COLUMN full_name VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN manager_user_id INTEGER;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;