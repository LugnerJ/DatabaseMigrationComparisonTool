DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'San Francisco');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane@company.com', 92000);
INSERT INTO projects (department_id, name, description, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem to cloud', 2);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Setup VPC', 'in_progress', 40);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'IAM Configuration', 'pending', 20);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'VPC peering setup underway');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Security Consultant');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Ross', 'bob@company.com', 60000);
INSERT INTO projects (department_id, name, description, priority) VALUES (2, 'Social Campaign', 'Launch Q4 ad campaign', 1);

UPDATE departments SET budget = 550000 WHERE name = 'Engineering';
UPDATE tasks SET status = 'completed' WHERE task_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'low';

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Wonder', 'alice@company.com', 95000);
INSERT INTO projects (department_id, name, description, priority) VALUES (1, 'Database Refactor', 'Optimize query performance', 3);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 3, 'Index optimization', 'pending', 15);
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Reviewing slow queries');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'DBA');

UPDATE tasks SET severity = 'high' WHERE status = 'in_progress';
UPDATE tasks SET severity = 'critical' WHERE title LIKE '%Database%';
UPDATE projects SET complexity_level = 5 WHERE name = 'Cloud Migration';

INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Chicago');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 55000);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 1, 'Support');

UPDATE projects SET end_date = '2024-12-31' WHERE name = 'Social Campaign';
UPDATE tasks SET due_date = '2024-11-01' WHERE task_id = 2;

GRANT SELECT, INSERT ON employees TO developer_user;
GRANT SELECT ON departments TO developer_user;

INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Completed index review');
UPDATE tasks SET status = 'completed' WHERE title = 'Index optimization';
UPDATE employees SET salary = 62000 WHERE last_name = 'Ross';

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;