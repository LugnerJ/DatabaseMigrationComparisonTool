DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) DEFAULT 'Main Campus',
    budget_limit INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    years_experience INTEGER,
    certification_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(50),
    quantity INTEGER,
    last_audit DATE
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating NUMERIC(3, 2),
    reviewer_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_in_project VARCHAR(50)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT ON employee_performance TO hr_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON employee_performance TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO roles VALUES (1, 'Junior Developer', 1);
INSERT INTO roles VALUES (2, 'Senior Developer', 2);
INSERT INTO roles VALUES (3, 'Team Lead', 3);
INSERT INTO roles VALUES (4, 'HR Manager', 4);

INSERT INTO departments VALUES (101, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (102, 'Human Resources', 'Building B', 100000);
INSERT INTO departments VALUES (103, 'Marketing', 'Building C', 200000);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@corp.com', 101, 3, '2020-01-15');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@corp.com', 101, 2, '2021-03-22');
INSERT INTO employees VALUES (3, 'Charlie', 'Davis', 'charlie@corp.com', 102, 4, '2019-11-05');

INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects VALUES (501, 'Web Portal Update', '2023-06-01', '2023-12-31', 2);

INSERT INTO project_tasks VALUES (1000, 500, 'Setup Server Cluster', 9, TRUE);
INSERT INTO project_tasks VALUES (1001, 500, 'Database Schema Tuning', 8, FALSE);
INSERT INTO project_tasks VALUES (1002, 501, 'UI Redesign', 7, TRUE);
INSERT INTO project_tasks VALUES (1003, 501, 'API Integration', 9, FALSE);

INSERT INTO employee_performance VALUES (9000, 1, '2023-12-01', 4.8, 1);
INSERT INTO employee_performance VALUES (9001, 2, '2023-12-01', 4.5, 1);

INSERT INTO project_assignments VALUES (7000, 1, 500, 120, 'Architect');
INSERT INTO project_assignments VALUES (7001, 2, 500, 200, 'Lead Dev');
INSERT INTO project_assignments VALUES (7002, 2, 501, 150, 'Backend Dev');

INSERT INTO employee_profiles VALUES (1, 1, 'Experienced Architect', 10, 'Advanced');
INSERT INTO employee_profiles VALUES (2, 2, 'Full Stack Developer', 5, 'Intermediate');
INSERT INTO employee_profiles VALUES (3, 3, 'HR Coordinator', 8, 'Basic');

INSERT INTO department_resources VALUES (1, 101, 'High-End Laptops', 50, '2024-01-01');
INSERT INTO department_resources VALUES (2, 101, 'Server Racks', 10, '2024-01-01');
INSERT INTO department_resources VALUES (3, 102, 'Office Supplies', 500, '2024-01-01');

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE employee_profiles ALTER COLUMN bio SET NOT NULL;
ALTER TABLE department_resources ALTER COLUMN resource_name SET NOT NULL;
ALTER TABLE employee_performance ALTER COLUMN review_date SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_in_project SET NOT NULL;
ALTER TABLE roles ALTER COLUMN role_name SET DATA TYPE VARCHAR(60);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN priority_score SET DEFAULT 0;
ALTER TABLE department_resources ALTER COLUMN quantity SET DEFAULT 1;
ALTER TABLE employee_profiles ALTER COLUMN years_experience SET DEFAULT 0;