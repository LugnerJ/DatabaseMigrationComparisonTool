DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2),
    bonus NUMERIC(15, 2),
    effective_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2);

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (501, 'Brand Launch', '2023-06-01', '2023-11-30', 'Planning');

INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date) VALUES (101, 120000.00, 10000.00, '2023-01-01');
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date) VALUES (102, 95000.00, 5000.00, '2023-01-01');

INSERT INTO project_members (project_id, emp_id, role) VALUES (500, 101, 'Lead Engineer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (501, 102, 'Marketing Coordinator');

INSERT INTO project_tasks (project_id, task_name, assigned_emp_id, due_date, priority) VALUES (500, 'Setup Server', 101, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_emp_id, due_date, priority) VALUES (501, 'Design Ads', 102, '2023-07-01', 2);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);

UPDATE employees SET middle_name = 'Marie' WHERE emp_id = 101;
UPDATE projects SET description = 'Moving all infrastructure to AWS' WHERE project_id = 500;
UPDATE departments SET manager_id = 101 WHERE dept_id = 1;

INSERT INTO project_tasks (project_id, task_name, assigned_emp_id, due_date, priority) VALUES (500, 'Database Config', 101, '2023-03-15', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_emp_id, due_date, priority) VALUES (501, 'Market Research', 102, '2023-07-15', 3);

DELETE FROM project_tasks WHERE task_id = (SELECT task_id FROM project_tasks WHERE task_name = 'Market Research');
UPDATE projects SET status = 'Completed' WHERE project_id = 501;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, middle_name, active_status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2023-05-10', 1, 'D', TRUE);
INSERT INTO employee_salaries (emp_id, base_salary, bonus, effective_date) VALUES (103, 85000.00, 2000.00, '2023-05-10');