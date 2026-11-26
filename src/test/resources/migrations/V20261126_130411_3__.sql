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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 92000.00);
INSERT INTO projects (title, description, start_date, priority) VALUES ('Migration Alpha', 'Core system transition', '2023-10-01', 1);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 20);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Migration Scripting', 40);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Pending review for the indexes.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Database Administrator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER REFERENCES employees(employee_id);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE tasks SET status = 'in_progress' WHERE title LIKE 'Database%';
UPDATE projects SET category = 'Infrastructure' WHERE title = 'Migration Alpha';

SELECT * FROM employees WHERE salary > 80000;
SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.department_id = d.department_id;
SELECT t.title, p.title AS project_name FROM tasks t JOIN projects p ON t.project_id = p.project_id WHERE t.estimated_hours > 30;

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.white@example.com', 2, 72000.00);
INSERT INTO projects (title, description, start_date, priority) VALUES ('Campaign Beta', 'Winter sales drive', '2023-11-15', 2);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Ad Creative Design', 15);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'Market Research', 25);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Creative Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Researcher');

ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'unverified';
UPDATE tasks SET verification_status = 'verified' WHERE estimated_hours < 20;

INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 3, 'Designing initial mockups.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (4, 4, 'Gathering competitors data.');

SELECT count(*) FROM employees;
SELECT sum(budget) FROM departments;
SELECT avg(salary) FROM employees WHERE department_id = 1;

ALTER TABLE employees ADD COLUMN full_name_cached VARCHAR(255);
UPDATE employees SET full_name_cached = first_name || ' ' || last_name;

SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM tasks WHERE due_date IS NULL;
SELECT DISTINCT role FROM project_assignments;

UPDATE projects SET priority = priority + 1 WHERE start_date > '2023-10-31';

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 1, 65000.00);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 5, 'Junior Developer');

ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Unknown';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'new';

DELETE FROM task_comments WHERE comment_text = 'Initial setup completed.';
UPDATE task_comments SET comment_text = 'Updated notes.' WHERE comment_text = 'Pending review for the indexes.';

SELECT * FROM employees LIMIT 10 OFFSET 0;
SELECT * FROM projects WHERE title ILIKE 'migration%';
SELECT * FROM tasks WHERE status IN ('new', 'in_progress', 'completed');

INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000.00);

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;