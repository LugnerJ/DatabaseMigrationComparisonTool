DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    joining_date DATE NOT NULL,
    designation VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_score INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_description TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    member_id INTEGER REFERENCES team_members(id),
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Floor 2', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Floor 3', 250000.00);

INSERT INTO users (username, email, department_id, role_level) VALUES ('admin_user', 'admin@company.com', 1, 10);
INSERT INTO users (username, email, department_id, role_level) VALUES ('dev_one', 'dev1@company.com', 1, 1);
INSERT INTO users (username, email, department_id, role_level) VALUES ('dev_two', 'dev2@company.com', 1, 1);

INSERT INTO projects (project_title, status, priority_score) VALUES ('Migration Project', 'In Progress', 5);
INSERT INTO projects (project_title, status, priority_score) VALUES ('Security Audit', 'Planned', 8);

INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 2, 'Setup schemas', 10);
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 3, 'Create user roles', 5);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Schema creation initiated.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Looks good.');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE team_members ADD COLUMN skills TEXT;

INSERT INTO team_members (user_id, joining_date, designation) VALUES (2, '2023-01-10', 'Senior Developer');
INSERT INTO team_members (user_id, joining_date, designation) VALUES (3, '2023-02-15', 'Junior Developer');

INSERT INTO project_assignments (project_id, member_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, member_id, allocation_percentage) VALUES (1, 2, 80);

UPDATE users SET bio = 'I love coding in SQL' WHERE id = 2;
UPDATE users SET bio = 'Still learning SQL' WHERE id = 3;
UPDATE projects SET description = 'Main database migration to PG16' WHERE id = 1;
UPDATE projects SET description = 'Quarterly security vulnerability assessment' WHERE id = 2;
UPDATE tasks SET estimated_hours = estimated_hours + 2 WHERE id = 1;
UPDATE departments SET budget_allocation = budget_allocation + 10000 WHERE id = 1;

ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Audit preparation started.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for security docs.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Finalizing milestone 1.');

INSERT INTO project_assignments (project_id, member_id, allocation_percentage) VALUES (2, 2, 20);

ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);

UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 1 WHERE id = 2;
UPDATE departments SET contact_email = 'eng-lead@company.com' WHERE id = 1;
UPDATE departments SET contact_email = 'hr-lead@company.com' WHERE id = 2;

CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, action VARCHAR(255), user_id INTEGER, event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

INSERT INTO audit_logs (action, user_id) VALUES ('Created migration tables', 1);
INSERT INTO audit_logs (action, user_id) VALUES ('Assigned tasks', 1);
INSERT INTO audit_logs (action, user_id) VALUES ('Updated budgets', 1);

UPDATE tasks SET priority = 'High' WHERE id = 1;
UPDATE tasks SET priority = 'Medium' WHERE id = 2;

ALTER TABLE team_members ADD COLUMN internal_rank INTEGER;
UPDATE team_members SET internal_rank = 5 WHERE id = 1;
UPDATE team_members SET internal_rank = 2 WHERE id = 2;

INSERT INTO audit_logs (action, user_id) VALUES ('Finalized user roles and permissions', 1);