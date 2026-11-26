DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'London', 250000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Tokyo', 150000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Berlin', 300000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Research', 'Paris', 450000);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-20');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000, '2019-11-05');
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'david@company.com', 3, 65000, '2022-06-12');
INSERT INTO employees VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, 80000, '2020-08-30');

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-02-01', '2023-06-01', 103, 'Completed');
INSERT INTO projects VALUES (1003, 'Talent Acquisition', '2023-03-15', '2023-09-15', 104, 'In Progress');

INSERT INTO project_tasks VALUES (5001, 1001, 'Database Schema', 1, 102, '2023-04-01 17:00:00');
INSERT INTO project_tasks VALUES (5002, 1001, 'API Design', 2, 102, '2023-05-01 17:00:00');
INSERT INTO project_tasks VALUES (5003, 1002, 'Logo Design', 1, 103, '2023-04-15 17:00:00');
INSERT INTO project_tasks VALUES (5004, 1003, 'Interview Rounds', 2, 104, '2023-07-01 17:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE projects SET description = 'Full migration to cloud' WHERE project_id = 1001;
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE project_members SET active = TRUE WHERE member_id = 1;

INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (2, 1001, 102, 'Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (3, 1002, 103, 'Designer');
INSERT INTO project_members (member_id, project_id, emp_id, role) VALUES (4, 1003, 104, 'Recruiter');

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'Active';
SELECT dept_id, SUM(salary) FROM employees GROUP BY dept_id;
SELECT project_id, COUNT(*) FROM project_tasks GROUP BY project_id;
SELECT e.first_name, p.title FROM employees e JOIN project_members pm ON e.emp_id = pm.emp_id JOIN projects p ON pm.project_id = p.project_id;
SELECT * FROM departments WHERE budget > 200000;
SELECT * FROM employees WHERE hire_date > '2021-01-01';
SELECT DISTINCT role FROM project_members;
SELECT task_name, deadline FROM project_tasks WHERE priority = 1;
SELECT name, location FROM departments WHERE name LIKE 'Eng%';
SELECT * FROM projects ORDER BY start_date DESC;
SELECT * FROM employees ORDER BY last_name ASC;
SELECT * FROM project_tasks WHERE estimated_hours > 20;
SELECT dept_id, AVG(salary) FROM employees GROUP BY dept_id HAVING AVG(salary) > 70000;
SELECT p.title, t.task_name FROM projects p LEFT JOIN project_tasks t ON p.project_id = t.project_id;
SELECT * FROM employees LIMIT 10;
SELECT * FROM project_members WHERE active = TRUE;
SELECT * FROM departments WHERE created_at > '2023-01-01';
SELECT * FROM employees WHERE email LIKE '%@company.com';
SELECT * FROM project_tasks WHERE deadline < CURRENT_DATE + INTERVAL '30 days';