DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_manager;
GRANT developer_role TO junior_dev;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building B', 200000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Davis', 'david@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Evans', 'eve@company.com', 4, 80000);

INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Beta', '2023-06-01', '2024-06-01', 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, priority, status) VALUES ('Gamma', '2023-09-01', '2024-09-01', 3, 'On Hold');

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup Database', 'Install PostgreSQL 16', 1, '2023-02-01', 10);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Write Schema', 'Define all tables', 2, '2023-02-15', 20);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (2, 'Design UI', 'Create wireframes', 5, '2023-07-01', 40);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Database installation completed.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Schema migration started.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 5, 'Wireframes are ready for review.');

INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employee Alice Smith');
INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Added project Alpha');
INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('tasks', 'INSERT', 'admin', 'Added task Setup Database');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Junior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 5, 'UI Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET manager_id = 1 WHERE project_name = 'Alpha';
UPDATE projects SET manager_id = 1 WHERE project_name = 'Beta';
UPDATE projects SET manager_id = 2 WHERE project_name = 'Gamma';

UPDATE tasks SET severity_level = 'High' WHERE estimated_hours > 15;
UPDATE tasks SET severity_level = 'Low' WHERE estimated_hours <= 15;

UPDATE departments SET internal_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR' WHERE name = 'HR';
UPDATE departments SET internal_code = 'SAL' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'MKT' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'FIN' WHERE name = 'Finance';

UPDATE task_comments SET is_flagged = FALSE WHERE comment_id > 0;

INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('employees', 'UPDATE', 'admin', 'Updated contact info');
INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('projects', 'UPDATE', 'admin', 'Assigned project manager');
INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('tasks', 'UPDATE', 'admin', 'Set severity levels');
INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('departments', 'UPDATE', 'admin', 'Added internal codes');
INSERT INTO audit_logs (table_name, action, changed_by, details) VALUES ('task_comments', 'UPDATE', 'admin', 'Initialized flags');

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE audit_logs;
VACUUM ANALYZE project_assignments;

SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM audit_logs;
SELECT count(*) FROM project_assignments;

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE status = 'Active';
SELECT * FROM tasks WHERE due_date > '2023-03-01';
SELECT * FROM audit_logs ORDER BY change_timestamp DESC;
SELECT * FROM departments WHERE budget > 200000;

EXPLAIN SELECT * FROM employees JOIN departments ON employees.department_id = departments.department_id;
EXPLAIN SELECT * FROM tasks JOIN projects ON tasks.project_id = projects.project_id;
EXPLAIN SELECT * FROM task_comments JOIN employees ON task_comments.author_id = employees.employee_id;

SELECT SUM(budget) FROM departments;
SELECT AVG(salary) FROM employees;
SELECT MAX(estimated_hours) FROM tasks;
SELECT MIN(start_date) FROM projects;
SELECT COUNT(comment_id) FROM task_comments;

SELECT * FROM employees WHERE first_name LIKE 'A%';
SELECT * FROM projects WHERE project_name ILIKE '%alpha%';
SELECT * FROM departments WHERE location LIKE 'Building%';
SELECT * FROM tasks WHERE title ILIKE '%database%';
SELECT * FROM task_comments WHERE comment_body ILIKE '%completed%';

SELECT * FROM employees ORDER BY last_name ASC;
SELECT * FROM projects ORDER BY priority DESC;
SELECT * FROM tasks ORDER BY due_date ASC;
SELECT * FROM audit_logs ORDER BY log_id DESC;
SELECT * FROM project_assignments ORDER BY assigned_at DESC;