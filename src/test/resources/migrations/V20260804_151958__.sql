DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by VARCHAR(50),
    description TEXT,
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000, 'San Francisco');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@example.com', 95000, 'Lead Dev');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@example.com', 85000, 'Dev');
INSERT INTO projects (project_id, name, start_date, manager_id, status) VALUES (5001, 'Cloud Migration', '2023-01-01', 101, 'Active');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (9001, 5001, 102, 'Setup VPC', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (9002, 5001, 101, 'DB Schema', 2);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (5001, 101, 'Manager', 40);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (5001, 102, 'Developer', 40);
INSERT INTO task_logs (task_id, changed_by, description) VALUES (9001, 'admin', 'Task initialized');
INSERT INTO task_logs (task_id, changed_by, description) VALUES (9002, 'admin', 'Task initialized');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Dev';
UPDATE projects SET status = 'Completed' WHERE start_date < '2023-06-01';
DELETE FROM task_logs WHERE log_date < '2022-01-01';
CREATE TABLE audit_trail (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO audit_trail (table_name, action) VALUES ('employees', 'update');
INSERT INTO audit_trail (table_name, action) VALUES ('projects', 'update');
INSERT INTO audit_trail (table_name, action) VALUES ('tasks', 'insert');
COMMIT;