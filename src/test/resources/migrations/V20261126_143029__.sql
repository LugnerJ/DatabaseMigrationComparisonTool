DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS db_admin_user;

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
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000, 1);
INSERT INTO projects VALUES (500, 'Migration Project', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO tasks VALUES (1001, 500, 'Design DB Schema', 101, 1, '2023-06-01 17:00:00');
INSERT INTO tasks VALUES (1002, 500, 'Implement Migrations', 102, 2, '2023-07-01 17:00:00');

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_emp ON tasks(assigned_to);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(50);

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_id) VALUES (4, 'IT', 'Building A', 400000, 'IT01', 101);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, manager_id) VALUES (5, 'Legal', 'Building B', 150000, 'LG01', 102);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 90000, 4, '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number) VALUES (104, 'David', 'Wilson', 'david@company.com', '2022-06-15', 60000, 2, '555-0102');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (501, 'Cloud Transition', '2023-08-01', '2024-08-01', 'Planned', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (502, 'Security Audit', '2023-09-01', '2023-11-01', 'Active', 2);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (1003, 501, 'Setup VPC', 103, 1, '2023-09-01 12:00:00', 40);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (1004, 502, 'Review Logs', 104, 2, '2023-10-01 12:00:00', 20);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated, created_by) VALUES (1, 500, 101, 'Lead', 100, 'Admin');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated, created_by) VALUES (2, 500, 102, 'Developer', 80, 'Admin');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated, created_by) VALUES (3, 501, 103, 'Architect', 120, 'Admin');

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 500;
UPDATE tasks SET priority = 3 WHERE project_id = 502;

ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO project_title;
ALTER TABLE tasks RENAME COLUMN task_description TO task_summary;

CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_employee_email ON employees(contact_email);
CREATE INDEX idx_task_priority ON tasks(priority);

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_role;

SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_assignments;

DELETE FROM project_assignments WHERE hours_allocated < 10;
DELETE FROM tasks WHERE priority > 5;
DELETE FROM employees WHERE salary < 30000;

COMMIT;