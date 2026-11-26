DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 150000);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Finance', 'Boston', 250000);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Sales', 'Seattle', 400000);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2, 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-07-19', 2, 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (5, 'Edward', 'Norton', 'ed@company.com', '2023-02-10', 3, 65000);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (2, 'Web Redesign', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (3, 'HR Portal', '2023-09-01', '2024-09-01', 'Active', 3);

INSERT INTO tasks (task_id, project_id, title, description, due_date, completed, estimated_hours) VALUES (1, 1, 'Setup AWS', 'Configure VPC and EC2 instances', '2023-02-01', TRUE, 40);
INSERT INTO tasks (task_id, project_id, title, description, due_date, completed, estimated_hours) VALUES (2, 1, 'Migrate DB', 'Export and import legacy data', '2023-03-01', FALSE, 80);
INSERT INTO tasks (task_id, project_id, title, description, due_date, completed, estimated_hours) VALUES (3, 2, 'Mockup UI', 'Design wireframes for landing page', '2023-07-01', FALSE, 20);
INSERT INTO tasks (task_id, project_id, title, description, due_date, completed, estimated_hours) VALUES (4, 3, 'Security Audit', 'Review authentication flows', '2023-10-01', FALSE, 30);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (1, 1, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (2, 2, 1, 'Support Engineer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (3, 3, 2, 'UI Designer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (4, 4, 2, 'Frontend Dev');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role) VALUES (5, 5, 3, 'HR Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET budget_estimate = 100000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 75000 WHERE project_id = 3;

UPDATE tasks SET severity_level = 'High' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 2;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 3;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 4;

UPDATE departments SET manager_name = 'Sarah Jenkins' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Mark Twain' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Elena Ross' WHERE department_id = 3;
UPDATE departments SET manager_name = 'Oscar Wilde' WHERE department_id = 4;
UPDATE departments SET manager_name = 'Jane Austen' WHERE department_id = 5;

UPDATE project_assignments SET is_primary_assignment = TRUE;

INSERT INTO departments (department_id, name, location, budget, manager_name) VALUES (6, 'R&D', 'Austin', 600000, 'Nikola Tesla');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES (6, 'Alan', 'Turing', 'alan@company.com', '2023-05-01', 6, 120000, '555-9999');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, budget_estimate) VALUES (4, 'AI Research', '2023-11-01', '2025-11-01', 'Planning', 1, 500000);
INSERT INTO tasks (task_id, project_id, title, description, due_date, completed, estimated_hours, severity_level) VALUES (5, 4, 'Algorithm Setup', 'Research neural nets', '2024-01-01', FALSE, 500, 'High');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, is_primary_assignment) VALUES (6, 6, 4, 'Lead Researcher', TRUE);

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN phone_number TO contact_info;
ALTER TABLE projects RENAME TO initiatives;
ALTER TABLE tasks RENAME TO work_items;
ALTER TABLE departments RENAME TO corporate_units;
ALTER TABLE project_assignments RENAME TO duty_allocations;