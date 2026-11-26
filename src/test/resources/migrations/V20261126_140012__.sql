DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_user_01;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE db_user_01 WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO db_user_01;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(10, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    deadline DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assignment_date DATE
);
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(proj_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000.00, 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, priority_level) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-06-01', 101, 1);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, estimated_hours, deadline) VALUES (1001, 501, 'Setup VPC', 102, 40, '2023-07-01');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date) VALUES (5001, 501, 102, 'Backend Lead', '2023-06-01');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(10);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'HR', 'Chicago', 150000.00, 'HR-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 70000.00, 3, '555-0101');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, priority_level, status) VALUES (502, 'Onboarding Portal', '2023-09-01', '2023-12-31', 101, 2, 'active');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, estimated_hours, deadline, priority_value) VALUES (1002, 502, 'Create UI Forms', 103, 20, '2023-10-01', 'High');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date) VALUES (5002, 502, 103, 'Frontend Developer', '2023-09-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (4, 'Finance', 'Boston', 300000.00, 'FIN-01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number) VALUES (104, 'David', 'Miller', 'david@company.com', '2023-01-05', 85000.00, 4, '555-0202');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, priority_level, status) VALUES (503, 'Audit Automation', '2023-11-01', '2024-03-31', 104, 1, 'active');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, estimated_hours, deadline, priority_value) VALUES (1003, 503, 'Fetch ledger data', 104, 60, '2023-12-01', 'Critical');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assignment_date) VALUES (5003, 503, 104, 'Analyst', '2023-11-01');
UPDATE employees SET office_room = '101A' WHERE emp_id = 101;
UPDATE employees SET office_room = '101B' WHERE emp_id = 102;
UPDATE employees SET office_room = '301C' WHERE emp_id = 103;
UPDATE employees SET office_room = '401D' WHERE emp_id = 104;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE dept_id = 2;
COMMIT;