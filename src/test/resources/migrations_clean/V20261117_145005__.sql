DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    hours_allocated NUMERIC(5, 2)
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON project_tasks TO employee_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'IT', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Tokyo', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 65000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2019-11-05', 95000.00, 3);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (501, 'Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (502, 'Compliance', '2023-06-01', '2024-06-01', 103, 'Planning');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline) VALUES (901, 501, 'Database schema update', 1, '2023-05-01 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline) VALUES (902, 501, 'User training', 2, '2023-08-15 09:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline) VALUES (903, 502, 'Audit documentation', 1, '2023-12-01 17:00:00');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, hours_allocated) VALUES (1001, 101, 901, '2023-01-05', 40.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, hours_allocated) VALUES (1002, 102, 902, '2023-01-06', 20.00);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, active) VALUES (4, 'Sales', 'Paris', 300000.00, 'SLS', TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, active) VALUES (5, 'R&D', 'Berlin', 900000.00, 'RD', TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, active) VALUES (6, 'Logistics', 'Rome', 400000.00, 'LOG', TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, active) VALUES (7, 'Marketing', 'Madrid', 250000.00, 'MKT', TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, active) VALUES (8, 'Legal', 'Vienna', 150000.00, 'LGL', TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, active) VALUES (9, 'Customer Support', 'Dublin', 200000.00, 'CS', TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, active) VALUES (10, 'Operations', 'Amsterdam', 550000.00, 'OPS', TRUE);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (104, 'Diana', 'Prince', 'diana@example.com', '2022-02-10', 70000.00, 4, '123456', 'Paris St 1');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (105, 'Edward', 'Norton', 'ed@example.com', '2022-04-12', 110000.00, 5, '654321', 'Berlin Rd 2');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (106, 'Frank', 'Castle', 'frank@example.com', '2022-06-15', 55000.00, 6, '112233', 'Rome Sq 3');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (107, 'Grace', 'Hopper', 'grace@example.com', '2022-08-20', 120000.00, 5, '332211', 'Berlin Rd 4');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (108, 'Henry', 'Cavill', 'henry@example.com', '2022-09-05', 60000.00, 7, '998877', 'Madrid Ave 5');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (109, 'Ivy', 'Pepper', 'ivy@example.com', '2022-10-10', 68000.00, 8, '778899', 'Vienna St 6');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (110, 'Jack', 'Ryan', 'jack@example.com', '2022-11-12', 72000.00, 9, '554433', 'Dublin St 7');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number, address) VALUES (111, 'Kevin', 'Spacey', 'kevin@example.com', '2022-12-01', 88000.00, 10, '334455', 'Amsterdam St 8');

UPDATE projects SET description = 'Large scale system migration', priority_level = 1 WHERE project_id = 501;
UPDATE projects SET description = 'Annual company compliance review', priority_level = 2 WHERE project_id = 502;

UPDATE project_tasks SET estimated_hours = 100.00, actual_hours = 95.50 WHERE task_id = 901;
UPDATE project_tasks SET estimated_hours = 50.00, actual_hours = 48.00 WHERE task_id = 902;
UPDATE project_tasks SET estimated_hours = 200.00, actual_hours = 190.00 WHERE task_id = 903;

UPDATE project_assignments SET role_description = 'Lead Developer', is_remote = TRUE WHERE assignment_id = 1001;
UPDATE project_assignments SET role_description = 'Junior Associate', is_remote = FALSE WHERE assignment_id = 1002;

INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, estimated_hours, actual_hours) VALUES (904, 502, 'Legal review', 3, '2024-01-01 10:00:00', 30.00, 25.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, estimated_hours, actual_hours) VALUES (905, 501, 'Testing', 1, '2023-11-01 14:00:00', 80.00, 80.00);

INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, hours_allocated, role_description, is_remote) VALUES (1003, 107, 905, '2023-09-01', 80.00, 'QA Engineer', TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, hours_allocated, role_description, is_remote) VALUES (1004, 109, 904, '2023-10-01', 25.00, 'Legal Advisor', FALSE);

GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON departments TO employee_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM employee_user;
GRANT SELECT ON departments, employees, projects, project_tasks, project_assignments TO employee_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role