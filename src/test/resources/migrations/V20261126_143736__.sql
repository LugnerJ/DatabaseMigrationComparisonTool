DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES employees(emp_id),
    change_description TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_history TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON tasks TO employee_role;
GRANT SELECT, INSERT ON task_comments TO employee_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

INSERT INTO departments (dept_id, name, budget, location, description) VALUES (1, 'Engineering', 500000, 'Building A', 'Software Development');
INSERT INTO departments (dept_id, name, budget, location, description) VALUES (2, 'HR', 100000, 'Building B', 'Human Resources');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 1, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 1, 'Manager');
INSERT INTO projects (proj_id, title, status, budget_allocated, manager_id) VALUES (101, 'Cloud Migration', 'IN_PROGRESS', 50000, 2);
INSERT INTO tasks (task_id, proj_id, assigned_to, title, priority, estimation_hours) VALUES (1, 101, 1, 'Database Schema', 1, 40);
INSERT INTO tasks (task_id, proj_id, assigned_to, title, priority, estimation_hours) VALUES (2, 101, 1, 'API Design', 2, 20);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 1, 'Started working on migration');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO task_history (history_id, task_id, changed_by, change_description) VALUES (1, 1, 1, 'Initial creation of task');

UPDATE employees SET salary = 95000 WHERE emp_id = 1;
UPDATE employees SET salary = 120000 WHERE emp_id = 2;
UPDATE projects SET status = 'COMPLETED' WHERE proj_id = 101;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE departments SET budget = 550000 WHERE dept_id = 1;
UPDATE projects SET priority_level = 1 WHERE proj_id = 101;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE tasks SET priority = 1 WHERE task_id = 2;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
UPDATE departments SET contact_email = 'engineering@corp.com' WHERE dept_id = 1;