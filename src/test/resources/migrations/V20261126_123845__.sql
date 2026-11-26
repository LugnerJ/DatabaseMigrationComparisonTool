DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location VARCHAR(200)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_title VARCHAR(100),
    joined_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES system_users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_type VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building C');
INSERT INTO departments (dept_name, location) VALUES ('Sales', 'Building D');
INSERT INTO departments (dept_name, location) VALUES ('Research', 'Building E');
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email) VALUES ('report_user', 'reporter@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Alpha Project', 'Started');
INSERT INTO projects (project_name, status) VALUES ('Beta Project', 'Pending');
INSERT INTO projects (project_name, status) VALUES ('Gamma Project', 'In Progress');
INSERT INTO project_tasks (task_name, priority) VALUES ('Setup Server', 1);
INSERT INTO project_tasks (task_name, priority) VALUES ('Write Documentation', 2);
INSERT INTO project_tasks (task_name, priority) VALUES ('Client Meeting', 3);
INSERT INTO project_tasks (task_name, priority) VALUES ('Review Code', 1);
INSERT INTO project_tasks (task_name, priority) VALUES ('Design UI', 2);
INSERT INTO task_comments (comment_text) VALUES ('Initial review complete.');
INSERT INTO task_comments (comment_text) VALUES ('Waiting for feedback.');
INSERT INTO task_comments (comment_text) VALUES ('Approved for production.');
INSERT INTO task_comments (comment_text) VALUES ('Need more resources.');
INSERT INTO task_comments (comment_text) VALUES ('Closing task.');
INSERT INTO user_profiles (first_name, last_name) VALUES ('John', 'Doe');
INSERT INTO user_profiles (first_name, last_name) VALUES ('Jane', 'Smith');
INSERT INTO user_profiles (first_name, last_name) VALUES ('Bob', 'Brown');
INSERT INTO user_profiles (first_name, last_name) VALUES ('Alice', 'Davis');
INSERT INTO user_profiles (first_name, last_name) VALUES ('Charlie', 'Wilson');
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE system_users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE department_staff ADD COLUMN performance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN overhead_cost NUMERIC(15, 2);
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE department_staff ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE system_users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN privacy_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN file_attachment_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE department_staff ADD COLUMN office_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;