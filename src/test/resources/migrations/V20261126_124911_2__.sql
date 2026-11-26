DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO admin_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_mgr', 'bob@company.com', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Setup VPC', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Database Schema', 'Pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Audit', 'Pending', 1);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;

INSERT INTO departments (name, budget, location, head_of_dept) VALUES ('Human Resources', 100000.00, 'Building A', 'Sarah Smith');
INSERT INTO user_profiles (username, email, department_id, internal_code, bio, phone_number) VALUES ('charlie_hr', 'charlie@company.com', 3, 'HR-001', 'Experienced HR specialist', '555-0101');
INSERT INTO user_profiles (username, email, department_id, internal_code, bio, phone_number) VALUES ('dave_dev', 'dave@company.com', 1, 'ENG-99', 'Full stack wizard', '555-0102');
INSERT INTO projects (title, description, start_date, manager_id, priority_level, progress_percentage, repository_url) VALUES ('Annual Review', 'Performance tracking system', '2023-06-01', 3, 3, 10, 'git://repo/review');
INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, difficulty_rating) VALUES (2, 'Design UI', 'Open', 2, 40, 3);
INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, difficulty_rating) VALUES (2, 'Implement Auth', 'Open', 1, 80, 5);
INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, difficulty_rating) VALUES (2, 'Email Notifications', 'Open', 3, 20, 2);

ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_seat VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN git_username VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(department_id);
ALTER TABLE user_profiles ADD COLUMN cert_expiry_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE projects ADD COLUMN sprint_length_weeks INTEGER;
ALTER TABLE project_members ADD COLUMN working_days_per_week INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_compliant BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER;