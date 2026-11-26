DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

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
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    deadline DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(20)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 90000, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO projects (project_id, project_name, deadline, priority, manager_id) VALUES (500, 'Migration Project', '2025-12-31', 1, 101);
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, due_date, status) VALUES (1001, 500, 'Setup Database', 102, '2024-06-01', 'OPEN');
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, due_date, status) VALUES (1002, 500, 'Write Migrations', 102, '2024-06-15', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, due_date, status) VALUES (1003, 500, 'Review Code', 101, '2024-06-20', 'OPEN');
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, due_date, status) VALUES (1004, 500, 'Testing', 102, '2024-06-25', 'OPEN');
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, due_date, status) VALUES (1005, 500, 'Deployment', 101, '2024-07-01', 'OPEN');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 500;
UPDATE project_tasks SET priority_level = 1, estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET priority_level = 2, estimated_hours = 80 WHERE task_id = 1002;
UPDATE project_tasks SET priority_level = 1, estimated_hours = 20 WHERE task_id = 1003;
UPDATE project_tasks SET priority_level = 3, estimated_hours = 40 WHERE task_id = 1004;
UPDATE project_tasks SET priority_level = 1, estimated_hours = 10 WHERE task_id = 1005;

ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main HQ';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 30000;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'OPEN';

INSERT INTO departments (department_id, name, location, budget, internal_code, active) VALUES (3, 'Sales', 'Building C', 200000.00, 'SAL-01', TRUE);
INSERT INTO departments (department_id, name, location, budget, internal_code, active) VALUES (4, 'IT', 'Building D', 300000.00, 'IT-01', TRUE);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 75000, '2022-05-10', '555-0103');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, phone_number) VALUES (104, 'David', 'Davis', 'david@company.com', 4, 95000, '2019-11-20', '555-0104');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 500, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 500, 102, 'Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (3, 500, 104, 'System Admin');