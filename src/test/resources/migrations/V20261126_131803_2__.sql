DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    bio TEXT,
    last_login TIMESTAMP,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE user_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    action_type VARCHAR(100),
    ip_address VARCHAR(45),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    CONSTRAINT fk_log_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    dept_id INTEGER NOT NULL,
    role_title VARCHAR(100),
    joined_date DATE,
    CONSTRAINT fk_staff_user FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_staff_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL UNIQUE,
    description TEXT,
    documentation_url VARCHAR(500),
    resource_allocation INTEGER,
    CONSTRAINT fk_detail_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assignment_date DATE,
    CONSTRAINT fk_member_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_member_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(200),
    due_date TIMESTAMP,
    status VARCHAR(50),
    assigned_to INTEGER,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    hours_logged INTEGER,
    CONSTRAINT fk_assignment_task FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_assignment_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT ON user_logs TO data_analyst;
GRANT SELECT, INSERT ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_details ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN social_link_linkedin VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_link_github VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE user_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE user_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE user_logs ADD COLUMN request_path VARCHAR(255);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO projects (project_name, priority_level) VALUES ('System Migration', 1);
INSERT INTO projects (project_name, priority_level) VALUES ('Security Audit', 2);
INSERT INTO project_details (project_id, description) VALUES (1, 'Migrating legacy databases');
INSERT INTO project_details (project_id, description) VALUES (2, 'Complete annual security review');
UPDATE users SET preferred_language = 'en' WHERE username = 'admin_user';
UPDATE projects SET is_archived = TRUE WHERE priority_level = 3;
UPDATE departments SET department_code = 'ENG' WHERE dept_name = 'Engineering';
UPDATE departments SET department_code = 'HR' WHERE dept_name = 'Human Resources';
UPDATE user_logs SET severity_level = 'INFO';
UPDATE user_profiles SET social_link_github = 'https://github.com/admin' WHERE user_id = 1;
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE status IS NULL;
UPDATE project_members SET is_lead = TRUE WHERE member_id = 1;
UPDATE project_assignments SET hours_logged = 0 WHERE hours_logged IS NULL;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_id = 1;
UPDATE users SET last_updated = CURRENT_TIMESTAMP;