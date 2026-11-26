DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description VARCHAR(100),
    is_active BOOLEAN
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'US-TX', 150000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'Active');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 'Migrate servers to AWS');
INSERT INTO projects VALUES (2, 'Website Redesign', '2023-09-01', '2024-02-01', 2, 'Update frontend and backend');

INSERT INTO tasks VALUES (1001, 1, 101, 'Setup VPC', 40, FALSE);
INSERT INTO tasks VALUES (1002, 1, 102, 'Data Migration', 120, FALSE);
INSERT INTO tasks VALUES (1003, 2, 103, 'Design Mockups', 60, TRUE);

INSERT INTO project_assignments VALUES (1, 101, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments VALUES (2, 102, 1, 'DevOps Engineer', TRUE);
INSERT INTO project_assignments VALUES (3, 103, 2, 'UI Designer', TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments VALUES (4, 'Sales', 'US-FL', 300000.00, CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (5, 'Research', 'US-WA', 600000.00, CURRENT_TIMESTAMP, 102);

UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'K' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'L' WHERE emp_id = 103;

UPDATE projects SET budget_limit = 100000.00 WHERE proj_id = 1;
UPDATE projects SET budget_limit = 50000.00 WHERE proj_id = 2;

UPDATE tasks SET severity_level = 'High' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 1002;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 1003;

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, middle_name, contact_number) 
VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-05-20', 65000, 'Active', 'M', '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status, middle_name, contact_number) 
VALUES (105, 'Edward', 'Norton', 'ed@company.com', 1, '2023-01-10', 92000, 'Active', 'R', '555-0102');

INSERT INTO project_assignments VALUES (4, 104, 2, 'Coordinator', TRUE);
INSERT INTO project_assignments VALUES (5, 105, 1, 'Full Stack Dev', TRUE);

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN status_active BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;

UPDATE projects SET status_active = TRUE;
UPDATE departments SET region = 'North America';
UPDATE tasks SET created_by_user = 'Admin';
UPDATE project_assignments SET hours_logged = 0;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_assets (
    asset_id INTEGER PRIMARY KEY,
    asset_name VARCHAR(100),
    asset_value NUMERIC(12, 2),
    purchase_date DATE
);

INSERT INTO company_assets VALUES (1, 'Laptop Pro', 2500.00, '2023-01-01');
INSERT INTO company_assets VALUES (2, 'Monitor 4K', 800.00, '2023-02-01');
INSERT INTO company_assets VALUES (3, 'Office Chair', 400.00, '2023-03-01');

GRANT SELECT ON audit_log TO manager_role;
GRANT ALL PRIVILEGES ON company_assets TO manager_role;