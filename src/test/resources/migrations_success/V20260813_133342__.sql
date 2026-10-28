DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, '2022-05-10', 85000);

INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Alpha Platform', 'Core system migration', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Beta Campaign', 'New market outreach', '2023-06-01', 2, 2);

INSERT INTO tasks (project_id, title, status, assigned_to, due_date) VALUES (1, 'Setup DB', 'Completed', 1, '2023-02-01');
INSERT INTO tasks (project_id, title, status, assigned_to, due_date) VALUES (1, 'Refactor API', 'In Progress', 3, '2023-09-01');
INSERT INTO tasks (project_id, title, status, assigned_to, due_date) VALUES (2, 'Design Assets', 'Pending', 2, '2023-10-01');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Database connection secured', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Working on documentation', 3);

INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 1, 'Backend Dev', 30);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 2, 'Campaign Lead', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_extension INTEGER;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

UPDATE employees SET phone_number = '555-0101', office_extension = 101 WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_extension = 102 WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_extension = 103 WHERE id = 3;
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE id = 2;
UPDATE tasks SET severity_level = 'High' WHERE id = 1;
UPDATE tasks SET severity_level = 'Medium' WHERE id = 2;
UPDATE tasks SET severity_level = 'Low' WHERE id = 3;
UPDATE departments SET department_head_id = 1 WHERE id = 1;
UPDATE departments SET department_head_id = 2 WHERE id = 2;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, operation) VALUES ('projects', 'INSERT');
INSERT INTO audit_log (table_name, operation) VALUES ('tasks', 'INSERT');

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT name, budget FROM departments WHERE budget > 200000;
SELECT first_name, last_name, salary FROM employees ORDER BY salary DESC;
SELECT title, status FROM tasks WHERE status = 'In Progress';
SELECT * FROM projects WHERE priority < 3;
SELECT t.title, e.first_name FROM tasks t JOIN employees e ON t.assigned_to = e.id;
SELECT d.name, e.last_name FROM departments d JOIN employees e ON d.department_head_id = e.id;
SELECT count(t.id), p.title FROM tasks t JOIN projects p ON t.project_id = p.id GROUP BY p.title;
SELECT sum(salary) FROM employees;
SELECT avg(salary) FROM employees;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;
SELECT DISTINCT location FROM departments;
SELECT * FROM employees WHERE hire_date > '2021-01-01';
SELECT * FROM tasks WHERE due_date < CURRENT_TIMESTAMP;
SELECT * FROM project_assignments WHERE hours_allocated > 25;
SELECT * FROM projects WHERE is_completed = FALSE;
SELECT * FROM departments WHERE name ILIKE 'Eng%';