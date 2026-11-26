DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    assigned_employee_id INTEGER REFERENCES employees(id)
);

CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assignment_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT INSERT, UPDATE ON tasks, task_logs TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_role TO junior_dev_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('David', 'Davis', 'david@company.com', 2, '2022-05-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Eve', 'Evans', 'eve@company.com', 3, '2023-02-12');

INSERT INTO projects (title, start_date, deadline, department_id) VALUES ('Alpha Project', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (title, start_date, deadline, department_id) VALUES ('Beta Campaign', '2023-06-01', '2023-12-31', 2);
INSERT INTO projects (title, start_date, deadline, department_id) VALUES ('Gamma System', '2023-09-01', '2024-09-01', 1);

INSERT INTO tasks (project_id, title, priority, status, assigned_employee_id) VALUES (1, 'Design DB', 1, 'Open', 1);
INSERT INTO tasks (project_id, title, priority, status, assigned_employee_id) VALUES (1, 'Develop API', 2, 'InProgress', 2);
INSERT INTO tasks (project_id, title, priority, status, assigned_employee_id) VALUES (2, 'Market Research', 1, 'Open', 3);
INSERT INTO tasks (project_id, title, priority, status, assigned_employee_id) VALUES (2, 'Ad Campaign', 2, 'Open', 4);
INSERT INTO tasks (project_id, title, priority, status, assigned_employee_id) VALUES (3, 'Architecture Review', 1, 'Open', 1);

INSERT INTO task_logs (task_id, log_entry) VALUES (1, 'Started research phase.');
INSERT INTO task_logs (task_id, log_entry) VALUES (1, 'Completed schema design.');
INSERT INTO task_logs (task_id, log_entry) VALUES (2, 'Setup boilerplate code.');
INSERT INTO task_logs (task_id, log_entry) VALUES (3, 'Initial meeting completed.');
INSERT INTO task_logs (task_id, log_entry) VALUES (5, 'Reviewing diagrams.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_logs ADD COLUMN author_id INTEGER;

UPDATE employees SET phone_number = '555-0101', office_room = '101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_room = '102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_room = '201' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_room = '202' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105', office_room = '301' WHERE id = 5;

UPDATE projects SET status = 'Completed' WHERE id = 2;

UPDATE departments SET internal_code = 'ENG01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE id = 3;
UPDATE departments SET internal_code = 'SAL01' WHERE id = 4;
UPDATE departments SET internal_code = 'SUP01' WHERE id = 5;

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 'Lead Dev', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 2, 'Support Dev', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (2, 3, 'Manager', '2023-06-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (3, 1, 'Architect', '2023-09-01');

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks WHERE priority = 1;
SELECT count(*) FROM employees;
SELECT sum(budget) FROM departments;