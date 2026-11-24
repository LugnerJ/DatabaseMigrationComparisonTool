DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(10),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    hours_allocated INTEGER DEFAULT 0,
    allocation_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 60000, 2, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-06-30', 'High', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (2, 'Social Media Campaign', '2024-02-01', '2024-04-01', 'Medium', 103);

INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, is_completed) VALUES (1, 1, 'Setup Servers', 'Provision cloud instances', 102, '2024-01-15', FALSE);
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, is_completed) VALUES (2, 2, 'Design Ads', 'Create visual assets', 103, '2024-02-20', FALSE);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 101, 'Ensure security groups are locked down.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 2, 103, 'Colors look good, proceed with production.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);

INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (1, 101, 40);
INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (1, 102, 120);
INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (2, 103, 80);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET priority = 'Urgent' WHERE project_name = 'Cloud Migration';
UPDATE departments SET contact_person = 'John Doe' WHERE dept_name = 'Engineering';

INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, is_completed) VALUES (3, 1, 'Unit Testing', 'Write tests for modules', 102, '2024-02-01', FALSE);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 3, 101, 'Focus on edge cases.');

ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';

INSERT INTO project_assignments (project_id, emp_id, hours_allocated) SELECT 2, 102, 20 WHERE EXISTS (SELECT 1 FROM employees WHERE emp_id = 102);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (4, 1, 102, 'Infrastructure ready.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5, 3, 102, 'Starting tests now.');

UPDATE projects SET budget_limit = 50000 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_limit = 20000 WHERE title = 'Social Media Campaign';

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);

INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (1, 1, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (2, 1, 102, 'Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (3, 2, 103, 'Designer');

UPDATE departments SET email_alias = 'eng@company.com' WHERE dept_name = 'Engineering';
UPDATE departments SET email_alias = 'mkt@company.com' WHERE dept_name = 'Marketing';
UPDATE departments SET email_alias = 'hr@company.com' WHERE dept_name = 'Human Resources';

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (6, 2, 103, 'First draft uploaded.');

ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);

INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (1, 101, 10);
INSERT INTO project_assignments (project_id, emp_id, hours_allocated) VALUES (2, 103, 50);

DELETE FROM task_comments WHERE comment_text IS NULL;
DELETE FROM employees WHERE status = 'Terminated';

UPDATE projects SET priority = 'Medium' WHERE end_date > '2024-05-01';

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (7, 1, 101, 'Final review needed.');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, is_completed) VALUES (4, 2, 'Final Report', 'Write summary of campaign', 103, '2024-03-30', FALSE);

ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE tasks RENAME COLUMN task_id TO id;

COMMIT;