DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    client_name VARCHAR(100),
    estimated_hours INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(30),
    difficulty_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by_emp_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Active', 'ENG01', 101);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000, 1, TRUE, 'Manager', '555-0101', '123 Main St', '1985-05-20');
INSERT INTO projects VALUES (10, 'Migration X', '2023-01-01', '2023-12-31', 1, 1, 'Client A', 1000, 50, FALSE);
INSERT INTO tasks VALUES (1001, 10, 'Database Setup', 'Initialize schemas', 101, '2023-02-01', 'In Progress', 5, 101);
INSERT INTO task_comments VALUES (500, 1001, 'Starting schema migration', 101, CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments VALUES (1, 10, 101, 'Lead Developer', '2023-01-01', 75.00);

UPDATE employees SET salary = 90000 WHERE emp_id = 101;
UPDATE projects SET progress_percentage = 60 WHERE project_id = 10;
UPDATE tasks SET status = 'Completed' WHERE task_id = 1001;
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 500;
UPDATE project_assignments SET hourly_rate = 80.00 WHERE assignment_id = 1;

DELETE FROM task_comments WHERE comment_id = 999;
DELETE FROM project_assignments WHERE assignment_id = 999;
DELETE FROM tasks WHERE task_id = 999;
DELETE FROM projects WHERE project_id = 999;
DELETE FROM employees WHERE emp_id = 999;
DELETE FROM departments WHERE dept_id = 999;

INSERT INTO departments (dept_id, dept_name) VALUES (2, 'HR');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2021-02-01');
INSERT INTO projects (project_id, project_name) VALUES (11, 'Onboarding');
INSERT INTO tasks (task_id, title) VALUES (1002, 'Review policies');
INSERT INTO task_comments (comment_id, task_id) VALUES (501, 1002);
INSERT INTO project_assignments (assignment_id, project_id) VALUES (2, 11);

UPDATE departments SET location = 'Building B' WHERE dept_id = 2;
UPDATE employees SET job_title = 'HR Specialist' WHERE emp_id = 102;
UPDATE projects SET client_name = 'Internal' WHERE project_id = 11;
UPDATE tasks SET difficulty_level = 2 WHERE task_id = 1002;
UPDATE task_comments SET comment_text = 'Policy review scheduled' WHERE comment_id = 501;
UPDATE project_assignments SET role_description = 'Coordinator' WHERE assignment_id = 2;

DELETE FROM task_comments WHERE comment_id = 998;
DELETE FROM project_assignments WHERE assignment_id = 998;
DELETE FROM tasks WHERE task_id = 998;
DELETE FROM projects WHERE project_id = 998;
DELETE FROM employees WHERE emp_id = 998;
DELETE FROM departments WHERE dept_id = 998;

INSERT INTO departments (dept_id, dept_name) VALUES (3, 'Marketing');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date) VALUES (103, 'Bob', 'Brown', 'bbrown@example.com', '2022-03-01');
INSERT INTO projects (project_id, project_name) VALUES (12, 'Campaign Alpha');
INSERT INTO tasks (task_id, title) VALUES (1003, 'Social Media Post');
INSERT INTO task_comments (comment_id, task_id) VALUES (502, 1003);
INSERT INTO project_assignments (assignment_id, project_id) VALUES (3, 12);

UPDATE departments SET budget = 200000 WHERE dept_id = 3;
UPDATE employees SET salary = 60000 WHERE emp_id = 103;
UPDATE projects SET estimated_hours = 200 WHERE project_id = 12;
UPDATE tasks SET status = 'Pending' WHERE task_id = 1003;
UPDATE task_comments SET author_id = 103 WHERE comment_id = 502;
UPDATE project_assignments SET emp_id = 103 WHERE assignment_id = 3;

DELETE FROM task_comments WHERE comment_id = 997;
DELETE FROM project_assignments WHERE assignment_id = 997;
DELETE FROM tasks WHERE task_id = 997;
DELETE FROM projects WHERE project_id = 997;
DELETE FROM employees WHERE emp_id = 997;
DELETE FROM departments WHERE dept_id = 997;

GRANT manager_role TO dev_user;