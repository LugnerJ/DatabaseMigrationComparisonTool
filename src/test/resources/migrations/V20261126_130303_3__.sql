DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    deadline DATE,
    priority INT,
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(20),
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT, UPDATE ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
GRANT SELECT ON project_assignments TO intern_user;

INSERT INTO departments (dept_name, location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Marketing', 'Building B', 1002);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Sales', 'Building C', 1003);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('HR', 'Building D', 1004);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Support', 'Building E', 1005);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', 80000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'White', 'bob.white@company.com', 3, '2022-06-10', 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Green', 'charlie.green@company.com', 4, '2023-01-20', 60000);

INSERT INTO projects (project_name, deadline, priority, manager_id) VALUES ('Alpha', '2025-12-31', 1, 1);
INSERT INTO projects (project_name, deadline, priority, manager_id) VALUES ('Beta', '2025-06-30', 2, 2);
INSERT INTO projects (project_name, deadline, priority, manager_id) VALUES ('Gamma', '2025-09-15', 3, 3);
INSERT INTO projects (project_name, deadline, priority, manager_id) VALUES ('Delta', '2025-10-01', 1, 4);
INSERT INTO projects (project_name, deadline, priority, manager_id) VALUES ('Epsilon', '2025-11-11', 2, 5);

INSERT INTO project_tasks (project_id, task_description, status, assigned_to) VALUES (1, 'Design DB Schema', 'Done', 1);
INSERT INTO project_tasks (project_id, task_description, status, assigned_to) VALUES (1, 'Implement API', 'In Progress', 2);
INSERT INTO project_tasks (project_id, task_description, status, assigned_to) VALUES (2, 'Brand Strategy', 'Pending', 3);
INSERT INTO project_tasks (project_id, task_description, status, assigned_to) VALUES (3, 'Sales Funnel', 'In Progress', 4);
INSERT INTO project_tasks (project_id, task_description, status, assigned_to) VALUES (4, 'Employee Training', 'Done', 5);

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 3, 'Marketing Lead');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (3, 4, 'Sales Associate');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (4, 5, 'HR Coordinator');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total INT;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'D001' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'D002' WHERE dept_name = 'Marketing';
UPDATE departments SET internal_code = 'D003' WHERE dept_name = 'Sales';
UPDATE departments SET internal_code = 'D004' WHERE dept_name = 'HR';
UPDATE departments SET internal_code = 'D005' WHERE dept_name = 'Support';

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE projects SET budget_total = 50000 WHERE project_name = 'Alpha';
UPDATE projects SET budget_total = 40000 WHERE project_name = 'Beta';
UPDATE projects SET budget_total = 30000 WHERE project_name = 'Gamma';
UPDATE projects SET budget_total = 20000 WHERE project_name = 'Delta';
UPDATE projects SET budget_total = 10000 WHERE project_name = 'Epsilon';

UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 4;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 5;

UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 4;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 5;

GRANT manager_role TO intern_user;
GRANT employee_role TO intern_user;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_assign_emp ON project_assignments(emp_id)