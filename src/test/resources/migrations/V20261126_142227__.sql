DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code CHAR(10) UNIQUE,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INT,
    manager_id INT
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT,
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50),
    project_lead INT REFERENCES employees(emp_id),
    total_estimated_hours INT,
    category VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(emp_id),
    due_date DATE,
    complexity_score INT,
    is_urgent BOOLEAN DEFAULT FALSE,
    completion_percentage INT,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hourly_rate NUMERIC(10, 2),
    assigned_date DATE,
    is_lead BOOLEAN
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

INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (1, 'Engineering', 'ENG-01', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (2, 'Marketing', 'MKT-01', 'San Francisco', 2000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2020-01-15', 1, 'Full-Time');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 95000.00, '2019-05-20', 1, 'Full-Time');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, dept_id, status, total_estimated_hours, category) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'In-Progress', 2000, 'Infrastructure');
INSERT INTO tasks (task_id, proj_id, task_name, assigned_to, due_date, complexity_score, completion_percentage) VALUES (1001, 501, 'Database Setup', 101, '2023-03-01', 8, 50);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hourly_rate, assigned_date, is_lead) VALUES (9001, 501, 102, 'Lead Architect', 150.00, '2023-01-05', TRUE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE departments ADD COLUMN regional_manager_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (3, 'HR', 'HR-01', 'Chicago', 1000000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (4, 'Finance', 'FIN-01', 'Boston', 3000000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (5, 'Sales', 'SAL-01', 'Austin', 1500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 75000.00, '2021-02-10', 2, 'Full-Time');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status) VALUES (104, 'Bob', 'White', 'bob.w@corp.com', 72000.00, '2021-03-12', 3, 'Full-Time');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status) VALUES (105, 'Charlie', 'Green', 'charlie.g@corp.com', 92000.00, '2018-08-22', 4, 'Full-Time');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, dept_id, status, total_estimated_hours, category) VALUES (502, 'Marketing Campaign', '2023-06-01', '2023-09-30', 2, 2, 'Planning', 500, 'Marketing');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority, dept_id, status, total_estimated_hours, category) VALUES (503, 'Q3 Audits', '2023-07-01', '2023-07-31', 1, 4, 'Planning', 300, 'Financial');
INSERT INTO tasks (task_id, proj_id, task_name, assigned_to, due_date, complexity_score, completion_percentage) VALUES (1002, 502, 'Content Strategy', 103, '2023-06-15', 5, 0);
INSERT INTO tasks (task_id, proj_id, task_name, assigned_to, due_date, complexity_score, completion_percentage) VALUES (1003, 503, 'Tax Review', 105, '2023-07-15', 9, 0);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hourly_rate, assigned_date, is_lead) VALUES (9002, 502, 103, 'Lead Marketer', 80.00, '2023-06-01', TRUE);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_description, hourly_rate, assigned_date, is_lead) VALUES (9003, 503, 105, 'Lead Auditor', 120.00, '2023-07-01', TRUE);

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Full-Time';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN hourly_rate SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET NOT NULL;

UPDATE employees SET performance_rating = 5 WHERE salary > 90000;
UPDATE employees SET performance_rating = 4 WHERE salary <= 90000 AND salary > 80000;
UPDATE employees SET performance_rating = 3 WHERE salary <= 80000;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET is_urgent = TRUE WHERE complexity_score > 7;
UPDATE project_assignments SET billable_hours = 40.00 WHERE is_lead = TRUE;
UPDATE project_assignments SET billable_hours = 20.00 WHERE is_lead = FALSE;
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';
UPDATE employees SET status = 'Part-Time' WHERE emp_id = 104;
UPDATE projects SET priority = 1 WHERE proj_name LIKE '%Audit%';

GRANT ALL PRIVILEGES ON TABLE departments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_user;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor INT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;

UPDATE project_assignments SET overtime_eligible = TRUE WHERE role_description = 'Developer';
UPDATE project_assignments SET overtime_eligible = FALSE WHERE role_description = 'Manager';
UPDATE projects SET risk_factor = 5 WHERE priority = 1;
UPDATE projects SET risk_factor = 2 WHERE priority > 1;
UPDATE departments SET head_of_department_id = 101 WHERE dept_id = 1;
UPDATE departments SET head_of_department_id = 103 WHERE dept_id = 2;
UPDATE departments SET head_of_department_id = 105 WHERE dept_id = 4;
UPDATE employees SET city = 'New York' WHERE dept_id = 1;
UPDATE employees SET city = 'Chicago' WHERE dept_id = 3;
UPDATE employees SET city = 'Boston' WHERE dept_id = 4;