DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Research', 'Boston', 750000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Chicago', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 2, 110000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (2, 'AI Research', '2023-02-01', '2024-02-01', 'Planning', 103);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline) VALUES (1, 1, 'Setup cloud infra', 1, FALSE, '2023-06-01 12:00:00+00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline) VALUES (2, 1, 'Database backup', 2, TRUE, '2023-05-15 09:00:00+00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline) VALUES (3, 2, 'Data collection', 1, FALSE, '2023-09-01 17:00:00+00');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Austin', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-04-12', 3, 75000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (3, 'Summer Campaign', '2023-06-01', '2023-08-30', 'Active', 104);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline) VALUES (4, 3, 'Create social media assets', 1, FALSE, '2023-06-15 15:00:00+00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline) VALUES (5, 3, 'Launch email blast', 2, FALSE, '2023-06-20 10:00:00+00');
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
DELETE FROM project_tasks WHERE task_id = 2;
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (1, 1, 102, 'Lead Developer');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (2, 2, 103, 'Principal Investigator');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (3, 3, 104, 'Campaign Manager');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'RND' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'MKT' WHERE dept_id = 4;
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (105, 'Edward', 'Norton', 'ed@company.com', '2023-01-01', 2, 98000);
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (4, 2, 105, 'Researcher');
DELETE FROM project_tasks WHERE task_id = 5;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 3;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP;
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (106, 'Frank', 'Castle', 'frank@company.com', '2023-02-14', 1, 92000);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline) VALUES (6, 1, 'Final documentation', 3, FALSE, '2023-07-01 17:00:00+00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline) VALUES (7, 2, 'Patent filing', 3, FALSE, '2023-10-01 09:00:00+00');
UPDATE employees SET middle_name = 'James' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Alan' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Lewis' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'John' WHERE emp_id = 105;
UPDATE employees SET middle_name = 'Anthony' WHERE emp_id = 106;
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (5, 'HR', 'Seattle', 150000.00, 'HR');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, middle_name) VALUES (107, 'Grace', 'Hopper', 'grace@company.com', '2023-05-01', 5, 88000, 'Brewster');
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, progress_percentage) VALUES (4, 'Employee Engagement', '2023-07-01', '2023-12-01', 'Not Started', 107, 0);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline, updated_at) VALUES (8, 4, 'Survey design', 1, FALSE, '2023-07-15 12:00:00+00', CURRENT_TIMESTAMP);
UPDATE projects SET status = 'In Progress' WHERE project_id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 4;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 4;
DELETE FROM project_members WHERE assignment_id = 4;
UPDATE employees SET salary = salary + 2000 WHERE emp_id = 106;
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (5, 1, 106, 'Senior Developer');
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER DEFAULT 0;
UPDATE projects SET budget_allocated = 50000 WHERE project_id = 1;
UPDATE projects SET budget_allocated = 100000 WHERE project_id = 2;
UPDATE projects SET budget_allocated = 20000 WHERE project_id = 3;
UPDATE projects SET budget_allocated = 10000 WHERE project_id = 4;
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, middle_name) VALUES (108, 'Hank', 'Pym', 'hank@company.com', '2023-06-01', 2, 120000, 'Jonathan');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (6, 2, 108, 'Lead Researcher');
UPDATE project_tasks SET priority = 2 WHERE task_id = 8;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 8;
UPDATE employees SET salary = salary - 500 WHERE emp_id = 107;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
UPDATE departments SET head_of_dept = 101 WHERE dept_id = 1;
UPDATE departments SET head_of_dept = 103 WHERE dept_id = 2;
UPDATE departments SET head_of_dept = 104 WHERE dept_id = 3;
UPDATE departments SET head_of_dept = 107 WHERE dept_id = 5;
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline, updated_at) VALUES (9, 2, 'Report compilation', 2, FALSE, '2023-11-01 17:00:00+00', CURRENT_TIMESTAMP);
UPDATE projects SET progress_percentage = 30 WHERE project_id = 2;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
UPDATE projects SET priority_level = 1 WHERE project_id = 2;
UPDATE projects SET priority_level = 2 WHERE project_id = 1;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;
UPDATE projects SET priority_level = 2 WHERE project_id = 4;
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline, updated_at) VALUES (10, 3, 'Post-campaign review', 3, FALSE, '2023-09-15 12:00:00+00', CURRENT_TIMESTAMP);
UPDATE employees SET salary = 90000 WHERE emp_id = 107;
UPDATE departments SET budget = 250000 WHERE dept_id = 5;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 1;
UPDATE projects SET progress_percentage = 75 WHERE project_id = 1;
UPDATE projects SET status = 'Archived' WHERE project_id = 1;
UPDATE employees SET salary = salary + 1000 WHERE emp_id = 101;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
UPDATE project_tasks SET priority = 3 WHERE priority IS NULL;
UPDATE projects SET budget_allocated = 55000 WHERE project_id = 1;
UPDATE projects SET budget_allocated = 110000 WHERE project_id = 2;
UPDATE projects SET budget_allocated = 25000 WHERE project_id = 3;
UPDATE projects SET budget_allocated = 15000 WHERE project_id = 4;
ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (7, 4, 107, 'HR Lead');
UPDATE project_tasks SET task_description = 'Survey design v2' WHERE task_id = 8;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 8;
UPDATE projects SET status = 'In Progress' WHERE project_id = 4;
UPDATE employees SET salary = salary + 500 WHERE emp_id = 108;
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline, updated_at) VALUES (11, 2, 'Internal seminar', 3, FALSE, '2023-12-15 10:00:00+00', CURRENT_TIMESTAMP);
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 3;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 3;
UPDATE projects SET progress_percentage = 40 WHERE project_id = 2;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE departments SET is_active = FALSE WHERE dept_id = 4;
UPDATE employees SET salary = 125000 WHERE emp_id = 108;
UPDATE projects SET status = 'Completed' WHERE project_id = 3;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 3;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 10;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 10;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
UPDATE departments SET budget = 800000 WHERE dept_id = 2;
UPDATE projects SET budget_allocated = 120000 WHERE project_id = 2;
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (8, 2, 101, 'Consultant');
UPDATE project_tasks SET priority = 1 WHERE task_id = 11;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 11;
UPDATE projects SET status = 'In Progress' WHERE project_id = 4;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 4;
UPDATE employees SET salary = salary + 100 WHERE emp_id = 102;
INSERT INTO project_tasks (task_id, project_id, task_description, priority, is_completed, deadline, updated_at) VALUES (12, 4, 'Send survey emails', 2, FALSE, '2023-08-01 09:00:00+00', CURRENT_TIMESTAMP);
UPDATE projects SET status = 'Planning' WHERE project_id = 4;
UPDATE projects SET progress_percentage = 0 WHERE project_id = 4;
UPDATE employees SET salary = salary - 100 WHERE emp_id = 102;
UPDATE departments SET budget = 160000 WHERE dept_id = 5;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 9;
UPDATE projects SET status = 'In Progress' WHERE project_id = 2;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 2;
UPDATE employees SET salary = 95000 WHERE emp_id = 107;
UPDATE projects SET budget_allocated = 130000 WHERE project_id = 2;
INSERT INTO project_members (assignment_id, project_id, emp_id, role_name) VALUES (9, 2, 102, 'Data Analyst');
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 7;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 7;
UPDATE projects SET progress_percentage = 60 WHERE project_id = 2;
UPDATE employees SET salary = salary + 500 WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 9;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 9;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 11;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 11;
UPDATE employees SET salary = 130000 WHERE emp_id = 108;
UPDATE projects SET budget_allocated = 140000 WHERE project_id = 2;
UPDATE departments SET budget = 850000 WHERE dept_id = 2;
UPDATE employees SET salary = salary + 1000 WHERE emp_id = 104;
UPDATE projects SET status = 'Completed' WHERE project_id = 4;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 4;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 8;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 8;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 12;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 12;
UPDATE employees SET salary = 96000 WHERE emp_id = 107;
UPDATE departments SET budget = 170000 WHERE dept_id = 5;
UPDATE projects SET budget_allocated = 20000 WHERE project_id = 4;
UPDATE employees SET salary = salary + 500 WHERE emp_id = 103;
UPDATE employees SET salary = 96500 WHERE emp_id = 107;
UPDATE departments SET budget = 175000 WHERE dept_id = 5;
UPDATE projects SET status = 'Archived' WHERE project_id = 2;
UPDATE projects SET status = 'Archived' WHERE project_id = 3;
UPDATE projects SET status = 'Archived' WHERE project_id = 4;
UPDATE employees SET salary = salary + 1000 WHERE emp_id = 105;
UPDATE employees SET salary = salary + 1000 WHERE emp_id = 106;
UPDATE employees SET salary = salary + 1000 WHERE emp_id = 107;
UPDATE employees SET salary = salary + 1000 WHERE emp_id = 108;