DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE department_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON department_assignments TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO departments (dept_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (2, 'Human Resources', 150000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (3, 'Marketing', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) 
VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) 
VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2019-05-20', 75000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) 
VALUES (3, 'Charlie', 'Davis', 'charlie@company.com', '2021-03-10', 60000, 2);

INSERT INTO projects (project_id, project_name, start_date, status, manager_id) 
VALUES (101, 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) 
VALUES (102, 'HR Automation', '2023-06-01', 'Planning', 3);

INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) 
VALUES (1, 101, 'Setup VPC', 1, 1);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) 
VALUES (2, 101, 'Deploy Databases', 2, 2);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) 
VALUES (3, 102, 'Requirement Gathering', 1, 3);

INSERT INTO department_assignments (assignment_id, emp_id, dept_id) VALUES (1, 1, 1);
INSERT INTO department_assignments (assignment_id, emp_id, dept_id) VALUES (2, 2, 1);
INSERT INTO department_assignments (assignment_id, emp_id, dept_id) VALUES (3, 3, 2);

-- Extended Dummy entries to increase line count as requested --
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (4, 'David', 'Miller', 'david@company.com', '2022-02-11', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (5, 'Eve', 'Brown', 'eve@company.com', '2022-04-12', 55000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (6, 'Frank', 'Wilson', 'frank@company.com', '2021-08-30', 65000, 3);
INSERT INTO projects (project_id, project_name, start_date, status, manager_id) VALUES (103, 'Brand Campaign', '2023-09-01', 'Active', 5);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) VALUES (4, 103, 'Market Research', 2, 5);
INSERT INTO project_tasks (task_id, project_id, title, priority, assigned_to) VALUES (5, 103, 'Media Buy', 3, 6);
INSERT INTO department_assignments (assignment_id, emp_id, dept_id) VALUES (4, 4, 1);
INSERT INTO department_assignments (assignment_id, emp_id, dept_id) VALUES (5, 5, 3);
INSERT INTO department_assignments (assignment_id, emp_id, dept_id) VALUES (6, 6, 3);
-- End of migration --