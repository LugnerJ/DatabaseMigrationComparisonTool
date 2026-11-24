DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employee_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_milestones TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO departments (dept_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, office_location) VALUES ('Design', 'Building B');
INSERT INTO departments (dept_name, office_location) VALUES ('Management', 'Building C');
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO users (username, email) VALUES ('dev_alpha', 'alpha@enterprise.com');
INSERT INTO users (username, email) VALUES ('dev_beta', 'beta@enterprise.com');
INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade) VALUES (1, 3, '2020-01-01', 5);
INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade) VALUES (2, 1, '2021-06-15', 3);
INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade) VALUES (3, 1, '2022-03-10', 3);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Core System Upgrade', '2023-01-01', 500000.00, 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Requirement Analysis', '2023-02-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Design Phase', '2023-03-01');
INSERT INTO tasks (project_id, task_description, priority_level, status) VALUES (1, 'Refactor DB Connection Pool', 1, 'OPEN');
INSERT INTO tasks (project_id, task_description, priority_level, status) VALUES (1, 'Update Security Middleware', 1, 'IN_PROGRESS');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting work on the pool logic.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Please ensure thread safety.');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 3);
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20) UNIQUE;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN deadline_date DATE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN assigned_to_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN exit_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE employee_profiles ADD COLUMN certifications_text TEXT;
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(100);
ALTER TABLE users ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN deliverable_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN start_date DATE;
ALTER TABLE tasks ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN edited_by_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100)