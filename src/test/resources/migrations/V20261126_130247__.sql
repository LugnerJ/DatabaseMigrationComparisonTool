DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    project_id INTEGER REFERENCES projects(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON users TO app_user;
GRANT SELECT, INSERT ON projects TO app_user;
GRANT SELECT, INSERT ON project_tasks TO app_user;
GRANT SELECT, INSERT ON task_comments TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO users (username, email, full_name, department_id) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 1);
INSERT INTO users (username, email, full_name, department_id) VALUES ('jdoe', 'jdoe@corp.com', 'John Doe', 1);
INSERT INTO users (username, email, full_name, department_id) VALUES ('asmith', 'asmith@corp.com', 'Alice Smith', 3);

INSERT INTO projects (name, description, budget, start_date, manager_id) VALUES ('Cloud Migration', 'Migrating infra to cloud', 50000.00, '2023-01-01', 1);
INSERT INTO projects (name, description, budget, start_date, manager_id) VALUES ('New Website', 'Redesigning company site', 25000.00, '2023-06-01', 2);

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Define Architecture', 3, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Provision Servers', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Design Mockups', 1, 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting architecture design.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Wait for the cloud budget approval.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Mockups are ready for review.');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Designer');

INSERT INTO project_assignments (task_id, project_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, project_id) VALUES (2, 1);
INSERT INTO project_assignments (task_id, project_id) VALUES (3, 2);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

UPDATE departments SET location = 'New York' WHERE code = 'ENG';
UPDATE departments SET location = 'San Francisco' WHERE code = 'HR';
UPDATE departments SET location = 'Austin' WHERE code = 'MKT';

UPDATE users SET bio = 'Senior Software Engineer' WHERE username = 'jdoe';
UPDATE users SET bio = 'Marketing Specialist' WHERE username = 'asmith';

UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE project_tasks SET status = 'in-progress' WHERE id = 1;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'System is getting faster.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Infrastructure ready.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Client feedback received.');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 3;

UPDATE projects SET version = 2 WHERE id = 1;

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Update Logo', 2, 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Logo updated.');

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Reviewer');

UPDATE project_tasks SET status = 'completed' WHERE id = 3;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Excellent work on the mockups.');

ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER REFERENCES users(id);

UPDATE projects SET created_by_user_id = 1 WHERE id = 1;
UPDATE projects SET created_by_user_id = 2 WHERE id = 2;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);

UPDATE departments SET phone_extension = '101' WHERE code = 'ENG';
UPDATE departments SET phone_extension = '202' WHERE code = 'HR';
UPDATE departments SET phone_extension = '303' WHERE code = 'MKT';

UPDATE users SET phone_number = '555-0101' WHERE id = 1;
UPDATE users SET phone_number = '555-0102' WHERE id = 2;
UPDATE users SET phone_number = '555-0103' WHERE id = 3;

INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Finalize Security', 3, 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Security check initiated.');

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;

UPDATE projects SET priority_level = 2 WHERE id = 1;
UPDATE projects SET priority_level = 1 WHERE id = 2;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Verified by management.');

UPDATE project_tasks SET status = 'completed' WHERE id = 1;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Project 1 phase 1 complete.');

ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);

UPDATE departments SET email_alias = 'eng@corp.com' WHERE code = 'ENG';
UPDATE departments SET email_alias = 'hr@corp.com' WHERE code = 'HR';
UPDATE departments SET email_alias = 'mkt@corp.com' WHERE code = 'MKT';

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 15 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 5 WHERE id = 4;
UPDATE project_tasks SET estimated_hours = 10 WHERE id = 5;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Server provisioning taking longer.');

UPDATE users SET status = 'inactive' WHERE username = 'jdoe' AND id = 999;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Final security check pass.');

UPDATE project_tasks SET status = 'completed' WHERE id = 5;

ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET updated_at = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET updated_at = CURRENT_TIMESTAMP WHERE id = 2;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Consultant');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 3, 'Security audit looks good.');

UPDATE project_tasks SET status = 'archived' WHERE id = 4;

UPDATE departments SET is_active = FALSE WHERE name = 'Marketing' AND code = 'MKT' AND id = 3;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Task archived due to change.');

UPDATE users SET full_name = 'Johnathan Doe' WHERE username = 'jdoe';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Final sign-off by manager.');

UPDATE project_tasks SET status = 'completed' WHERE id = 2;

INSERT INTO project_assignments (task_id, project_id) VALUES (4, 2);

UPDATE projects SET status = 'completed' WHERE id = 1;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'All tasks for project 1 completed.');

UPDATE projects SET version = 3 WHERE id = 1;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Project 1 is now closed.');

UPDATE users SET bio = 'Senior Software Engineer and Architect' WHERE username = 'jdoe';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Project 2 is progressing well.');

UPDATE projects SET budget = 26000.00 WHERE id = 2;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Keep up the good work.');

UPDATE projects SET status = 'active' WHERE id = 2;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Re-opening task 4.');

UPDATE project_tasks SET status = 'in-progress' WHERE id = 4;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'New updates incoming.');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'asmith';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Task 4 update finalized.');

UPDATE project_tasks SET status = 'completed' WHERE id = 4;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Task 4 marked as completed.');

UPDATE projects SET updated_at = CURRENT_TIMESTAMP WHERE id = 2;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Project 2 nearing completion.');

UPDATE projects SET status = 'completed' WHERE id = 2;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Project 2 closed successfully.');

UPDATE users SET status = 'retired' WHERE username = 'admin_user';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Finalizing system closure logs.');

UPDATE projects SET version = 2 WHERE id = 2;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'All project logs archived.');

UPDATE users SET phone_number = '555-9999' WHERE id = 1;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Operations finished.');

UPDATE departments SET name = 'Engineering Division' WHERE code = 'ENG';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'System records updated.')