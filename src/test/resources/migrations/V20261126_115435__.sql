DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS audit_log_user;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_log_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    meta_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    hours_allocated INTEGER,
    task_type VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;
GRANT SELECT ON company_departments TO audit_log_user;
GRANT SELECT ON system_users TO audit_log_user;
GRANT SELECT ON projects TO audit_log_user;
GRANT SELECT ON project_members TO audit_log_user;
GRANT SELECT ON project_tasks TO audit_log_user;
GRANT SELECT ON task_comments TO audit_log_user;
GRANT SELECT ON project_assignments TO audit_log_user;
INSERT INTO company_departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO company_departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO system_users (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO system_users (username, email, department_id) VALUES ('dev_one', 'dev1@corp.com', 1);
INSERT INTO system_users (username, email, department_id) VALUES ('dev_two', 'dev2@corp.com', 1);
INSERT INTO projects (title, status, manager_id) VALUES ('Migration Alpha', 'Active', 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'DB Schema Design', 1, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'User Auth Setup', 1, 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial schema definition completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks good, proceeding to implementation');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 2, 40);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 3, 30);
ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE company_departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
INSERT INTO system_users (username, email, department_id) VALUES ('hr_user', 'hr@corp.com', 2);
INSERT INTO projects (title, status, manager_id) VALUES ('Q4 Campaign', 'Planned', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Consultant');
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE company_departments SET budget = 600000.00 WHERE name = 'Engineering';
DELETE FROM task_comments WHERE content = 'deprecated';
INSERT INTO company_departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO system_users (username, email, department_id) VALUES ('new_hire', 'hire@corp.com', 3);
INSERT INTO projects (title, status) VALUES ('Internal Audit', 'Pending');
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Budget Review', 2);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 4, 20);
UPDATE system_users SET is_active = FALSE WHERE username = 'dev_one';
INSERT INTO company_departments (name, budget) VALUES ('Operations', 400000.00);
INSERT INTO system_users (username, email, department_id) VALUES ('ops_manager', 'ops@corp.com', 4);
INSERT INTO projects (title, status) VALUES ('Infra Upgrade', 'In Progress');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Patching Server', 1);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (4, 4, 15);
UPDATE projects SET version_number = 2 WHERE title = 'Migration Alpha';
UPDATE projects SET version_number = 2 WHERE title = 'Q4 Campaign';
DELETE FROM project_members WHERE role = 'Guest';
INSERT INTO company_departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO system_users (username, email, department_id) VALUES ('sales_lead', 'sales@corp.com', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Client Onboarding', 3);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (5, 5, 25);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 5, 'Server patching scheduled for weekend');
UPDATE system_users SET bio = 'Senior Systems Architect' WHERE username = 'admin_user';
UPDATE system_users SET bio = 'Database Administrator' WHERE username = 'dev_two';