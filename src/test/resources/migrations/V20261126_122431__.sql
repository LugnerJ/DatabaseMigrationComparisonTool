DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    deadline DATE,
    status VARCHAR(50)
);

CREATE TABLE employee_tasks (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_assignments (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocation NUMERIC(15, 2),
    start_date DATE,
    status VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, TRUE, 9);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2019-05-20', 75000.00, 1, TRUE, 8);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '2021-03-10', 65000.00, 2, TRUE, 7);
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana@company.com', '2022-07-01', 95000.00, 3, TRUE, 9);

INSERT INTO tasks VALUES (1, 'System Migration', 'Migrate DB to new version', 1, '2024-12-31', 'Pending');
INSERT INTO tasks VALUES (2, 'UI Refactor', 'Improve dashboard performance', 2, '2024-11-15', 'In Progress');
INSERT INTO tasks VALUES (3, 'Hiring Drive', 'Recruit developers', 3, '2024-10-01', 'Completed');

INSERT INTO employee_tasks VALUES (1, 101, 1, 40, '2024-09-01', '2024-12-31');
INSERT INTO employee_tasks VALUES (2, 102, 2, 20, '2024-09-05', '2024-11-15');
INSERT INTO employee_tasks VALUES (3, 104, 3, 10, '2024-09-10', '2024-10-01');

INSERT INTO project_assignments VALUES (501, 'Cloud Transition', 101, 250000.00, '2024-01-01', 'Active');
INSERT INTO project_assignments VALUES (502, 'Brand Refresh', 103, 50000.00, '2024-06-01', 'Active');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_rank INTEGER;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE tasks SET status = 'Completed' WHERE deadline < '2024-01-01';
UPDATE project_assignments SET status = 'Completed' WHERE budget_allocation < 60000;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_tasks ADD COLUMN priority_adjustment INTEGER;
ALTER TABLE employee_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN work_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;

-- End of migration script for Postgres 16 compatibility.