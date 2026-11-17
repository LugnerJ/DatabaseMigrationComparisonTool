DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;
CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    manager_id INTEGER REFERENCES employee_details(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employee_details TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Product', 'Building C', 350000.00);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (101, 'Alice', 'Smith', 1, 'alice.smith@corp.com', '2020-01-15', 95000);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (102, 'Bob', 'Jones', 1, 'bob.jones@corp.com', '2021-03-22', 88000);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 2, 'charlie.brown@corp.com', '2019-07-10', 75000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (501, 'Migration Alpha', '2024-01-01', '2024-12-31', 'High', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (502, 'UI Refresh', '2024-02-01', '2024-06-30', 'Medium', 103);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (1001, 501, 'Database Schema Setup', 102, '2024-02-15', 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (1002, 502, 'Wireframe Review', 103, '2024-03-01', 'Pending');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (1, 501, 102, 'Backend Dev', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (2, 502, 103, 'UX Designer', 80);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE employee_details SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE departments SET contact_person = 'Alice Smith' WHERE dept_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 501;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1001;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
COMMENT ON TABLE departments IS 'Stores information about various corporate departments';
COMMENT ON TABLE employee_details IS 'Contains detailed information about every employee';
COMMENT ON TABLE projects IS 'Tracks all ongoing company projects';
COMMENT ON TABLE project_tasks IS 'Individual tasks for specific projects';
COMMENT ON TABLE project_assignments IS 'Links employees to projects with specific roles';
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 150000.00);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (104, 'Diana', 'Prince', 4, 'diana.p@corp.com', '2022-05-20', 92000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (503, 'Market Expansion', '2024-04-01', '2025-04-01', 'Low', 104);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (1003, 503, 'Research Competitors', 104, '2024-05-01', 'Open');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (3, 503, 104, 'Sales Lead', 120);
UPDATE employee_details SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET priority = 'Urgent' WHERE priority = 'High';
UPDATE project_tasks SET status = 'Completed' WHERE due_date < '2024-03-01';
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE role_name = 'Backend Dev';
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'HR', 'Building E', 100000.00);
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (105, 'Edward', 'Norton', 5, 'ed.n@corp.com', '2023-01-10', 70000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (504, 'Staff Training', '2024-06-01', '2024-09-01', 'Medium', 105);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (1004, 504, 'Create Training Manual', 105, '2024-07-01', 'Open');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (4, 504, 105, 'HR Coordinator', 40);
UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1003;
UPDATE project_assignments SET is_active = FALSE WHERE assignment_id = 2;
UPDATE employee_details SET active = FALSE WHERE emp_id = 103;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 502;
UPDATE departments SET contact_person = 'Edward Norton' WHERE dept_id = 5;