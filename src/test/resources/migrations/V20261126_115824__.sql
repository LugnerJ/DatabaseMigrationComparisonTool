DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(150),
    priority INTEGER,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocated_hours INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Finance', 'Building E', 200000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 'Lead Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-05', 75000, 'Marketing Manager');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (104, 4, 'Bob', 'Wilson', 'bob.wilson@company.com', '2022-07-19', 68000, 'Sales Representative');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (105, 5, 'Charlie', 'Davis', 'charlie.davis@company.com', '2018-02-10', 88000, 'Financial Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status, description) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 'In Progress', 'Move legacy systems to cloud.');
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status, description) VALUES (2, 'Global Marketing Campaign', '2023-06-01', '2023-09-01', 103, 'Planned', 'Promote new products globally.');
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, status, description) VALUES (3, 'Annual Audit', '2023-10-01', '2023-12-15', 105, 'Not Started', 'Internal financial audit.');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline) VALUES (1, 1, 101, 'Review infrastructure', 1, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline) VALUES (2, 1, 102, 'Setup Kubernetes', 1, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, deadline) VALUES (3, 2, 103, 'Create Ad Content', 2, '2023-06-15');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_hours, assignment_date) VALUES (1, 1, 101, 'Backend dev', 400, '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_hours, assignment_date) VALUES (2, 1, 102, 'Lead architect', 600, '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocated_hours, assignment_date) VALUES (3, 2, 103, 'Manager', 200, '2023-06-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE employees SET phone_number = '555-0101', address = '123 Pine St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Maple Dr' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm Rd' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch Ln' WHERE emp_id = 105;

UPDATE projects SET priority_level = 1, budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET priority_level = 2, budget_estimate = 25000.00 WHERE project_id = 2;
UPDATE projects SET priority_level = 3, budget_estimate = 10000.00 WHERE project_id = 3;

UPDATE project_tasks SET estimated_hours = 80, actual_hours = 20 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 120, actual_hours = 50 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 60, actual_hours = 0 WHERE task_id = 3;

GRANT manager_role TO analyst_user;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

UPDATE employees SET job_title = 'Principal Engineer' WHERE job_title = 'Lead Engineer';
UPDATE projects SET status = 'Completed' WHERE project_id = 2 AND status = 'Planned';
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE departments SET dept_name = 'Cloud Engineering' WHERE dept_id = 1;
UPDATE project_assignments SET allocated_hours = 450 WHERE assignment_id = 1;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE dept_id = 2;
UPDATE employees SET salary = salary * 1.02 WHERE dept_id = 4;
UPDATE employees SET salary = salary * 1.04 WHERE dept_id = 5;

UPDATE projects SET description = 'Large scale migration to AWS' WHERE project_id = 1;
UPDATE project_tasks SET priority = 2 WHERE task_id = 2;
UPDATE departments SET office_location = 'Building F' WHERE dept_id = 3;
UPDATE employees SET is_active = FALSE WHERE emp_id = 104;
UPDATE project_assignments SET role_description = 'Senior Lead Architect' WHERE assignment_id = 2;

-- Final consistency check or maintenance triggers (dummy updates)
UPDATE employees SET email = LOWER(email);
UPDATE projects SET project_name = UPPER(project_name);
UPDATE project_tasks SET task_name = INITCAP(task_name);
UPDATE departments SET dept_name = UPPER(dept_name);
UPDATE project_assignments SET role_description = LOWER(role_description);

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;