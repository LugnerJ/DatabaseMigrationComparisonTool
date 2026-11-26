DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    last_login TIMESTAMP,
    is_enabled BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity_score INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(id)
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    recorded_by INTEGER REFERENCES users(id),
    action_type VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO users (username, password_hash, email, first_name, last_name, department_id) VALUES ('admin_user', 'hashed_val_1', 'admin@corp.com', 'System', 'Admin', 1);
INSERT INTO projects (title, description, status, department_id) VALUES ('Migration Project', 'Migrating legacy system', 'In Progress', 1);
INSERT INTO tasks (project_id, title, status, complexity_score) VALUES (1, 'Initial Schema Design', 'Completed', 5);
INSERT INTO task_logs (task_id, log_entry, action_type) VALUES (1, 'Started design phase', 'CREATE');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial design looks solid.');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_start TIMESTAMP;
ALTER TABLE tasks ADD COLUMN actual_end TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;