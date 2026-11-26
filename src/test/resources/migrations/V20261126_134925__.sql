DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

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
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated NUMERIC(10, 2)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (5001, 'Migration V2', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed) VALUES (9001, 5001, 'Setup DB', 101, '2023-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed) VALUES (9002, 5001, 'Design Schema', 102, '2023-02-15', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN entry_date DATE DEFAULT CURRENT_DATE;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority_level = 1 WHERE is_completed = FALSE;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Building E', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2022-05-10', 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, '2022-06-01', 82000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (5002, 'Brand Refresh', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (5003, 'Support Portal', '2023-07-01', '2024-01-01', 'Active', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed) VALUES (9003, 5002, 'Design Logo', 103, '2023-07-15', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed) VALUES (9004, 5003, 'Ticket System', 101, '2023-08-01', FALSE);

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN emp_id TO member_id;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO family_name;
ALTER TABLE departments RENAME TO company_units;
ALTER TABLE company_units RENAME COLUMN dept_id TO unit_id;
ALTER TABLE company_units RENAME COLUMN dept_name TO unit_name;

UPDATE staff_members SET given_name = 'Charles' WHERE member_id = 103;
UPDATE company_units SET location = 'Main Building' WHERE unit_id = 1;
UPDATE projects SET priority = 1 WHERE project_id = 5003;

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (1, 5001, 101, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (2, 5002, 103, 'Designer', 80);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (3, 5003, 101, 'Consultant', 20);

UPDATE staff_members SET salary = 99750 WHERE member_id = 101;
UPDATE staff_members SET salary = 92400 WHERE member_id = 102;

ALTER TABLE project_tasks ADD COLUMN category VARCHAR(30);
UPDATE project_tasks SET category = 'Development' WHERE project_id = 5001;
UPDATE project_tasks SET category = 'Design' WHERE project_id = 5002;
UPDATE project_tasks SET category = 'Support' WHERE project_id = 5003;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;