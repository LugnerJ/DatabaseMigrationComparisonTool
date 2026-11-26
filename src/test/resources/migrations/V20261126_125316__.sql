DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    deadline DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(20)
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'HR', 'London', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Finance', 'Tokyo', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (101, 'John', 'Doe', 1, 'john@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (102, 'Jane', 'Smith', 1, 'jane@corp.com', '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (103, 'Bob', 'Johnson', 2, 'bob@corp.com', '2019-11-05', 60000.00);
INSERT INTO projects (project_id, project_name, deadline, priority_level, dept_id) VALUES (501, 'Cloud Migration', '2024-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, deadline, priority_level, dept_id) VALUES (502, 'HR Automation', '2025-06-30', 2, 2);
INSERT INTO projects (project_id, project_name, deadline, priority_level, dept_id) VALUES (503, 'Budget Audit', '2024-09-30', 1, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1001, 501, 'Refactor Database', 40, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1002, 501, 'Setup CI/CD', 20, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1003, 502, 'Document process', 15, 'Completed');
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (2001, 101, '2024-01-10', 5, 'Excellent performance');
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (2002, 102, '2024-01-12', 4, 'Very good technical skills');
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (2003, 103, '2023-12-20', 3, 'Steady progress');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned) VALUES (3001, 101, 501, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned) VALUES (3002, 102, 501, 'QA Engineer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_assigned) VALUES (3003, 103, 502, 'Project Manager');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN reviewer_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'FIN-01' WHERE dept_id = 3;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 501;
UPDATE projects SET progress_percentage = 75 WHERE project_id = 502;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 503;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_id = 1002;
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_id = 1003;
UPDATE employee_performance SET reviewer_emp_id = 101 WHERE performance_id = 2001;
UPDATE employee_performance SET reviewer_emp_id = 102 WHERE performance_id = 2002;
UPDATE employee_performance SET reviewer_emp_id = 103 WHERE performance_id = 2003;
UPDATE project_assignments SET start_date = '2024-01-01' WHERE assignment_id = 3001;
UPDATE project_assignments SET start_date = '2024-02-01' WHERE assignment_id = 3002;
UPDATE project_assignments SET start_date = '2024-03-01' WHERE assignment_id = 3003;