DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE user_projects (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    project_metadata_id INTEGER NOT NULL REFERENCES project_metadata(id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project_metadata(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to_user_id INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    hours_allocated INTEGER,
    difficulty_level VARCHAR(20)
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO reporting_user;
GRANT developer_role TO dev_user;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON project_metadata TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_role;

ALTER TABLE users ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE user_projects ADD COLUMN is_primary BOOLEAN;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Data Science', 'DS');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_data', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_mkt', 'charlie@company.com', 3);

INSERT INTO project_metadata (project_code, budget, start_date, status) VALUES ('PRJ-001', 50000.00, '2023-01-01', 'ACTIVE');
INSERT INTO project_metadata (project_code, budget, start_date, status) VALUES ('PRJ-002', 75000.00, '2023-06-01', 'PLANNING');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API Implementation', 2, 80);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema looks good.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Need to verify performance.');

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 1, 80);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_dev';
UPDATE project_metadata SET status = 'COMPLETED' WHERE project_code = 'PRJ-001';
UPDATE project_tasks SET actual_hours = 35 WHERE task_name = 'Database Schema Design';
UPDATE project_assignments SET is_approved = TRUE WHERE assignment_id = 1;
UPDATE departments SET manager_id = 1 WHERE code = 'ENG';
UPDATE departments SET manager_id = 2 WHERE code = 'DS';
UPDATE user_profiles SET internal_rank = 5 WHERE user_id = 1;
UPDATE user_projects SET is_primary = TRUE WHERE id = 1;
UPDATE project_metadata SET manager_id = 1 WHERE project_code = 'PRJ-001';
UPDATE task_comments SET visibility_level = 1 WHERE id = 1;