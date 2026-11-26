DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    bio TEXT
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    founded_year INTEGER,
    tax_id VARCHAR(50) UNIQUE
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('regular_user', 'user@example.com');

INSERT INTO companies (company_name, industry) VALUES ('Tech Corp', 'Software');
INSERT INTO company_departments (company_id, department_name, budget) VALUES (1, 'R&D', 500000.00);
INSERT INTO projects (department_id, project_name, status) VALUES (1, 'Cloud Migration', 'In Progress');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Refactor Database', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Update Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Perform Security Audit', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Configure CI/CD', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Fix Login Latency', 1);

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_dept_name ON company_departments(department_name);

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Primary administrator');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'John', 'Doe', 'Frontend Developer');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';

INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Project Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Developer');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE company_departments SET budget = budget + 10000 WHERE department_name = 'R&D';

INSERT INTO project_tasks (project_id, task_name, priority) 
SELECT project_id, 'Generic Task ' || generate_series(1, 20), 5 
FROM projects WHERE project_name = 'Cloud Migration';

INSERT INTO companies (company_name, industry) VALUES ('Hardware Solutions', 'Electronics');
INSERT INTO company_departments (company_id, department_name, budget) VALUES (2, 'Supply Chain', 200000.00);

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

DELETE FROM project_tasks WHERE task_name LIKE 'Generic Task 1%';

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);

INSERT INTO users (username, email) VALUES ('temp_user', 'temp@example.com');
DELETE FROM users WHERE username = 'temp_user';

COMMIT;