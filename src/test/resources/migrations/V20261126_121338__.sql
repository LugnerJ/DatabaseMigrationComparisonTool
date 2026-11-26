DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100),
    severity VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    workload_percent INTEGER,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 400000);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building E', 750000);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 80000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob.j@example.com', '2019-06-10', 60000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Brown', 'alice.b@example.com', '2022-11-01', 70000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', '2023-02-15', 65000, 4);

INSERT INTO projects (title, start_date, end_date, budget_allocated, manager_id) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 100000, 1);
INSERT INTO projects (title, start_date, end_date, budget_allocated, manager_id) VALUES ('Mobile App Redesign', '2024-05-01', '2025-05-01', 200000, 2);

INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (1, 'Setup VPC', 1, '2024-02-01 17:00:00', 1);
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (1, 'Configure Database', 2, '2024-03-01 17:00:00', 2);
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (2, 'Design UX', 1, '2024-06-01 17:00:00', 4);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on VPC');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Dependencies updated');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planning';
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE departments SET contact_person = 'Manager A' WHERE dept_id = 1;
UPDATE departments SET contact_person = 'Manager B' WHERE dept_id = 2;
UPDATE departments SET contact_person = 'Manager C' WHERE dept_id = 3;
UPDATE departments SET contact_person = 'Manager D' WHERE dept_id = 4;
UPDATE departments SET contact_person = 'Manager E' WHERE dept_id = 5;

INSERT INTO audit_logs (event_name, actor_name, severity) VALUES ('Init Migration', 'admin', 'info');
INSERT INTO audit_logs (event_name, actor_name, severity) VALUES ('Table Creation', 'admin', 'info');
INSERT INTO audit_logs (event_name, actor_name, severity) VALUES ('User Provisioning', 'admin', 'high');
INSERT INTO audit_logs (event_name, actor_name, severity) VALUES ('Data Import', 'admin', 'info');
INSERT INTO audit_logs (event_name, actor_name, severity) VALUES ('Permission Assignment', 'admin', 'high');