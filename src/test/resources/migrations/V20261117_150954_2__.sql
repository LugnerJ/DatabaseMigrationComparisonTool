DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INT REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00, '2023-01-15');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00, '2022-11-20');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Cloud Migration', 500000.00, '2024-01-01', 'Active');
INSERT INTO tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Setup VPC', 1, 1);
INSERT INTO tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Deploy Database', 2, 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'VPC configuration started', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for security approval', 2);
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'DBA');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN joined_at DATE;
UPDATE departments SET location = 'New York' WHERE dept_code = 'ENG';
UPDATE departments SET location = 'San Francisco' WHERE dept_code = 'MKT';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE projects SET description = 'Moving legacy apps to cloud infrastructure' WHERE project_id = 1;
UPDATE project_assignments SET joined_at = '2024-01-02' WHERE assignment_id = 1;
UPDATE project_assignments SET joined_at = '2024-01-03' WHERE assignment_id = 2;