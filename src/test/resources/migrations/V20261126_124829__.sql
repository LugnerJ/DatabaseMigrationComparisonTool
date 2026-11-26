DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_rating INTEGER
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    full_name VARCHAR(255),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    assignment_date DATE
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 1000000.00);

INSERT INTO users (username, email, internal_rating) VALUES ('admin', 'admin@company.com', 10);
INSERT INTO users (username, email, internal_rating) VALUES ('dev_one', 'dev1@company.com', 8);
INSERT INTO users (username, email, internal_rating) VALUES ('dev_two', 'dev2@company.com', 7);

INSERT INTO projects (title, description, priority_level) VALUES ('Cloud Migration', 'Move legacy services to cloud', 1);
INSERT INTO projects (title, description, priority_level) VALUES ('Security Audit', 'Review system wide protocols', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Setup VPC', 'In Progress', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 3, 'Containerize Apps', 'Pending', 40);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Initial VPC setup completed');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Looks good, please proceed to next stage');

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE users ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);

INSERT INTO users (username, email, internal_rating, office_building_code) VALUES ('auditor_a', 'audit1@company.com', 5, 'B1');
INSERT INTO users (username, email, internal_rating, office_building_code) VALUES ('auditor_b', 'audit2@company.com', 6, 'B2');
INSERT INTO users (username, email, internal_rating, office_building_code) VALUES ('manager_a', 'mng1@company.com', 9, 'B3');

UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;
UPDATE projects SET version_tag = 'v2.1.0' WHERE project_id = 2;

UPDATE project_tasks SET priority_order = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_order = 2 WHERE task_id = 2;

UPDATE departments SET manager_name = 'Alice Smith' WHERE name = 'Engineering';
UPDATE departments SET manager_name = 'Bob Jones' WHERE name = 'Marketing';
UPDATE departments SET manager_name = 'Charlie Brown' WHERE name = 'Human Resources';

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN status TYPE VARCHAR(100);

-- Finalizing infrastructure state
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;