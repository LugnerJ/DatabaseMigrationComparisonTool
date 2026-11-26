DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER NOT NULL
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_period VARCHAR(50),
    rating INTEGER,
    comments TEXT
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(100),
    quantity INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE roles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE department_resources TO manager_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO manager_user;

GRANT SELECT ON TABLE roles TO analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE employee_performance TO analyst_user;
GRANT SELECT ON TABLE department_resources TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

INSERT INTO roles (role_name, access_level) VALUES ('Administrator', 10);
INSERT INTO roles (role_name, access_level) VALUES ('Manager', 5);
INSERT INTO roles (role_name, access_level) VALUES ('Analyst', 2);

INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Sales', 'Building B', 250000.00);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, role_id) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-01', 1, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, role_id) VALUES ('Bob', 'Jones', 'bob@example.com', '2021-02-15', 2, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, role_id) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2022-03-20', 3, 3);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Frontend Redesign', '2023-06-01', '2023-11-30', 'Planning');

INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Setup Schema', 1, '2023-02-01 09:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (1, 'Data Import', 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, deadline) VALUES (2, 'Design Mockups', 1, '2023-07-15 12:00:00');

INSERT INTO employee_performance (emp_id, review_period, rating, comments) VALUES (1, 'Q1 2023', 5, 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_period, rating, comments) VALUES (2, 'Q1 2023', 4, 'Good work');

INSERT INTO department_resources (dept_id, resource_type, quantity) VALUES (1, 'Server', 10);
INSERT INTO department_resources (dept_id, resource_type, quantity) VALUES (2, 'Laptop', 20);

INSERT INTO project_assignments (emp_id, project_id, assignment_date) VALUES (1, 1, '2023-01-05');
INSERT INTO project_assignments (emp_id, project_id, assignment_date) VALUES (2, 1, '2023-01-10');
INSERT INTO project_assignments (emp_id, project_id, assignment_date) VALUES (3, 2, '2023-06-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN salary NUMERIC(12, 2);
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_on_project VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN acquisition_date DATE;