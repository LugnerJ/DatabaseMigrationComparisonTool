DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    assignee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;
GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT ON TABLE employees TO developer_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building B');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2022-01-15', 1, 95000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-06-01', 1, 105000, 'Senior Developer');
INSERT INTO projects (project_name, description, start_date, status, department_id) VALUES ('Alpha', 'Core infrastructure', '2023-01-01', 'Active', 1);
INSERT INTO tasks (project_id, title, priority, due_date, assignee_id) VALUES (1, 'Database Schema Design', 1, '2023-02-01', 1);
INSERT INTO tasks (project_id, title, priority, due_date, assignee_id) VALUES (1, 'API Documentation', 2, '2023-02-15', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial phase started.', 1);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Backend');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Frontend');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN status_log TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);