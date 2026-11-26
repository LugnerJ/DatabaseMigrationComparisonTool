DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS user_john_doe;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(emp_id),
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER user_john_doe WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT, INSERT ON tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;

INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget) VALUES (5, 'Research', 'Building E', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 72000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'David', 'Davis', 'david@company.com', 3, 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Eve', 'White', 'eve@company.com', 4, 82000.00);

INSERT INTO projects (project_id, project_name, dept_id, status) VALUES (1, 'Cloud Migration', 1, 'Active');
INSERT INTO projects (project_id, project_name, dept_id, status) VALUES (2, 'New Brand Campaign', 2, 'Planned');
INSERT INTO projects (project_id, project_name, dept_id, status) VALUES (3, 'Staff Retention Program', 3, 'Active');
INSERT INTO projects (project_id, project_name, dept_id, status) VALUES (4, 'Q4 Sales Forecast', 4, 'Delayed');
INSERT INTO projects (project_id, project_name, dept_id, status) VALUES (5, 'Product Innovation', 5, 'Active');

INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1001, 1, 'Setup DB', 1, 101);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1002, 1, 'Refactor API', 2, 102);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1003, 2, 'Design Logo', 3, 103);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1004, 3, 'Employee Surveys', 1, 104);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1005, 5, 'R&D Lab Setup', 2, 101);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Developer', 30);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 2, 103, 'Designer', 25);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (4, 3, 104, 'HR Specialist', 20);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (5, 5, 101, 'Consultant', 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);

GRANT manager_role TO user_john_doe;
GRANT analyst_role TO user_john_doe;