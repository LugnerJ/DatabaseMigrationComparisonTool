DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT,
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    budget_allocated INT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    joined_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id INT PRIMARY KEY,
    project_id INT,
    title VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT, UPDATE ON project_tasks TO developer;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_to INT;

INSERT INTO departments (id, name, budget, manager_id) VALUES (1, 'Engineering', 500000, 101);
INSERT INTO departments (id, name, budget, manager_id) VALUES (2, 'Marketing', 250000, 102);
INSERT INTO departments (id, name, budget, manager_id) VALUES (3, 'HR', 100000, 103);
INSERT INTO departments (id, name, budget, manager_id) VALUES (4, 'Sales', 300000, 104);
INSERT INTO departments (id, name, budget, manager_id) VALUES (5, 'Operations', 400000, 105);

INSERT INTO employees (id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000);
INSERT INTO employees (id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'David', 'Davis', 'david@company.com', 4, '2022-06-10', 80000);
INSERT INTO employees (id, first_name, last_name, email, department_id, hire_date, salary) VALUES (5, 'Eve', 'Evans', 'eve@company.com', 5, '2020-09-30', 95000);

INSERT INTO projects (id, name, description, start_date, end_date, priority, budget_allocated, status) VALUES (1, 'Cloud Migration', 'Migrate legacy infrastructure', '2023-01-01', '2023-12-31', 1, 100000, 'In Progress');
INSERT INTO projects (id, name, description, start_date, end_date, priority, budget_allocated, status) VALUES (2, 'UI Revamp', 'Redesign user dashboard', '2023-02-01', '2023-06-01', 2, 50000, 'Planned');
INSERT INTO projects (id, name, description, start_date, end_date, priority, budget_allocated, status) VALUES (3, 'API Integration', 'Integrate third-party APIs', '2023-03-01', '2023-09-01', 1, 75000, 'In Progress');
INSERT INTO projects (id, name, description, start_date, end_date, priority, budget_allocated, status) VALUES (4, 'Training Program', 'New staff onboarding', '2023-04-01', '2023-05-01', 3, 20000, 'Completed');
INSERT INTO projects (id, name, description, start_date, end_date, priority, budget_allocated, status) VALUES (5, 'Data Cleanup', 'Normalize database records', '2023-05-01', '2023-08-01', 2, 30000, 'In Progress');

INSERT INTO project_tasks (id, project_id, title, estimated_hours, actual_hours, is_completed, created_at) VALUES (1, 1, 'Architecture Design', 40, 35, TRUE, '2023-01-05');
INSERT INTO project_tasks (id, project_id, title, estimated_hours, actual_hours, is_completed, created_at) VALUES (2, 1, 'Infrastructure Setup', 80, 0, FALSE, '2023-01-20');
INSERT INTO project_tasks (id, project_id, title, estimated_hours, actual_hours, is_completed, created_at) VALUES (3, 2, 'Wireframing', 20, 20, TRUE, '2023-02-10');
INSERT INTO project_tasks (id, project_id, title, estimated_hours, actual_hours, is_completed, created_at) VALUES (4, 3, 'Security Audit', 30, 10, FALSE, '2023-03-15');
INSERT INTO project_tasks (id, project_id, title, estimated_hours, actual_hours, is_completed, created_at) VALUES (5, 5, 'Duplicate Removal', 50, 25, FALSE, '2023-05-10');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Planned' AND start_date < '2023-03-01';
UPDATE project_tasks SET actual_hours = actual_hours + 5 WHERE is_completed = FALSE AND project_id = 1;
UPDATE departments SET budget = budget + 5000 WHERE name = 'Marketing';
UPDATE employees SET email = 'alice.new@company.com' WHERE id = 1;

ALTER TABLE employees RENAME COLUMN phone_number TO contact_no;
ALTER TABLE projects RENAME COLUMN budget_allocated TO max_budget;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_tasks RENAME COLUMN created_at TO task_date;
ALTER TABLE project_members RENAME TO staff_assignment;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM staff_assignment;
SELECT * FROM project_tasks;