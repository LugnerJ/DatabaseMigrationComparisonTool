DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    task_title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 92000.00, 'Lead Developer');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (500, 'Migration Phase 1', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO tasks (task_id, proj_id, emp_id, task_title, description, priority, deadline) VALUES (1001, 500, 101, 'Setup DB', 'Initialize base schema', 1, '2023-02-01 12:00:00');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (1, 1001, 102, 'Initial review completed');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description) VALUES (1, 500, 101, 'Backend Developer');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Building D', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Finance', 'Building E', 400000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-10', 60000.00, 'HR Specialist');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (104, 3, 'Diana', 'Prince', 'diana@company.com', '2022-08-12', 75000.00, 'Sales Rep');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (501, 'Cloud Deployment', '2023-06-01', '2024-06-01', 'Planned');
INSERT INTO tasks (task_id, proj_id, emp_id, task_title, description, priority, deadline) VALUES (1002, 501, 102, 'Cloud Config', 'Setup AWS', 2, '2023-07-01 17:00:00');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (2, 1002, 101, 'Wait for security clearance');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description) VALUES (2, 501, 102, 'Lead Architect');
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'R&D', 'Building F', 1000000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (105, 6, 'Evan', 'Wright', 'evan@company.com', '2018-11-20', 120000.00, 'Researcher');
INSERT INTO tasks (task_id, proj_id, emp_id, task_title, description, priority, deadline) VALUES (1003, 500, 105, 'Research Opt', 'Optimize performance', 3, '2023-09-01 09:00:00');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (3, 1003, 105, 'Working on index optimization');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description) VALUES (3, 500, 105, 'Performance Analyst');