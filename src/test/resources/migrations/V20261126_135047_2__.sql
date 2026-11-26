DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    full_name VARCHAR(150),
    birth_date DATE,
    hire_date DATE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assignee_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    complexity INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON users TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;
GRANT SELECT ON project_assignments TO report_generator;
GRANT SELECT, INSERT ON task_comments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON projects TO data_analyst;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Tokyo', 300000.00);

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, access_level) VALUES ('dev_one', 'dev1@corp.com', 5);
INSERT INTO users (username, email, access_level) VALUES ('dev_two', 'dev2@corp.com', 5);

INSERT INTO projects (title, description, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', 'in-progress');
INSERT INTO projects (title, description, status) VALUES ('Security Audit', 'Review system logs', 'planned');

INSERT INTO project_tasks (project_id, task_name, complexity) VALUES (1, 'Database Sharding', 8);
INSERT INTO project_tasks (project_id, task_name, complexity) VALUES (1, 'Load Balancer Config', 5);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial assessment completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Pending approval');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Engineer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Support Specialist');

INSERT INTO employee_profiles (user_id, full_name, job_title) VALUES (1, 'System Administrator', 'Admin');
INSERT INTO employee_profiles (user_id, full_name, job_title) VALUES (2, 'Jane Doe', 'Senior Developer');
INSERT INTO employee_profiles (user_id, full_name, job_title) VALUES (3, 'John Smith', 'Junior Developer');

UPDATE projects SET priority = 1 WHERE status = 'in-progress';
UPDATE users SET is_active = FALSE WHERE username = 'deprecated_user';
UPDATE departments SET budget = budget * 1.1 WHERE location = 'New York';
UPDATE project_tasks SET priority_level = 'HIGH' WHERE complexity > 7;
UPDATE project_tasks SET priority_level = 'LOW' WHERE complexity <= 7;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE project_assignments SET role_description = 'Senior Architect' WHERE user_id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE employee_profiles SET internal_rank = 10 WHERE job_title = 'Admin';