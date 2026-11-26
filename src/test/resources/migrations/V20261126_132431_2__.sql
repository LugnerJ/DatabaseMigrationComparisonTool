DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS report_viewer;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    birth_date DATE,
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    status VARCHAR(20),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    hours_allocated INTEGER,
    status VARCHAR(20)
);
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO company_departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Finance', 300000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Sales', 400000.00);
INSERT INTO projects (dept_id, project_name, status) VALUES (1, 'Database Migration', 'In Progress');
INSERT INTO projects (dept_id, project_name, status) VALUES (1, 'Security Hardening', 'Planned');
INSERT INTO projects (dept_id, project_name, status) VALUES (2, 'Q4 Campaign', 'Completed');
INSERT INTO projects (dept_id, project_name, status) VALUES (2, 'Social Media Expansion', 'In Progress');
INSERT INTO projects (dept_id, project_name, status) VALUES (3, 'Recruitment Drive', 'Planned');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup old data', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup new schema', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Audit roles', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Encrypt disks', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Design graphics', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Launch ads', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Select platforms', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Interview candidates', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Onboard new hires', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Copywriting', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final testing', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Patch software', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Track metrics', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Analytics report', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Background checks', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Update docs', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cleanup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Firewall rules', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Budget review', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting now');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting on infra');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Pending access');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'High priority');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Drafting now');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Review required');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 1, 'Researching');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 1, 'Need resume');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 1, 'Waiting on offer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 1, 'Creative phase');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (11, 1, 'Check passed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (12, 1, 'Schedule launch');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (13, 1, 'Upgrade logs');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (14, 1, 'Looking good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (15, 1, 'Sending data');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (16, 1, 'Reference check');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (17, 1, 'Almost ready');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (18, 1, 'Done');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (19, 1, 'Updating');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (20, 1, 'Approved');
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE company_departments SET budget = budget * 1.10;
UPDATE project_tasks SET estimated_hours = 8 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 4 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 2 WHERE priority = 3;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET priority_level = 'High' WHERE status = 'In Progress';
UPDATE projects SET priority_level = 'Medium' WHERE status = 'Planned';
UPDATE projects SET priority_level = 'Low' WHERE status = 'Completed'