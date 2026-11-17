DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS service_account;
CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER NOT NULL REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(200),
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account;
INSERT INTO departments (dept_name, location_code, internal_code) VALUES ('Engineering', 'NYC-01', 'ENG-001');
INSERT INTO departments (dept_name, location_code, internal_code) VALUES ('Design', 'SF-02', 'DSN-002');
INSERT INTO system_users (username, email, last_login) VALUES ('admin', 'admin@company.com', CURRENT_TIMESTAMP);
INSERT INTO system_users (username, email, last_login) VALUES ('dev_user', 'dev@company.com', CURRENT_TIMESTAMP);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Alpha', 'Active', 50000.00);
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 1 Init');
INSERT INTO project_tasks (milestone_id, task_name, description) VALUES (1, 'Setup DB', 'Initialize base schema and permissions');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup complete');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2);
UPDATE projects SET status = 'Planning' WHERE status = 'Active';
UPDATE system_users SET is_active = FALSE WHERE username = 'ghost';
DELETE FROM task_comments WHERE comment_text = 'deprecated';
INSERT INTO departments (dept_name, location_code, internal_code) VALUES ('QA', 'LON-03', 'QA-003');
INSERT INTO system_users (username, email) VALUES ('qa_tester', 'qa@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Quality', 'Assurance');
INSERT INTO department_staff (user_id, dept_id) VALUES (3, 3);
UPDATE project_tasks SET priority = 1 WHERE task_name = 'Setup DB';
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN preferences VARCHAR(1000);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_milestones ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE department_staff ADD COLUMN role_title VARCHAR(100);