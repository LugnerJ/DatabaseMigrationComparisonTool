DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.s@example.com', 1, '2020-01-15', 80000);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob.j@example.com', 1, '2021-03-22', 75000);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie.d@example.com', 2, '2019-11-05', 65000);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects VALUES (2, 'Website Redesign', '2023-06-01', '2024-06-01', 103, 'Planned');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead', '2023-01-01');
INSERT INTO project_members VALUES (2, 1, 102, 'Developer', '2023-01-10');
INSERT INTO project_members VALUES (3, 2, 103, 'Designer', '2023-06-01');

INSERT INTO project_tasks VALUES (1001, 1, 'Infrastructure Setup', 'Setup VPC and Subnets', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks VALUES (1002, 1, 'Database Migration', 'Move data to RDS', 2, '2023-05-01 17:00:00');
INSERT INTO project_tasks VALUES (1003, 2, 'Design Mockups', 'Create Figma files', 3, '2023-07-01 17:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE departments SET budget = budget * 1.05 WHERE dept_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET budget_allocated = 150000.00 WHERE project_id = 1;
UPDATE projects SET budget_allocated = 50000.00 WHERE project_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1001;
UPDATE project_tasks SET priority = 1 WHERE task_id = 1003;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE departments SET manager_emp_id = 101 WHERE dept_id = 1;
UPDATE project_tasks SET assigned_to = 102 WHERE task_id = 1002;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (104, 'Diana', 'Prince', 'diana.p@example.com', 4, '2022-02-20', 70000, '555-0999');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, budget_allocated) VALUES (3, 'Global Expansion', '2024-01-01', '2025-01-01', 104, 'Proposed', 500000.00);

ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;

COMMIT;