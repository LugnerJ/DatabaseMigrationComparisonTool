DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_name VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Finance', 'Building E', 400000.00, CURRENT_TIMESTAMP);

INSERT INTO employee_details VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employee_details VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2020-02-20', 75000, 1);
INSERT INTO employee_details VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 65000, 2);
INSERT INTO employee_details VALUES (104, 'David', 'Miller', 'david@company.com', '2021-05-12', 70000, 4);
INSERT INTO employee_details VALUES (105, 'Eve', 'Davis', 'eve@company.com', '2022-01-05', 90000, 5);

INSERT INTO projects VALUES (1, 'Infrastructure Upgrade', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (2, 'Market Campaign', '2023-02-01', '2023-06-01', 2);
INSERT INTO projects VALUES (3, 'Recruitment Portal', '2023-03-01', '2023-09-01', 3);
INSERT INTO projects VALUES (4, 'Global Sales Expansion', '2023-04-01', '2024-04-01', 1);
INSERT INTO projects VALUES (5, 'Audit Automation', '2023-05-01', '2023-11-01', 2);

INSERT INTO project_tasks VALUES (1001, 1, 'Server migration', 101, 'In Progress', '2023-06-01');
INSERT INTO project_tasks VALUES (1002, 1, 'Network security', 102, 'Pending', '2023-07-01');
INSERT INTO project_tasks VALUES (1003, 2, 'Ad creative design', 103, 'Completed', '2023-05-15');
INSERT INTO project_tasks VALUES (1004, 4, 'Lead qualification', 104, 'New', '2023-08-01');
INSERT INTO project_tasks VALUES (1005, 5, 'Reporting module', 105, 'In Progress', '2023-09-01');

INSERT INTO project_assignments VALUES (5001, 101, 1, 40, 'Lead Engineer');
INSERT INTO project_assignments VALUES (5002, 102, 1, 30, 'Systems Admin');
INSERT INTO project_assignments VALUES (5003, 103, 2, 20, 'Designer');
INSERT INTO project_assignments VALUES (5004, 104, 4, 35, 'Sales Exec');
INSERT INTO project_assignments VALUES (5005, 105, 5, 25, 'Financial Analyst');

ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(500);
ALTER TABLE employee_details ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(200);

-- Extended dummy entries to reach length requirements
INSERT INTO departments VALUES (6, 'Operations', 'Building F', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (7, 'Research', 'Building G', 600000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (8, 'Support', 'Building H', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (9, 'Security', 'Building I', 350000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (10, 'Legal', 'Building J', 200000.00, CURRENT_TIMESTAMP);

INSERT INTO employee_details VALUES (106, 'Frank', 'Wilson', 'frank@company.com', '2022-02-01', 72000, 6);
INSERT INTO employee_details VALUES (107, 'Grace', 'Thomas', 'grace@company.com', '2022-03-01', 95000, 7);
INSERT INTO employee_details VALUES (108, 'Heidi', 'White', 'heidi@company.com', '2022-04-01', 55000, 8);
INSERT INTO employee_details VALUES (109, 'Ivan', 'Harris', 'ivan@company.com', '2022-05-01', 78000, 9);
INSERT INTO employee_details VALUES (110, 'Judy', 'Martin', 'judy@company.com', '2022-06-01', 82000, 10);

INSERT INTO projects VALUES (6, 'Logistics Optimization', '2023-06-01', '2024-06-01', 2);
INSERT INTO projects VALUES (7, 'AI Research', '2023-07-01', '2025-01-01', 1);
INSERT INTO projects VALUES (8, 'Customer Service Portal', '2023-08-01', '2023-12-01', 3);
INSERT INTO projects VALUES (9, 'Perimeter Security', '2023-09-01', '2024-09-01', 1);
INSERT INTO projects VALUES (10, 'Compliance Check', '2023-10-01', '2024-03-01', 2)