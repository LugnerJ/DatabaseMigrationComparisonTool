DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department_code VARCHAR(50),
    employment_years INTEGER DEFAULT 0,
    salary_grade SMALLINT,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    is_internal BOOLEAN,
    region VARCHAR(100),
    notes TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    task_type VARCHAR(100),
    is_urgent BOOLEAN,
    assigned_to_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN alternative_email VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE users ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE users ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN approved_by_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN last_edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER REFERENCES users(user_id);
INSERT INTO users (username, email, full_name, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 'Manages system operations.');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (task_title, task_type) VALUES ('Database Setup', 'Infra');
INSERT INTO task_comments (comment_body) VALUES ('Starting database migration process.');
INSERT INTO project_assignments (role_description) VALUES ('Lead Architect');