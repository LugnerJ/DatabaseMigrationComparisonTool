DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 92000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 70000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-06-10', 65000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Edward', 'Norton', 'edward@company.com', '2023-01-20', 75000.00);

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Beta', '2023-02-01', '2023-11-30', 2, 'Planning');
INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Gamma', '2023-03-01', '2024-03-01', 3, 'In Progress');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Database Design', 'Draft the initial schema', 1, '2023-02-15');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'API Implementation', 'Setup endpoints', 2, '2023-03-15');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Market Research', 'Analyze competitors', 1, '2023-04-01');

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'Initial thoughts on schema', 1);
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (2, 'API progress is good', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 2;
UPDATE tasks SET priority = 3 WHERE priority = 1;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Frank', 'Castle', 'frank@company.com', '2023-05-01', 95000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Grace', 'Hopper', 'grace@company.com', '2023-05-15', 98000.00);

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Delta', '2023-06-01', '2024-06-01', 6, 'Planning');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 6, 'Lead');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (3, 'Testing', 'Unit tests', 1, '2023-08-01');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (3, 'Documentation', 'Write guides', 2, '2023-09-01');

UPDATE departments SET budget = budget + 50000 WHERE id = 1;
UPDATE departments SET budget = budget - 20000 WHERE id = 2;

ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);

UPDATE projects SET priority_level = 'High' WHERE status = 'In Progress';
UPDATE projects SET priority_level = 'Low' WHERE status = 'Planning';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Hank', 'Pym', 'hank@company.com', '2023-06-20', 90000.00);

DELETE FROM task_comments WHERE id = 1;
DELETE FROM employees WHERE email = 'diana@company.com';

UPDATE employees SET salary = 100000 WHERE first_name = 'Alice';
UPDATE employees SET salary = 105000 WHERE first_name = 'Bob';

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Epsilon', '2023-07-01', '2024-07-01', 7, 'Planning');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (4, 'Setup', 'Infrastructure', 1, '2023-08-15');

ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);

UPDATE employees SET job_title = 'Engineer' WHERE department_id = 1;
UPDATE employees SET job_title = 'Manager' WHERE department_id = 2;
UPDATE employees SET job_title = 'Analyst' WHERE department_id = 5;

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (4, 'Setup ready', 6);

UPDATE tasks SET priority = 2 WHERE title = 'Setup';

ALTER TABLE projects ADD COLUMN priority_score INTEGER;

UPDATE projects SET priority_score = 10 WHERE status = 'In Progress';
UPDATE projects SET priority_score = 5 WHERE status = 'Planning';

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 7, 'Lead');

UPDATE employees SET salary = 110000 WHERE email = 'grace@company.com';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Ivy', 'Pepper', 'ivy@company.com', '2023-08-01', 72000.00);

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (3, 'Testing started', 6);

UPDATE projects SET priority_score = 8 WHERE name = 'Project Gamma';

UPDATE departments SET location = 'Building F' WHERE name = 'Research';

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;

UPDATE departments SET department_head_id = 6 WHERE name = 'Research';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jack', 'Torrance', 'jack@company.com', '2023-08-15', 80000.00);

UPDATE tasks SET due_date = '2023-12-01' WHERE id = 5;

UPDATE projects SET status = 'In Progress' WHERE name = 'Project Epsilon';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (5, 'Work in progress', 8);

UPDATE employees SET salary = 85000 WHERE email = 'jack@company.com';

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Zeta', '2023-09-01', '2024-09-01', 1, 'Planning');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (5, 'Initial Phase', 'Setup', 1, '2023-10-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-02' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-03' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'SAL-04' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'RES-05' WHERE name = 'Research';

UPDATE projects SET priority_score = 3 WHERE name = 'Project Zeta';

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 8, 'Contributor');

UPDATE employees SET salary = 82000 WHERE email = 'jack@company.com';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (6, 'Planning phase', 1);

UPDATE projects SET status = 'In Progress' WHERE name = 'Project Zeta';

UPDATE employees SET job_title = 'Developer' WHERE email = 'jack@company.com';

UPDATE projects SET priority_score = 9 WHERE name = 'Project Zeta';

ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;

UPDATE tasks SET completed_at = CURRENT_TIMESTAMP WHERE id = 3;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Kevin', 'Levin', 'kevin@company.com', '2023-09-15', 78000.00);

UPDATE projects SET budget_estimate = 50000 WHERE name = 'Project Alpha';

UPDATE departments SET budget = 600000 WHERE name = 'Engineering';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (4, 'Testing pass', 7);

UPDATE tasks SET completed_at = CURRENT_TIMESTAMP WHERE id = 4;

UPDATE projects SET status = 'Completed' WHERE name = 'Project Delta';

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Eta', '2023-10-01', '2024-10-01', 5, 'Planning');

UPDATE employees SET job_title = 'Sales Rep' WHERE email = 'kevin@company.com';

UPDATE projects SET priority_score = 4 WHERE name = 'Project Eta';

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (6, 9, 'Contributor');

UPDATE projects SET budget_estimate = 75000 WHERE name = 'Project Eta';

UPDATE tasks SET completed_at = CURRENT_TIMESTAMP WHERE id = 5;

UPDATE projects SET status = 'In Progress' WHERE name = 'Project Eta';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (6, 'Eta started', 5);

UPDATE employees SET salary = 80000 WHERE email = 'kevin@company.com';

UPDATE departments SET budget = 350000 WHERE name = 'Sales';

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (6, 'Research', 'Initial', 1, '2023-11-01');

ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;

UPDATE tasks SET assigned_to = 9 WHERE id = 7;

UPDATE projects SET priority_score = 6 WHERE name = 'Project Eta';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (7, 'Research ongoing', 9);

UPDATE employees SET job_title = 'Lead Sales' WHERE email = 'kevin@company.com';

UPDATE projects SET budget_estimate = 80000 WHERE name = 'Project Eta';

UPDATE departments SET budget = 360000 WHERE name = 'Sales';

UPDATE tasks SET completed_at = CURRENT_TIMESTAMP WHERE id = 7;

UPDATE projects SET status = 'Completed' WHERE name = 'Project Eta';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Laura', 'Palmer', 'laura@company.com', '2023-10-15', 85000.00);

UPDATE employees SET job_title = 'Analyst' WHERE email = 'laura@company.com';

UPDATE departments SET budget = 500000 WHERE name = 'Research';

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 10, 'Analyst');

UPDATE projects SET priority_score = 7 WHERE name = 'Project Gamma';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (6, 'Finalizing docs', 10);

UPDATE employees SET salary = 87000 WHERE email = 'laura@company.com';

UPDATE projects SET status = 'Completed' WHERE name = 'Project Gamma';

INSERT INTO projects (name, start_date, end_date, manager_id, status) VALUES ('Project Theta', '2023-11-01', '2024-11-01', 6, 'Planning');

UPDATE projects SET priority_score = 2 WHERE name = 'Project Theta';

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (7, 10, 'Lead');

UPDATE projects SET budget_estimate = 90000 WHERE name = 'Project Theta';

UPDATE departments SET budget = 550000 WHERE name = 'Research';

UPDATE employees SET job_title = 'Senior Analyst' WHERE email = 'laura@company.com';

UPDATE projects SET status = 'In Progress' WHERE name = 'Project Theta';

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (7, 'Planning', 'Scope', 1, '2023-12-01');

UPDATE tasks SET assigned_to = 10 WHERE id = 8;

UPDATE employees SET salary = 90000 WHERE email = 'laura@company.com';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (8, 'Theta planning', 10);

UPDATE projects SET priority_score = 8 WHERE name = 'Project Theta';

UPDATE tasks SET completed_at = CURRENT_TIMESTAMP WHERE id = 8;

UPDATE projects SET status = 'Completed' WHERE name = 'Project Theta';

UPDATE departments SET budget = 600000 WHERE name = 'Research';

UPDATE employees SET salary = 95000 WHERE email = 'laura@company.com';

UPDATE projects SET priority_score = 10 WHERE name = 'Project Theta';

INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (8, 'Project Theta finished', 6);

UPDATE employees SET job_title = 'Head Analyst' WHERE email = 'laura@company.com';

UPDATE departments SET budget = 650000 WHERE name = 'Research';

UPDATE projects SET budget_estimate = 100000 WHERE name = 'Project Theta';

UPDATE projects SET status = 'Closed' WHERE name = 'Project Theta'