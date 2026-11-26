DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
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

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated NUMERIC(10, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO users (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO users (username, email) VALUES ('jdoe', 'jdoe@company.com');
INSERT INTO users (username, email) VALUES ('asmith', 'asmith@company.com');

INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building B');
INSERT INTO departments (dept_name, location) VALUES ('HR', 'Building C');

INSERT INTO employees (user_id, first_name, last_name, hire_date, salary) VALUES (1, 'System', 'Admin', '2020-01-01', 90000.00);
INSERT INTO employees (user_id, first_name, last_name, hire_date, salary) VALUES (2, 'John', 'Doe', '2021-05-15', 75000.00);
INSERT INTO employees (user_id, first_name, last_name, hire_date, salary) VALUES (3, 'Alice', 'Smith', '2022-02-20', 82000.00);

INSERT INTO projects (project_name, start_date, end_date, budget, dept_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 500000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, budget, dept_id) VALUES ('Beta', '2023-06-01', '2024-06-01', 250000.00, 2);

INSERT INTO tasks (project_id, task_name, status, priority, due_date) VALUES (1, 'Setup DB', 'Completed', 1, '2023-02-01');
INSERT INTO tasks (project_id, task_name, status, priority, due_date) VALUES (1, 'API Design', 'In Progress', 2, '2023-03-01');
INSERT INTO tasks (project_id, task_name, status, priority, due_date) VALUES (2, 'Market Research', 'Pending', 3, '2023-07-01');

INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 2, 120.50);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 3, 150.00);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (2, 2, 80.00);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial database schema created.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Looks good.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);