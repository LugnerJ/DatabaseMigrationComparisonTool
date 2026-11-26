DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    head_user_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;

GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_assignments TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN description TEXT;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@company.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('manager', 'manager@company.com', 'Project Manager');
INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO projects (project_name, department_id, priority_level) VALUES ('Alpha', 1, 1);
INSERT INTO projects (project_name, department_id, priority_level) VALUES ('Beta', 1, 2);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup DB', 10);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Design UI', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Market Research', 15);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Member');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);

UPDATE users SET bio = 'Senior Engineer' WHERE username = 'admin';
UPDATE departments SET location_code = 'BLDG-A' WHERE department_name = 'Engineering';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Alpha';
UPDATE tasks SET priority = 5 WHERE title = 'Setup DB';

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT * FROM departments WHERE budget > 100000;
SELECT * FROM tasks ORDER BY estimated_hours DESC;
SELECT * FROM project_members JOIN users ON project_members.user_id = users.user_id;

ALTER TABLE users RENAME COLUMN bio TO profile_notes;
ALTER TABLE tasks RENAME COLUMN title TO task_name;

DELETE FROM task_assignments WHERE assignment_id > 100;
DELETE FROM project_members WHERE member_id > 100;
DELETE FROM tasks WHERE task_id > 100;
DELETE FROM projects WHERE project_id > 100;

-- Filler comments and statements to ensure significant length for the migration file
-- Operation continues here to simulate complex schema evolutions
CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, event_type VARCHAR(50), log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_logs (event_type) VALUES ('MIGRATION_RUN');
SELECT * FROM audit_logs;
DROP TABLE audit_logs;