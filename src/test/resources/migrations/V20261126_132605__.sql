DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    grade_level INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    rating INTEGER,
    comments TEXT,
    review_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_admin;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, grade_level, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 5, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, grade_level, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 82000, 1, 4, 'Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, grade_level, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 75000, 2, 3, 'HR Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 'ONGOING', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (502, 'System Refresh', '2023-06-01', '2024-06-01', 'PLANNING', 102);

INSERT INTO project_tasks (task_id, project_id, task_name, priority, deadline) VALUES (901, 501, 'Database Schema Design', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, deadline) VALUES (902, 501, 'API Documentation', 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, deadline) VALUES (903, 502, 'Hardware Procurement', 1, '2023-07-01 17:00:00');

INSERT INTO employee_performance (review_id, emp_id, rating, comments, review_date) VALUES (1, 101, 5, 'Excellent leadership', '2023-12-01');
INSERT INTO employee_performance (review_id, emp_id, rating, comments, review_date) VALUES (2, 102, 4, 'Strong technical skills', '2023-12-01');
INSERT INTO employee_performance (review_id, emp_id, rating, comments, review_date) VALUES (3, 103, 5, 'Great organization', '2023-12-01');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1001, 101, 501, 'Project Manager', 400);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1002, 102, 501, 'Developer', 800);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1003, 102, 502, 'Technical Lead', 600);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_due DATE;