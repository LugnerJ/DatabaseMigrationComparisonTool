DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    hours_worked NUMERIC(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'San Francisco', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Chicago', 100000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 95000.00, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 88000.00, 'Software Developer');
INSERT INTO employees VALUES (103, 'Alice', 'Johnson', 'alice.j@example.com', 2, '2019-06-10', 75000.00, 'Marketing Specialist');
INSERT INTO employees VALUES (104, 'Bob', 'Brown', 'bob.b@example.com', 2, '2022-09-01', 72000.00, 'Social Media Manager');
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'charlie.d@example.com', 3, '2018-11-12', 68000.00, 'HR Coordinator');

INSERT INTO projects VALUES (1, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (2, 'Market Analysis', 2, '2023-02-01', '2023-08-01', 'Planning', 2);
INSERT INTO projects VALUES (3, 'HR Portal Update', 3, '2023-03-01', '2023-06-30', 'In Progress', 3);

INSERT INTO tasks VALUES (1, 1, 'Prepare Infrastructure', 101, '2023-02-15 17:00:00+00', FALSE, 40);
INSERT INTO tasks VALUES (2, 1, 'Code Refactoring', 102, '2023-03-20 17:00:00+00', FALSE, 80);
INSERT INTO tasks VALUES (3, 2, 'Data Collection', 103, '2023-04-10 17:00:00+00', FALSE, 20);
INSERT INTO tasks VALUES (4, 2, 'Report Generation', 104, '2023-05-01 17:00:00+00', FALSE, 30);
INSERT INTO tasks VALUES (5, 3, 'Requirement Gathering', 105, '2023-03-15 17:00:00+00', TRUE, 15);

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect', 120.50);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Developer', 150.00);
INSERT INTO project_assignments VALUES (3, 2, 103, 'Analyst', 80.00);
INSERT INTO project_assignments VALUES (4, 2, 104, 'Coordinator', 45.00);
INSERT INTO project_assignments VALUES (5, 3, 105, 'Manager', 60.00);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE projects SET budget = 150000.00 WHERE project_id = 1;
UPDATE projects SET budget = 50000.00 WHERE project_id = 2;
UPDATE projects SET budget = 25000.00 WHERE project_id = 3;

UPDATE tasks SET priority = 'High' WHERE task_id = 1;
UPDATE tasks SET priority = 'Medium' WHERE task_id = 2;
UPDATE tasks SET priority = 'Low' WHERE task_id = 3;
UPDATE tasks SET priority = 'Medium' WHERE task_id = 4;
UPDATE tasks SET priority = 'High' WHERE task_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;

INSERT INTO departments (department_id, department_name, location_city, budget_allocation, internal_code) VALUES (4, 'Sales', 'Los Angeles', 300000.00, 'SAL-04');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, phone_number) VALUES (106, 'David', 'Wilson', 'david.w@example.com', 4, '2021-12-01', 82000.00, 'Sales Manager', '555-0999');
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, status, priority_level, budget) VALUES (4, 'Expansion Project', 4, '2023-06-01', '2023-12-01', 'New', 1, 100000.00);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority) VALUES (6, 4, 'Strategy Meeting', 106, '2023-06-15 17:00:00+00', FALSE, 10, 'High');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project, hours_worked) VALUES (6, 4, 106, 'Project Lead', 5.00);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN role_in_project SET DEFAULT 'Member';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO departments (department_id, department_name, location_city, budget_allocation, internal_code) VALUES (5, 'Legal', 'New York', 200000.00, 'LEG-05');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, phone_number) VALUES (107, 'Eve', 'Adams', 'eve.a@example.com', 5, '2022-01-10', 90000.00, 'Legal Counsel', '555-0888');
INSERT INTO projects (project_id, project_name, department_id, start_date, end_date, status, priority_level, budget) VALUES (5, 'Compliance Audit', 5, '2023-07-01', '2023-09-01', 'Planning', 1, 50000.00);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, priority) VALUES (7, 5, 'Review Contracts', 107, '2023-08-01 17:00:00+00', FALSE, 40, 'High');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project, hours_worked) VALUES (7, 5, 107, 'Auditor', 0.00);