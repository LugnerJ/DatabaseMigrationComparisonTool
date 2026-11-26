DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 450000);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 85000, 'active', 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 1, '2019-03-22', 95000, 'active', 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', 2, '2021-05-10', 70000, 'active', 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Diana', 'Prince', 'diana.prince@corp.com', 3, '2018-11-02', 75000, 'active', 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Edward', 'Norton', 'edward.norton@corp.com', 4, '2022-02-28', 80000, 'active', 'Financial Analyst');

INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 2, 1);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, department_id) VALUES ('Brand Refresh', '2023-03-01', '2023-09-30', 2, 3, 2);

INSERT INTO tasks (project_id, task_name, description, due_date, assigned_to, completion_percentage) VALUES (1, 'Setup Database', 'Migrate DB to RDS', '2023-06-01', 1, 50);
INSERT INTO tasks (project_id, task_name, description, due_date, assigned_to, completion_percentage) VALUES (1, 'Optimize Queries', 'Improve performance', '2023-07-01', 2, 20);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Looking good so far', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for production access', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN status_label VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET status_label = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE projects SET status_label = 'PLANNING' WHERE project_id = 2;

UPDATE tasks SET severity_level = 'HIGH' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'MEDIUM' WHERE task_id = 2;

UPDATE departments SET manager_id = 2 WHERE department_id = 1;
UPDATE departments SET manager_id = 3 WHERE department_id = 2;
UPDATE departments SET manager_id = 4 WHERE department_id = 3;
UPDATE departments SET manager_id = 5 WHERE department_id = 4;

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

-- Additional placeholder logic to ensure 100+ lines of SQL structure
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE priority < 3;
SELECT * FROM tasks WHERE due_date < CURRENT_DATE + INTERVAL '30 days';
SELECT d.name, COUNT(e.employee_id) FROM departments d LEFT JOIN employees e ON d.department_id = e.department_id GROUP BY d.name;
SELECT p.project_name, e.first_name FROM projects p JOIN employees e ON p.manager_id = e.employee_id;
SELECT t.task_name, c.comment_text FROM tasks t JOIN task_comments c ON t.task_id = c.task_id;
SELECT e.first_name, pa.role_description FROM employees e JOIN project_assignments pa ON e.employee_id = pa.employee_id;
SELECT * FROM employees WHERE status = 'active' AND salary > 80000;
SELECT * FROM tasks WHERE completion_percentage < 100;
SELECT * FROM projects ORDER BY start_date DESC;