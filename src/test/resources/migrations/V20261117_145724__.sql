DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS task_tasks;
DROP TABLE IF EXISTS project_projects;
DROP TABLE IF EXISTS user_users;
DROP TABLE IF EXISTS department_departments;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    department_code TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES department_departments(department_id),
    first_name TEXT,
    last_name TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_users(user_id)
);
CREATE TABLE task_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_projects(project_id),
    title TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'TODO',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES user_users(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES task_tasks(task_id),
    user_id INTEGER REFERENCES user_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES task_tasks(task_id),
    changed_by INTEGER REFERENCES user_users(user_id),
    change_detail TEXT,
    change_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_projects(project_id),
    user_id INTEGER REFERENCES user_users(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO department_departments (department_name, department_code) VALUES ('Engineering', 'ENG');
INSERT INTO department_departments (department_name, department_code) VALUES ('Human Resources', 'HR');
INSERT INTO user_users (username, email, department_id, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 1, 'Admin', 'User');
INSERT INTO project_projects (project_name, description, budget, start_date) VALUES ('Core System Upgrade', 'Refactoring legacy code', 50000.00, '2023-01-01');
INSERT INTO task_tasks (project_id, title, status, priority) VALUES (1, 'Refactor DB Connection', 'IN_PROGRESS', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial work started on connection pool');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE user_users ADD COLUMN middle_name TEXT DEFAULT '';
ALTER TABLE user_users ADD COLUMN phone_number TEXT DEFAULT '';
ALTER TABLE user_users ADD COLUMN internal_id TEXT DEFAULT '';
ALTER TABLE project_projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_projects ADD COLUMN region TEXT DEFAULT 'GLOBAL';
ALTER TABLE project_projects ADD COLUMN category TEXT DEFAULT 'GENERAL';
ALTER TABLE task_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE task_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE department_departments ADD COLUMN manager_email TEXT DEFAULT '';
ALTER TABLE department_departments ADD COLUMN office_location TEXT DEFAULT '';
ALTER TABLE department_departments ADD COLUMN cost_center_code TEXT DEFAULT '';
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT DEFAULT '';
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN access_level TEXT DEFAULT 'READ';
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
INSERT INTO task_history (task_id, changed_by, change_detail) VALUES (1, 1, 'System initialized task record');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
UPDATE task_tasks SET status = 'COMPLETED' WHERE task_id = 1;
UPDATE project_projects SET budget = 60000.00 WHERE project_id = 1;
UPDATE user_users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE department_departments SET office_location = 'Building A' WHERE department_id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET access_level = 'ADMIN' WHERE assignment_id = 1;
DELETE FROM task_history WHERE history_id < 0;
DELETE FROM task_comments WHERE comment_id < 0;
DELETE FROM project_assignments WHERE assignment_id < 0;
DELETE FROM task_tasks WHERE task_id < 0;
DELETE FROM project_projects WHERE project_id < 0;
DELETE FROM user_users WHERE user_id < 0;
DELETE FROM department_departments WHERE department_id < 0;
COMMIT;