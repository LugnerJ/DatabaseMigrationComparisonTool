DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('IT Support', 'Building E', 150000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob.jones@example.com', '2021-03-22', 78000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie.brown@example.com', '2019-11-05', 65000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Diana', 'Prince', 'diana.prince@example.com', '2022-07-19', 72000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Edward', 'Norton', 'edward.norton@example.com', '2023-02-10', 60000);

INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Cloud Migration', '2024-12-31', 1);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Mobile App Redesign', '2025-06-30', 2);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Data Pipeline Upgrade', '2024-09-30', 1);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Customer Portal', '2025-01-15', 3);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Security Audit', '2024-11-20', 1);

INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (1, 'Initial Analysis', 40);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (1, 'Data Backup', 20);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (2, 'UI Design', 80);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (2, 'API Development', 120);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (3, 'Data Cleansing', 60);

INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (1, 1, '2024-05-01');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (2, 2, '2024-05-05');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (3, 3, '2024-05-10');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (4, 4, '2024-05-15');
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (5, 5, '2024-05-20');

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Finance', 'Building F', 400000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Frank', 'Castle', 'frank.castle@example.com', '2023-05-01', 90000);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Annual Tax Filing', '2024-12-01', 1);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (6, 'Audit Preparation', 50);
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (6, 6, '2024-06-01');

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Legal', 'Building G', 250000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (6, 'Gina', 'Linetti', 'gina.linetti@example.com', '2022-09-09', 75000);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Contract Review', '2024-10-15', 2);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (7, 'Policy Updating', 30);
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (7, 7, '2024-06-05');

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Research', 'Building H', 600000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (7, 'Hank', 'Pym', 'hank.pym@example.com', '2021-01-10', 95000);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Particle Study', '2026-01-01', 1);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (8, 'Lab Testing', 200);
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (8, 8, '2024-06-10');

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Logistics', 'Building I', 350000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (8, 'Iris', 'West', 'iris.west@example.com', '2022-04-12', 68000);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Route Optimization', '2024-11-01', 3);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (9, 'Software Integration', 90);
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (9, 9, '2024-06-15');

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Training', 'Building J', 120000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (9, 'Jack', 'Reacher', 'jack.reacher@example.com', '2023-01-20', 70000);
INSERT INTO projects (project_name, deadline, priority_level) VALUES ('Skill Workshop', '2024-09-01', 2);
INSERT INTO project_tasks (proj_id, task_description, estimated_hours) VALUES (10, 'Curriculum Creation', 50);
INSERT INTO project_assignments (emp_id, task_id, assigned_date) VALUES (10, 10, '2024-06-20');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;