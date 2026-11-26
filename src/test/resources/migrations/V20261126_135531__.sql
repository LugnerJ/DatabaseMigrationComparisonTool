DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Engineer');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO tasks VALUES (9001, 5001, 102, 'Database Schema Setup', 1, '2023-06-01 17:00:00');
INSERT INTO task_comments VALUES (1, 9001, 101, 'Ensure indexes are optimized.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 5001, 102, 'Lead Developer', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percent INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (dept_id, dept_name, location, budget, created_at, phone_extension, floor_number) VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, '1003', 2);
INSERT INTO departments (dept_id, dept_name, location, budget, created_at, phone_extension, floor_number) VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, '1004', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name, active_status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2019-05-10', 70000, 'HR Manager', 'M', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title, middle_name, active_status) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-02-14', 75000, 'Sales Rep', 'L', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level, progress_percent) VALUES (5002, 'Social Media Campaign', '2023-06-01', '2023-09-01', 'Planning', 104, 2, 0);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, due_date, estimated_hours, actual_hours) VALUES (9002, 5002, 103, 'Draft Content Calendar', 2, '2023-06-15 12:00:00', 20, 5);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated, start_date, end_date) VALUES (2, 5002, 103, 'Content Strategist', 10, '2023-06-01', '2023-09-01');

ALTER TABLE employees ALTER COLUMN salary TYPE INTEGER;
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18,2);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(255);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(50);
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(200);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(100);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 5001 AND end_date < CURRENT_DATE;
UPDATE tasks SET priority = 3 WHERE priority = 1 AND due_date < CURRENT_DATE;
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
UPDATE employees SET active_status = FALSE WHERE hire_date < '2010-01-01';
UPDATE task_comments SET comment_text = 'Updated: ' || comment_text WHERE length(comment_text) < 10;
UPDATE project_assignments SET hours_allocated = hours_allocated + 5 WHERE project_id = 5002;
UPDATE tasks SET actual_hours = estimated_hours WHERE actual_hours IS NULL OR actual_hours < estimated_hours;
UPDATE projects SET progress_percent = 100 WHERE status = 'Completed';
UPDATE employees SET email = lower(first_name || '.' || last_name || '@company.com') WHERE email IS NULL;

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (2, 9002, 104, 'Need review by Monday.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (3, 9001, 102, 'Optimization complete.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (4, 9002, 103, 'Approved.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (5, 9001, 101, 'Good job.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (6, 9002, 104, 'Review session scheduled.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (7, 9001, 102, 'Waiting for QA.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (8, 9002, 103, 'QA passed.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (9, 9001, 101, 'Ready for deployment.', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at) VALUES (10, 9002, 104, 'Deploying tonight.', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD CONSTRAINT employees_salary_min CHECK (salary > 0);
ALTER TABLE projects ADD CONSTRAINT projects_progress_range CHECK (progress_percent >= 0 AND progress_percent <= 100);
ALTER TABLE tasks ADD CONSTRAINT tasks_priority_range CHECK (priority >= 1 AND priority <= 5);
ALTER TABLE project_assignments ADD CONSTRAINT assignment_hours_check CHECK (hours_allocated > 0);
ALTER TABLE departments ADD CONSTRAINT budget_check CHECK (budget >= 0);
ALTER TABLE tasks ADD CONSTRAINT tasks_estimated_hours_positive CHECK (estimated_hours >= 0);
ALTER TABLE projects ADD CONSTRAINT project_dates_check CHECK (end_date >= start_date);
ALTER TABLE employees ADD CONSTRAINT hire_date_check CHECK (hire_date <= CURRENT_DATE);
ALTER TABLE departments ADD CONSTRAINT floor_check CHECK (floor_number >= 0);
ALTER TABLE employees ADD CONSTRAINT email_check CHECK (email LIKE '%@%');