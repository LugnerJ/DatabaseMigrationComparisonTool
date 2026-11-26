DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INT,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    deadline DATE,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INT
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

GRANT manager_role TO developer_user;

INSERT INTO departments (dept_name, location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Research', 'Building B', 1002);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) 
VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 80000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 95000, 1);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) 
VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 1);

INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) 
VALUES (1, 'Refactor DB schema', 1, '2023-12-01', 2);
INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) 
VALUES (1, 'Update docs', 3, '2023-12-15', 1);

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) 
VALUES (1, 1, 'Project Manager', 40);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) 
VALUES (1, 2, 'Lead Developer', 160);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_phone_ext INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

UPDATE employees SET salary = salary + 5000 WHERE salary < 90000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = 2 WHERE priority = 1 AND deadline < '2024-01-01';
UPDATE departments SET location = 'Building C' WHERE dept_name = 'Research';
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE role_description = 'Lead Developer';

INSERT INTO departments (dept_name, location, budget_code) VALUES ('HR', 'Building D', 1003);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Sales', 'Building E', 1004);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Marketing', 'Building F', 1005);
INSERT INTO departments (dept_name, location, budget_code) VALUES ('IT', 'Building G', 1006);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2022-02-20', 70000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'White', 'bob.w@corp.com', '2022-03-22', 75000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', '2022-04-24', 80000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Dave', 'Black', 'dave.b@corp.com', '2022-05-26', 85000, 1);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('AI Initiative', '2023-06-01', '2025-06-01', 'Planning', 2);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Security Audit', '2023-07-01', '2023-12-31', 'In Progress', 1);

INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) VALUES (2, 'Design Model', 1, '2024-01-01', 3);
INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) VALUES (3, 'Review Logs', 2, '2023-11-01', 4);

ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN emp_id TO member_id;
ALTER TABLE staff_members RENAME COLUMN first_name TO fname;
ALTER TABLE staff_members RENAME COLUMN last_name TO lname;
ALTER TABLE staff_members RENAME COLUMN hire_date TO joined_at;

ALTER TABLE departments RENAME TO company_units;
ALTER TABLE company_units RENAME COLUMN dept_id TO unit_id;
ALTER TABLE company_units RENAME COLUMN dept_name TO unit_name;

ALTER TABLE projects RENAME TO initiatives;
ALTER TABLE initiatives RENAME COLUMN project_id TO initiative_id;
ALTER TABLE initiatives RENAME COLUMN project_name TO initiative_name;

ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE tasks RENAME COLUMN task_id TO tid;
ALTER TABLE tasks RENAME COLUMN project_id TO initiative_id;

ALTER TABLE project_assignments RENAME TO assignments;
ALTER TABLE assignments RENAME COLUMN assignment_id TO aid;
ALTER TABLE assignments RENAME COLUMN project_id TO initiative_id;
ALTER TABLE assignments RENAME COLUMN emp_id TO member_id;