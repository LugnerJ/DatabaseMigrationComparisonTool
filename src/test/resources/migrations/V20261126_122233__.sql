DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(150),
    budget_code INTEGER
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade SMALLINT,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline_date DATE,
    priority_level SMALLINT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    status_code VARCHAR(20),
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_name, office_location, budget_code, internal_code) VALUES ('Engineering', 'Building A', 1001, 'ENG-01');
INSERT INTO departments (dept_name, office_location, budget_code, internal_code) VALUES ('Marketing', 'Building B', 1002, 'MKT-01');

INSERT INTO users (username, email, phone_number) VALUES ('admin_user', 'admin@corp.com', '555-0101');
INSERT INTO users (username, email, phone_number) VALUES ('analyst_user', 'analyst@corp.com', '555-0102');

INSERT INTO projects (project_name, start_date, deadline_date, priority_level, client_reference) VALUES ('Migration Project', '2023-01-01', '2024-12-31', 1, 'CLI-99');

INSERT INTO project_tasks (project_id, assigned_to, task_description, status_code, estimated_hours, priority_weight) VALUES (1, 1, 'Initial Database Setup', 'COMPLETED', 40.5, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_description, status_code, estimated_hours, priority_weight) VALUES (1, 2, 'Data Analysis Report', 'IN_PROGRESS', 25.0, 5);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Setup complete and verified.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Started reviewing the dataset.', 2);

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Data Analyst');

INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade, bio) VALUES (1, 1, '2020-05-15', 5, 'Senior Systems Architect with 10 years experience.');
INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade, bio) VALUES (2, 2, '2022-03-10', 3, 'Specialized in SQL and Python data structures.');