DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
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
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(500),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Product', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, '2022-07-01', 68000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 5, '2023-02-10', 88000);

INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'Active');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Mobile App Redesign', '2024-02-01', '2024-08-01', 2, 'Planning');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('AI Integration', '2024-03-01', '2025-03-01', 5, 'Active');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Refactor Database', 1, 1, '2024-06-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Setup CI/CD', 2, 2, '2024-05-15 17:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (2, 'Design System UI', 1, 2, '2024-04-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (3, 'Train Models', 3, 5, '2024-12-01 17:00:00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET description = 'Large scale migration of legacy DB to cloud' WHERE id = 1;
UPDATE projects SET description = 'Visual refresh for iOS and Android' WHERE id = 2;
UPDATE projects SET description = 'Implementation of custom LLM solutions' WHERE id = 3;

UPDATE departments SET internal_code = 'ENG-01' WHERE id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE id = 2;
UPDATE departments SET internal_code = 'SAL-03' WHERE id = 3;
UPDATE departments SET internal_code = 'HR-04' WHERE id = 4;
UPDATE departments SET internal_code = 'PROD-05' WHERE id = 5;

UPDATE project_tasks SET estimated_hours = 120 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 150 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 300 WHERE id = 4;

ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;