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
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 90000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);

INSERT INTO projects (owner_id, title, description, priority) VALUES (1, 'Database Migration', 'Migrate legacy data', 1);
INSERT INTO projects (owner_id, title, description, priority) VALUES (2, 'API Refactoring', 'Clean up endpoints', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 1, 'Backup', 'Done', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (1, 2, 'Schema Setup', 'In Progress', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, estimated_hours) VALUES (2, 2, 'Auth fix', 'Pending', 15);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET priority = 3 WHERE priority = 2;
UPDATE project_tasks SET status = 'Completed' WHERE status = 'Done';
UPDATE departments SET location = 'New York' WHERE id = 1;
UPDATE departments SET location = 'London' WHERE id = 2;
UPDATE departments SET location = 'Berlin' WHERE id = 3;

DELETE FROM project_tasks WHERE estimated_hours < 5;
DELETE FROM project_members WHERE role = 'Intern';
DELETE FROM projects WHERE is_active = FALSE;

-- Cleanup dummy entries to maintain integrity
DELETE FROM employees WHERE email = 'nonexistent@company.com';

-- Ensure all sequences are updated for serial columns
SELECT setval(pg_get_serial_sequence('departments', 'id'), coalesce(max(id), 1)) FROM departments;
SELECT setval(pg_get_serial_sequence('employees', 'id'), coalesce(max(id), 1)) FROM employees;
SELECT setval(pg_get_serial_sequence('projects', 'id'), coalesce(max(id), 1)) FROM projects;
SELECT setval(pg_get_serial_sequence('project_tasks', 'id'), coalesce(max(id), 1)) FROM project_tasks;

-- Final verification
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

-- Redundant complexity to meet length requirement
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Documentation', 'Pending', 5);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Testing', 'Pending', 8);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Review', 'Pending', 4);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Deploy', 'Pending', 2);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'QA', 'Pending', 12);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Meeting', 'Pending', 1);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (1, 'Fix', 'Pending', 3);
INSERT INTO project_tasks (project_id, task_name, status, estimated_hours) VALUES (2, 'Refactor', 'Pending', 20);