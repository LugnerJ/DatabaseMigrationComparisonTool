DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_account_mgr;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(50),
    last_login TIMESTAMP
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_note TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    assigned_user_id INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES app_users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    assignment_role VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER service_account_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_mgr;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN current_headcount INTEGER;
ALTER TABLE app_users ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE app_users ADD COLUMN password_hash_v2 TEXT;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value DECIMAL(18, 2);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN label_tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(5, 2);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO app_users (username, email, role_type) VALUES ('admin_user', 'admin@corp.com', 'SUPERUSER');
INSERT INTO app_users (username, email, role_type) VALUES ('dev_user', 'dev@corp.com', 'DEVELOPER');
INSERT INTO projects (project_code, project_name, status, dept_id) VALUES ('PRJ-001', 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'Initial Setup', '2023-12-31');
INSERT INTO tasks (milestone_id, task_description, priority_level) VALUES (1, 'Database Schema Design', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting the implementation');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Lead Backend');
UPDATE projects SET status = 'COMPLETED' WHERE project_code = 'PRJ-001';
UPDATE app_users SET is_active = FALSE WHERE username = 'temp_user';
UPDATE departments SET budget_allocation = budget_allocation + 10000.00 WHERE dept_name = 'Engineering';
DELETE FROM task_comments WHERE is_flagged = TRUE;
DELETE FROM project_assignments WHERE assignment_role = 'Intern';