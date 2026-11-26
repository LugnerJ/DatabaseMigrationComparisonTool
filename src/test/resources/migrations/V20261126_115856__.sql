DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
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
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 85000.00, '2020-01-15', TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 92000.00, '2019-05-20', TRUE);
INSERT INTO projects VALUES (1, 'Infrastructure Upgrade', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO project_tasks VALUES (1, 1, 'Network Configuration', 1, 101);
INSERT INTO project_tasks VALUES (2, 1, 'Server Rack Installation', 2, 102);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Engineer', '2023-01-10');
INSERT INTO project_assignments VALUES (2, 1, 102, 'System Admin', '2023-01-11');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 3, 75000.00, '2021-03-10', TRUE);
INSERT INTO projects VALUES (2, 'Marketing Campaign', '2023-06-01', '2023-11-30', 'Planning');
INSERT INTO project_tasks VALUES (3, 2, 'Ad Creative Design', 1, 103);
INSERT INTO project_assignments VALUES (3, 2, 103, 'Marketing Lead', '2023-06-05');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Active' WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 3;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 1;
UPDATE project_assignments SET skill_level = 4 WHERE assignment_id = 2;
UPDATE project_assignments SET skill_level = 3 WHERE assignment_id = 3;
INSERT INTO departments VALUES (4, 'IT Support', 'Building D', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 4, 60000.00, '2022-02-01', TRUE);
INSERT INTO projects VALUES (3, 'Internal Helpdesk', '2023-09-01', '2024-09-01', 'Active');
INSERT INTO project_tasks VALUES (4, 3, 'Ticket System Setup', 2, 104);
INSERT INTO project_assignments VALUES (4, 3, 104, 'Support Tech', '2023-09-05');
UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SAL01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'IT01' WHERE dept_id = 4;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
INSERT INTO departments VALUES (5, 'Research', 'Lab 1', 1000000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 5, 120000.00, '2018-07-20', TRUE);
INSERT INTO projects VALUES (4, 'Quantum Computing', '2024-01-01', '2025-01-01', 'Proposed');
INSERT INTO project_tasks VALUES (5, 4, 'Research Phase', 1, 105);
INSERT INTO project_assignments VALUES (5, 4, 105, 'Lead Researcher', '2024-01-02');
UPDATE departments SET internal_code = 'RES01' WHERE dept_id = 5;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;
UPDATE projects SET priority_level = 1 WHERE project_id = 4;
UPDATE project_tasks SET estimated_hours = 500 WHERE task_id = 5;
UPDATE project_assignments SET skill_level = 5 WHERE assignment_id = 5;
COMMIT;