DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000, TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, active) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO tasks (task_id, project_id, task_name, description, status, due_date, assigned_to) VALUES (1001, 500, 'Setup VPC', 'Configure network settings for production environment', 'IN_PROGRESS', '2023-05-01', 102);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1001, 'Initial phase completed.', 102);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1001, 'Good work, proceed to subnets.', 101);
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (500, 101, 'Project Manager');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (500, 102, 'Lead Developer');

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);

UPDATE departments SET description_text = 'Handles software development' WHERE dept_id = 1;
UPDATE projects SET progress_percentage = 45 WHERE project_id = 500;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE task_comments SET importance_level = 'HIGH' WHERE comment_id = 1;

DELETE FROM task_comments WHERE comment_id = 2;

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM tasks WHERE status = 'IN_PROGRESS';
SELECT * FROM departments WHERE budget > 200000;