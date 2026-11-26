DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'San Francisco', 250000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Chicago', 150000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 'Los Angeles', 300000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Finance', 'Austin', 400000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 'Senior Developer');
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 75000.00, 'Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, '2019-11-05', 65000.00, 'Manager');
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana@company.com', 3, '2022-07-19', 60000.00, 'HR Specialist');
INSERT INTO employees VALUES (105, 'Edward', 'Miller', 'edward@company.com', 4, '2018-05-12', 70000.00, 'Sales Rep');

INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects VALUES (11, 'Mobile App', '2023-02-01', '2023-11-30', 2, 'Active');
INSERT INTO projects VALUES (12, 'Security Audit', '2023-06-01', '2023-09-30', 1, 'Pending');
INSERT INTO projects VALUES (13, 'Website Redesign', '2023-04-01', '2023-10-31', 3, 'Active');
INSERT INTO projects VALUES (14, 'Customer CRM', '2023-05-01', '2023-12-01', 2, 'Active');

INSERT INTO project_tasks VALUES (1001, 10, 'Setup environment', 101, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (1002, 10, 'Data migration', 101, '2023-05-01', FALSE);
INSERT INTO project_tasks VALUES (1003, 11, 'UI design', 102, '2023-03-01', TRUE);
INSERT INTO project_tasks VALUES (1004, 11, 'API integration', 102, '2023-06-01', FALSE);
INSERT INTO project_tasks VALUES (1005, 12, 'Risk assessment', 103, '2023-07-01', FALSE);

INSERT INTO project_assignments VALUES (1, 101, 10, 'Lead', 160);
INSERT INTO project_assignments VALUES (2, 102, 11, 'Developer', 120);
INSERT INTO project_assignments VALUES (3, 103, 12, 'Manager', 40);
INSERT INTO project_assignments VALUES (4, 104, 13, 'HR Coordinator', 20);
INSERT INTO project_assignments VALUES (5, 105, 14, 'Sales Lead', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 103 WHERE dept_id = 2;
UPDATE departments SET manager_id = 104 WHERE dept_id = 3;
UPDATE departments SET manager_id = 105 WHERE dept_id = 4;
UPDATE departments SET manager_id = 101 WHERE dept_id = 5;

UPDATE employees SET phone_number = '555-0101', office_room = 'A1' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', office_room = 'A2' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', office_room = 'B1' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', office_room = 'C1' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', office_room = 'D1' WHERE emp_id = 105;

UPDATE projects SET client_name = 'TechCorp', budget_estimate = 50000.00 WHERE project_id = 10;
UPDATE projects SET client_name = 'AppSol', budget_estimate = 30000.00 WHERE project_id = 11;
UPDATE projects SET client_name = 'SecureNet', budget_estimate = 20000.00 WHERE project_id = 12;
UPDATE projects SET client_name = 'WebDesign', budget_estimate = 15000.00 WHERE project_id = 13;
UPDATE projects SET client_name = 'CRMPros', budget_estimate = 40000.00 WHERE project_id = 14;