DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS report_viewer;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    user_id INT REFERENCES app_users(user_id),
    role_title VARCHAR(100),
    hired_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INT REFERENCES departments(dept_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    target_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INT,
    assigned_user_id INT REFERENCES app_users(user_id)
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    access_level VARCHAR(50)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity VARCHAR(20),
    message TEXT,
    user_id INT REFERENCES app_users(user_id)
);
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO app_users (username, email, full_name) VALUES ('john_doe', 'john@example.com', 'John Doe');
INSERT INTO app_users (username, email, full_name) VALUES ('jane_smith', 'jane@example.com', 'Jane Smith');
INSERT INTO department_staff (dept_id, user_id, role_title, hired_date) VALUES (1, 1, 'Senior Engineer', '2023-01-15');
INSERT INTO department_staff (dept_id, user_id, role_title, hired_date) VALUES (2, 2, 'HR Manager', '2023-02-20');
INSERT INTO projects (project_name, start_date, end_date, status, dept_id) VALUES ('Alpha Migration', '2024-01-01', '2024-12-31', 'In Progress', 1);
INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'Initial Setup', '2024-03-31');
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_user_id) VALUES (1, 'Configure DB', 1, 1);
INSERT INTO system_logs (severity, message, user_id) VALUES ('INFO', 'User john_doe logged in', 1);
INSERT INTO system_logs (severity, message, user_id) VALUES ('INFO', 'Project Alpha initialized', 1);
ALTER TABLE app_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES app_users(user_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE department_staff ADD COLUMN salary_grade INT;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_memberships ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
INSERT INTO app_users (username, email, full_name) VALUES ('admin_user', 'admin@sys.local', 'System Admin');
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building C', 250000.00);
INSERT INTO projects (project_name, start_date, end_date, status, dept_id) VALUES ('Beta Rollout', '2024-06-01', '2025-06-01', 'Planned', 3);
INSERT INTO project_milestones (project_id, title, target_date) VALUES (2, 'Database Schema Prep', '2024-07-01');
INSERT INTO project_tasks (milestone_id, task_description, priority, assigned_user_id) VALUES (2, 'Write Migration', 2, 1);
INSERT INTO system_logs (severity, message, user_id) VALUES ('WARN', 'High load detected', 3);
UPDATE app_users SET login_count = login_count + 1 WHERE username = 'john_doe';
UPDATE projects SET status = 'Completed' WHERE project_name = 'Alpha Migration';
UPDATE departments SET budget = budget + 50000 WHERE dept_name = 'Engineering';
INSERT INTO project_memberships (project_id, user_id, access_level) VALUES (1, 1, 'Admin');
INSERT INTO project_memberships (project_id, user_id, access_level) VALUES (2, 1, 'Editor');
INSERT INTO project_memberships (project_id, user_id, access_level) VALUES (2, 2, 'Viewer');
INSERT INTO system_logs (severity, message, user_id) VALUES ('INFO', 'Database updated successfully', 3);