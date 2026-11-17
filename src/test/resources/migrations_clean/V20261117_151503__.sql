DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_code INT,
    head_of_department VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_floor INT,
    contact_email VARCHAR(255)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    role_name VARCHAR(50),
    hired_date DATE,
    phone_number VARCHAR(20),
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    salary_grade INT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    manager_id INT REFERENCES users(id),
    budget NUMERIC(15, 2),
    client_name VARCHAR(255)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT,
    complexity_score INT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INT,
    performed_by INT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    delta_info TEXT
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT ON departments TO analyst;
GRANT SELECT ON projects TO analyst;
GRANT SELECT ON project_tasks TO analyst;
GRANT SELECT ON audit_logs TO analyst;
INSERT INTO departments (name, location, budget_code, office_floor) VALUES ('Engineering', 'Building A', 1001, 1);
INSERT INTO departments (name, location, budget_code, office_floor) VALUES ('Marketing', 'Building B', 2002, 2);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 2);
INSERT INTO projects (title, description, status, priority_level, budget) VALUES ('Alpha migration', 'System migration phase 1', 'In Progress', 1, 50000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours, complexity_score) VALUES (1, 'Database Schema Setup', 20, 5);
INSERT INTO project_tasks (project_id, title, estimated_hours, complexity_score) VALUES (1, 'User Access migration', 15, 3);
INSERT INTO audit_logs (event_type, table_name, record_id) VALUES ('CREATE', 'users', 1);
INSERT INTO audit_logs (event_type, table_name, record_id) VALUES ('CREATE', 'projects', 1);
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_ext VARCHAR(10);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE users SET salary_grade = 5 WHERE username = 'jdoe';
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE departments SET is_active = FALSE WHERE id = 2;
UPDATE users SET is_verified = TRUE WHERE id = 1;
UPDATE projects SET budget = budget + 1000.00 WHERE priority_level = 1;
UPDATE project_tasks SET complexity_score = complexity_score + 1 WHERE estimated_hours > 10;
UPDATE task_comments SET comment_text = 'Updated review status' WHERE id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE user_id = 1;
UPDATE audit_logs SET event_type = 'UPDATE' WHERE id = 1;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN event_type SET NOT NULL;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN change_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;