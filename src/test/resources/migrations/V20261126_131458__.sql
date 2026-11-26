DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(10) UNIQUE,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_metadata_key VARCHAR(100),
    profile_metadata_value VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'INITIALIZED',
    priority_level INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES company_departments(department_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    complexity_score INTEGER DEFAULT 0,
    tags VARCHAR(100)[],
    notes TEXT,
    reviewer_id INTEGER REFERENCES user_profiles(user_id),
    archive_date DATE
);
INSERT INTO company_departments (department_id, name, internal_code, budget_limit) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO company_departments (department_id, name, internal_code, budget_limit) VALUES (2, 'Marketing', 'MKT', 250000.00);
INSERT INTO user_profiles (user_id, username, email, department_id, is_active) VALUES (101, 'john_doe', 'john@example.com', 1, TRUE);
INSERT INTO user_profiles (user_id, username, email, department_id, is_active) VALUES (102, 'jane_smith', 'jane@example.com', 2, TRUE);
INSERT INTO projects (project_id, title, description, status_code, priority_level, department_id) VALUES (1, 'Cloud Migration', 'Migrating legacy services to cloud', 'IN_PROGRESS', 5, 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 101, 'Lead Architect');
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours) VALUES (1, 101, 'Setup VPC', 'Configure VPC and subnets', '2024-12-31 23:59:59', 20.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours) VALUES (1, 101, 'Backup Database', 'Run full backup', '2024-11-30 23:59:59', 5.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours) VALUES (1, 101, 'Containerize App', 'Dockerize microservices', '2024-12-15 23:59:59', 40.0);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, due_date, estimated_hours) VALUES (1, 101, 'Security Audit', 'Penetration testing', '2025-01-10 23:59:59', 15.0);
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(1000);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repo_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocked_by_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_id VARCHAR(50);