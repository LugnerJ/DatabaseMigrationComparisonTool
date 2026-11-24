DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_svc;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(64) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    biography TEXT,
    date_of_birth DATE,
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget_limit NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);

CREATE TABLE task_details (
    detail_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL UNIQUE,
    technical_notes TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (author_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assignment_role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_svc;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS notification_opt_in BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;

INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO departments (dept_name) VALUES ('Engineering'), ('Operations'), ('Sales');
INSERT INTO projects (project_code, project_name, start_date) VALUES ('P-001', 'Core Migration', CURRENT_DATE);

CREATE INDEX idx_user_email ON system_users(email);
CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

ALTER TABLE task_details ALTER COLUMN technical_notes SET DEFAULT 'No notes provided';
ALTER TABLE system_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;

COMMENT ON TABLE system_users IS 'Core registry of all internal employees';
COMMENT ON TABLE projects IS 'Project management container for tracking deliveries';
COMMENT ON COLUMN projects.budget_limit IS 'The total allocated financial resource for the project';
COMMENT ON COLUMN system_users.failed_attempts IS 'Counter for security lockouts';

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO application_svc;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO reporting_svc;

ANALYZE system_users;
ANALYZE projects;
ANALYZE project_tasks;