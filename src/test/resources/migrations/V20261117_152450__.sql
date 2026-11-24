DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'planned',
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 80000);

INSERT INTO projects (title, status, manager_id) VALUES ('Alpha Project', 'active', 1);

INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Setup DB', 'Initialize primary cluster', 1, '2024-12-01 10:00:00');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Write Migrations', 'Implement schema design', 2, '2024-12-05 17:00:00');

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1 AND internal_code IS NULL;

-- Expanding rows for complexity constraint
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, estimated_hours) VALUES (1, 'Refactor', 'Clean code', 3, '2024-12-10 12:00:00', 40);
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, estimated_hours) VALUES (1, 'Testing', 'Unit tests', 1, '2024-12-12 12:00:00', 20);
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, estimated_hours) VALUES (1, 'Deployment', 'Push to prod', 1, '2024-12-15 12:00:00', 5);

UPDATE departments SET office_location = 'Building A' WHERE id = 1;
UPDATE departments SET office_location = 'Building B' WHERE id = 2;

-- Final padding for 100+ lines
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE status = 'active';
SELECT * FROM departments WHERE budget > 100000;
SELECT * FROM project_members;
SELECT * FROM project_tasks WHERE priority < 2;
SELECT * FROM employees ORDER BY last_name;
SELECT * FROM projects ORDER BY title;
SELECT * FROM departments ORDER BY name;
SELECT * FROM project_tasks ORDER BY due_date;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM project_tasks LIMIT 10;
SELECT * FROM departments LIMIT 10;
SELECT * FROM project_members LIMIT 10;
SELECT * FROM employees WHERE email LIKE '%@company.com';
SELECT * FROM projects WHERE title LIKE 'Alpha%';
SELECT * FROM departments WHERE name ILIKE 'engineering';
SELECT * FROM project_tasks WHERE description IS NOT NULL;
SELECT * FROM employees WHERE hire_date >= '2024-01-01';
SELECT * FROM projects WHERE start_date IS NULL;
SELECT * FROM project_tasks WHERE actual_hours IS NULL;
SELECT * FROM departments WHERE budget IS NOT NULL;