DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reporter;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    budget_limit INT,
    manager_name VARCHAR(255)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_level INT DEFAULT 1,
    hire_date DATE,
    phone_number VARCHAR(20),
    is_verified BOOLEAN DEFAULT FALSE,
    failed_attempts INT DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INT REFERENCES users(id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    client_ref_code VARCHAR(50),
    internal_ref VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    task_category VARCHAR(100),
    complexity_score INT,
    blocked_by_id INT REFERENCES project_tasks(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_description VARCHAR(255),
    assignment_start DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporter WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT ON departments TO app_reporter;
GRANT SELECT ON users TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT ON task_comments TO app_reporter;
GRANT SELECT ON project_assignments TO app_reporter;
INSERT INTO departments (name, code, location_city, budget_limit) VALUES ('Engineering', 'ENG', 'Berlin', 500000);
INSERT INTO departments (name, code, location_city, budget_limit) VALUES ('Marketing', 'MKT', 'London', 250000);
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin');
INSERT INTO projects (title, description, start_date, status) VALUES ('Migration Project', 'Database migration task', '2023-01-01', 'Active');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INT;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(2000);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE users ALTER COLUMN email TYPE VARCHAR(500);
ALTER TABLE projects ADD COLUMN confidential_tag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN approved_by INT;
ALTER TABLE projects ADD COLUMN archieved_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN foundation_year INT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN cost_center_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE departments ADD COLUMN is_headquarters BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN story_points INT;
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE departments ADD COLUMN industry_type VARCHAR(200);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dev_environment VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN flag_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50)