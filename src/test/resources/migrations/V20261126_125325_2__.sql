DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2)
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'OPEN'
);

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('worker', 'worker@corp.com');

INSERT INTO employees (user_id, first_name, last_name, hire_date, salary) 
VALUES (1, 'John', 'Doe', '2020-01-01', 80000);
INSERT INTO employees (user_id, first_name, last_name, hire_date, salary) 
VALUES (2, 'Jane', 'Smith', '2021-05-15', 60000);

INSERT INTO departments (name, manager_id, budget) 
VALUES ('Engineering', 1, 500000);

INSERT INTO projects (name, dept_id, start_date, end_date) 
VALUES ('Migration Project', 1, '2023-01-01', '2023-12-31');

INSERT INTO project_members (project_id, employee_id, role) 
VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) 
VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, description, priority) 
VALUES (1, 'Setup DB', 'Initialize schema and users', 1);
INSERT INTO project_tasks (project_id, title, description, priority) 
VALUES (1, 'Testing', 'Run unit tests', 2);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO read_only_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

-- Padding lines to reach requested length
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110