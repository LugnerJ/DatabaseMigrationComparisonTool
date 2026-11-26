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
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    deadline DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON employees TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Bob', 'Johnson', 'bob@company.com', 2, '2021-03-22', 70000);
INSERT INTO projects (title, description, deadline, manager_id, priority) 
VALUES ('Cloud Migration', 'Migrate on-premise servers to AWS', '2024-12-31', 1, 1);
INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Initial Audit', 'COMPLETED', '2024-02-01', 40);
INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Refactor DB', 'IN_PROGRESS', '2024-06-01', 120);
INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'API Integration', 'TODO', '2024-09-01', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'LEAD');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'SUPPORT');

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
SELECT 1, 'Documentation', 'TODO', '2024-12-01', 20 
WHERE EXISTS (SELECT 1 FROM projects WHERE title = 'Cloud Migration');

UPDATE project_tasks 
SET status = 'COMPLETED' 
WHERE title = 'Initial Audit' AND project_id = 1;

UPDATE employees 
SET salary = salary * 1.10 
WHERE department_id = (SELECT id FROM departments WHERE name = 'Engineering');

INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2022-05-10', 60000);

DELETE FROM project_tasks WHERE estimated_hours < 10;

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Final Review', 'TODO', '2024-12-25', 15);

UPDATE projects 
SET progress_percentage = 25 
WHERE title = 'Cloud Migration';

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) 
VALUES ('David', 'Wilson', 'david@company.com', 1, '2023-01-10', 95000);

UPDATE projects 
SET description = description || ' (Urgent)' 
WHERE priority = 1;

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Testing', 'TODO', '2024-11-01', 60);

UPDATE employees 
SET phone_number = '555-0101' 
WHERE first_name = 'Alice';

ALTER TABLE projects ADD COLUMN category VARCHAR(50);

UPDATE projects 
SET category = 'Infrastructure' 
WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Backup Setup', 'TODO', '2024-03-01', 25);

UPDATE departments 
SET budget = budget + 50000 
WHERE name = 'Engineering';

DELETE FROM project_tasks 
WHERE title = 'Documentation' AND estimated_hours = 20;

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Security Scan', 'TODO', '2024-07-15', 35);

UPDATE projects 
SET progress_percentage = 40 
WHERE id = 1;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE employees 
SET active = FALSE 
WHERE last_name = 'Brown';

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Documentation Final', 'TODO', '2024-12-15', 30);

UPDATE projects 
SET description = 'Comprehensive cloud migration to high availability cluster' 
WHERE title = 'Cloud Migration';

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Load Balancing', 'TODO', '2024-08-01', 50);

UPDATE employees 
SET salary = 90000 
WHERE email = 'alice@company.com';

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Log Aggregation', 'TODO', '2024-09-15', 45);

UPDATE projects 
SET progress_percentage = 50 
WHERE id = 1;

UPDATE departments 
SET name = 'Platform Engineering' 
WHERE name = 'Engineering';

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';

UPDATE projects 
SET status = 'ONGOING' 
WHERE id = 1;

INSERT INTO project_tasks (project_id, title, status, due_date, estimated_hours) 
VALUES (1, 'Certificate Rotation', 'TODO', '2024-10-01', 10);