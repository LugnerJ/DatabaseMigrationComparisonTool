DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE junior_dev;
CREATE ROLE bob_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status TEXT,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    hours_estimated INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON project_tasks TO junior_dev;
GRANT SELECT ON projects TO bob_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Sales', 'Building C', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building D', 150000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Legal', 'Building E', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 1, 80000);

INSERT INTO projects (project_name, priority, status, owner_id) VALUES ('Alpha', 1, 'In Progress', 1);
INSERT INTO projects (project_name, priority, status, owner_id) VALUES ('Beta', 2, 'Planning', 1);
INSERT INTO projects (project_name, priority, status, owner_id) VALUES ('Gamma', 3, 'On Hold', 4);
INSERT INTO projects (project_name, priority, status, owner_id) VALUES ('Delta', 1, 'Completed', 1);
INSERT INTO projects (project_name, priority, status, owner_id) VALUES ('Epsilon', 2, 'In Progress', 5);

INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (1, 2, 'Setup environment', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (1, 5, 'Write code', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (2, 2, 'Design database', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (3, 4, 'Market research', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_description, hours_estimated) VALUES (5, 5, 'Unit testing', 30);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN project_code TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET project_code = 'P001' WHERE project_id = 1;
UPDATE projects SET project_code = 'P002' WHERE project_id = 2;
UPDATE projects SET project_code = 'P003' WHERE project_id = 3;
UPDATE projects SET project_code = 'P004' WHERE project_id = 4;
UPDATE projects SET project_code = 'P005' WHERE project_id = 5;

UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET priority_score = 8 WHERE task_id = 2;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 3;
UPDATE project_tasks SET priority_score = 2 WHERE task_id = 4;
UPDATE project_tasks SET priority_score = 9 WHERE task_id = 5;

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Castle', 'frank@company.com', 1, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Hopper', 'grace@company.com', 2, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Pym', 'hank@company.com', 3, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ivy', 'Poison', 'ivy@company.com', 4, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jack', 'Sparrow', 'jack@company.com', 5, 55000);

ALTER TABLE departments ADD COLUMN budget_currency TEXT DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN estimated_budget NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];

UPDATE departments SET budget_currency = 'EUR' WHERE department_id = 2;
UPDATE departments SET budget_currency = 'GBP' WHERE department_id = 5;
UPDATE projects SET estimated_budget = 10000.00 WHERE project_id = 1;
UPDATE projects SET estimated_budget = 5000.00 WHERE project_id = 2;
UPDATE projects SET estimated_budget = 7500.00 WHERE project_id = 3;
UPDATE projects SET estimated_budget = 20000.00 WHERE project_id = 4;
UPDATE projects SET estimated_budget = 12000.00 WHERE project_id = 5;

GRANT manager_role TO bob_user;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;