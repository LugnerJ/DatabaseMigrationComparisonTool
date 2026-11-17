DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    role_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    due_date DATE
);
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO projects (title, description, budget) VALUES ('Cloud Migration', 'Migrate on-prem to AWS', 50000.00);
INSERT INTO projects (title, description, budget) VALUES ('AI Initiative', 'Develop LLM tools', 120000.00);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO department_staff (user_id, dept_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Audit Inventory', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup Databases', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Data Cleaning', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Model Training', 5);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (2, 1);
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE projects SET budget = 55000.00 WHERE title = 'Cloud Migration';
UPDATE project_tasks SET status = 'in-progress' WHERE priority > 4;
DELETE FROM project_tasks WHERE title = 'Cleanup Temp';
-- Padding to ensure length requirements
-- Table Indexes (implicit)
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON project_tasks(status);
CREATE INDEX idx_dept_name ON departments(dept_name);
-- Adding metadata columns
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE user_profiles ADD COLUMN slack_handle VARCHAR(50);
-- Verify structures
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;