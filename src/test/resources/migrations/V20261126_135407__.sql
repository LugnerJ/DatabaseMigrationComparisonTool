DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    assigned_on DATE DEFAULT CURRENT_DATE
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 75000, 'Developer');
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Alpha Project', 'Core infrastructure migration', '2023-01-01', '2023-12-31', 'active', 1);
INSERT INTO project_tasks (project_id, title, details, priority, deadline, completed) VALUES (1, 'Database Schema Setup', 'Define tables and relationships', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, details, priority, deadline, completed) VALUES (1, 'API Implementation', 'Create REST endpoints', 2, '2023-03-01', FALSE);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 80);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
UPDATE departments SET office_location = 'Building A' WHERE code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE code = 'MKT';
UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Senior Developer';
UPDATE projects SET progress_percentage = 50 WHERE status = 'active';
DELETE FROM project_assignments WHERE hours_allocated < 5;
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 3, '2022-06-01', 60000, 'HR Coordinator');
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('HR Portal', 'New employee benefits system', '2023-06-01', '2023-12-01', 'planned', 1);
INSERT INTO project_tasks (project_id, title, details, priority, deadline, completed) VALUES (2, 'Design Phase', 'UI/UX mockups', 1, '2023-07-01', FALSE);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (3, 3, 20);
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'HR Liaison');
UPDATE projects SET status = 'completed' WHERE title = 'Alpha Project';
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 10;
CREATE TABLE logs (id SERIAL PRIMARY KEY, event_info TEXT, event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO logs (event_info) VALUES ('Migration initialized');
INSERT INTO logs (event_info) VALUES ('Tables created');
INSERT INTO logs (event_info) VALUES ('Users created');
INSERT INTO logs (event_info) VALUES ('Data seeded');
INSERT INTO logs (event_info) VALUES ('Permissions granted');
INSERT INTO logs (event_info) VALUES ('Schema updates finished');