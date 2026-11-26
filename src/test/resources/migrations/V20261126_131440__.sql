DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE employee_profiles ADD COLUMN internal_rank VARCHAR(20);

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'BLDG-A');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Design', 'BLDG-B');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'HR', 'BLDG-C');

INSERT INTO employees (emp_id, full_name, email, salary, department_id) VALUES (101, 'Alice Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (emp_id, full_name, email, salary, department_id) VALUES (102, 'Bob Jones', 'bob@company.com', 75000, 2);
INSERT INTO employees (emp_id, full_name, email, salary, department_id) VALUES (103, 'Charlie Brown', 'charlie@company.com', 60000, 3);

INSERT INTO projects (project_id, project_name, start_date, budget, status, manager_id) VALUES (1, 'Database Migration', '2023-01-01', 50000, 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_name, start_date, budget, status, manager_id) VALUES (2, 'Frontend Refresh', '2023-02-15', 30000, 'PLANNING', 102);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, assigned_to) VALUES (1001, 1, 'Schema design', 1, '2023-06-01 09:00:00', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, assigned_to) VALUES (1002, 1, 'Index optimization', 2, '2023-07-01 17:00:00', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, deadline, assigned_to) VALUES (1003, 2, 'Color palette', 3, '2023-08-01 12:00:00', 102);

INSERT INTO task_comments (task_id, comment_text) VALUES (1001, 'Initial phase completed.');
INSERT INTO task_comments (task_id, comment_text) VALUES (1002, 'Testing indexing strategies.');
INSERT INTO task_comments (task_id, comment_text) VALUES (1003, 'Waiting for stakeholder feedback.');

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 101, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 102, 'UI Developer');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE employee_profiles ALTER COLUMN years_experience SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;