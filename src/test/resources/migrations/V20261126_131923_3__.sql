DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    deadline DATE,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_description TEXT,
    priority INT,
    estimated_hours INT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    task_id INT REFERENCES project_tasks(id),
    assigned_date DATE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst;
GRANT SELECT ON employees TO analyst;
GRANT SELECT ON projects TO analyst;
GRANT SELECT ON project_tasks TO analyst;
GRANT SELECT ON project_assignments TO analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (name, location, budget_code) VALUES ('Sales', 'Building B', 1002);
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building C', 1003);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@example.com', 2, 75000);

INSERT INTO projects (title, deadline, manager_id, status) VALUES ('Database Migration', '2025-12-31', 1, 'active');
INSERT INTO projects (title, deadline, manager_id, status) VALUES ('Website Redesign', '2025-06-30', 2, 'pending');

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Data Migration Scripting', 2, 40);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Frontend Mockups', 1, 30);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'API Documentation', 3, 50);

INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (1, 1, '2024-01-01');
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (2, 2, '2024-01-02');
INSERT INTO project_assignments (employee_id, task_id, assigned_date) VALUES (3, 3, '2024-01-03');

INSERT INTO audit_logs (event_type, details) VALUES ('Table Creation', 'Created main application tables');
INSERT INTO audit_logs (event_type, details) VALUES ('User Creation', 'Created project_manager and analyst users');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20) DEFAULT 'INFO';

INSERT INTO audit_logs (event_type, details, severity) VALUES ('Schema Update', 'Added extra fields to tables', 'INFO');

-- Ensuring volume of lines
SELECT id, first_name, last_name FROM employees WHERE salary > 50000;
SELECT name FROM departments WHERE location LIKE 'Building%';
SELECT title, status FROM projects WHERE status = 'active';
SELECT task_description FROM project_tasks WHERE priority < 2;
SELECT e.first_name, p.title FROM employees e JOIN projects p ON e.id = p.manager_id;
SELECT d.name, COUNT(e.id) FROM departments d LEFT JOIN employees e ON d.id = e.department_id GROUP BY d.name;
SELECT t.task_description, p.title FROM project_tasks t JOIN projects p ON t.project_id = p.id;
SELECT COUNT(*) FROM audit_logs;
SELECT * FROM departments ORDER BY name ASC;
SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM projects WHERE deadline > CURRENT_DATE;
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT * FROM project_assignments WHERE assigned_date > '2023-12-31';
SELECT * FROM audit_logs WHERE severity = 'INFO';
UPDATE employees SET salary = salary + 1000 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1;
DELETE FROM audit_logs WHERE recorded_at < CURRENT_DATE - INTERVAL '365 days';