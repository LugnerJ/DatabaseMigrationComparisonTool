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
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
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
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 300000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000.00, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('David', 'Davis', 'david@company.com', 70000.00, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Eve', 'Evans', 'eve@company.com', 90000.00, 4);

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Project Alpha', 'Infrastructure migration', '2024-01-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Project Beta', 'New marketing campaign', '2024-02-01', 3);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Project Gamma', 'Budget audit', '2024-03-01', 5);

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Setup servers', 1, '2024-06-01 12:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Configure load balancer', 2, '2024-06-15 12:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Create landing page', 1, '2024-07-01 12:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (3, 'Consolidate ledgers', 1, '2024-08-01 12:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR001' WHERE name = 'HR';
UPDATE departments SET internal_code = 'FIN01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'OPS01' WHERE name = 'Operations';

UPDATE employees SET phone_number = '555-0101', office_location = 'Building A' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102', office_location = 'Building A' WHERE first_name = 'Bob';
UPDATE employees SET phone_number = '555-0103', office_location = 'Building B' WHERE first_name = 'Charlie';
UPDATE employees SET phone_number = '555-0104', office_location = 'Building C' WHERE first_name = 'David';
UPDATE employees SET phone_number = '555-0105', office_location = 'Building C' WHERE first_name = 'Eve';

UPDATE projects SET status = 'IN_PROGRESS', priority_level = 1 WHERE title = 'Project Alpha';
UPDATE projects SET status = 'PLANNED', priority_level = 2 WHERE title = 'Project Beta';
UPDATE projects SET status = 'ON_HOLD', priority_level = 3 WHERE title = 'Project Gamma';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Auditor');

COMMIT;