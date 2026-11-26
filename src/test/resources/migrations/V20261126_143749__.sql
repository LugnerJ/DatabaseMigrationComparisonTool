DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_projects (
    proj_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES department_projects(proj_id),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    item_name VARCHAR(255),
    quantity INTEGER,
    last_maintenance DATE
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    score INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES department_projects(proj_id),
    assigned_date DATE,
    role_description VARCHAR(255)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_resources TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON department_projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 1000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 2500000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000.00, TRUE);
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-05', 75000.00, TRUE);

INSERT INTO department_projects VALUES (501, 1, 'System Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO department_projects VALUES (502, 1, 'Security Patching', '2023-06-01', '2023-09-01', 2);
INSERT INTO department_projects VALUES (503, 3, 'Social Media Campaign', '2023-02-01', '2023-08-01', 3);

INSERT INTO project_milestones VALUES (901, 501, 'Data Backup', '2023-02-01', TRUE);
INSERT INTO project_milestones VALUES (902, 501, 'Schema Creation', '2023-03-01', FALSE);
INSERT INTO project_milestones VALUES (903, 502, 'Vulnerability Assessment', '2023-06-15', FALSE);

INSERT INTO department_resources VALUES (701, 1, 'Server Rack A', 5, '2023-01-10');
INSERT INTO department_resources VALUES (702, 1, 'Workstation', 20, '2023-01-15');
INSERT INTO department_resources VALUES (703, 2, 'Printer', 2, '2023-02-20');

INSERT INTO employee_performance VALUES (1, 101, '2023-01-01', 95, 'Excellent performance');
INSERT INTO employee_performance VALUES (2, 102, '2023-01-01', 98, 'Outstanding leader');
INSERT INTO employee_performance VALUES (3, 103, '2023-01-01', 88, 'Great communication');

INSERT INTO project_assignments VALUES (1001, 101, 501, '2023-01-02', 'Lead Developer');
INSERT INTO project_assignments VALUES (1002, 102, 501, '2023-01-02', 'Architect');
INSERT INTO project_assignments VALUES (1003, 103, 503, '2023-02-05', 'Coordinator');

ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE department_projects ADD COLUMN IF NOT EXISTS status VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS supplier VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS assigned_to INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated INTEGER;

UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-001' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE department_projects SET status = 'IN_PROGRESS' WHERE proj_id = 501;
UPDATE department_projects SET status = 'NOT_STARTED' WHERE proj_id = 502;
UPDATE department_projects SET status = 'IN_PROGRESS' WHERE proj_id = 503;

UPDATE department_resources SET supplier = 'Global Tech' WHERE resource_id = 701;
UPDATE department_resources SET supplier = 'Local Office' WHERE resource_id = 702;
UPDATE department_resources SET supplier = 'Office Pro' WHERE resource_id = 703;

UPDATE employee_performance SET reviewer_id = 102 WHERE performance_id = 1;
UPDATE employee_performance SET reviewer_id = 102 WHERE performance_id = 2;
UPDATE employee_performance SET reviewer_id = 101 WHERE performance_id = 3;

UPDATE project_milestones SET assigned_to = 101 WHERE milestone_id = 901;
UPDATE project_milestones SET assigned_to = 102 WHERE milestone_id = 902;
UPDATE project_milestones SET assigned_to = 101 WHERE milestone_id = 903;

UPDATE project_assignments SET hours_allocated = 40 WHERE assignment_id = 1001;
UPDATE project_assignments SET hours_allocated = 35 WHERE assignment_id = 1002;
UPDATE project_assignments SET hours_allocated = 20 WHERE assignment_id = 1003;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE department_projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS cost_per_unit NUMERIC(10, 2);
ALTER TABLE employee_performance ADD COLUMN IF NOT EXISTS feedback_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS priority VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS task_category VARCHAR(50);

UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE departments SET region = 'South' WHERE dept_id = 2;
UPDATE departments SET region = 'East' WHERE dept_id = 3;

UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'System Architect' WHERE emp_id = 102;
UPDATE employees SET job_title = 'HR Manager' WHERE emp_id = 103;

UPDATE department_projects SET client_name = 'Internal' WHERE proj_id = 501;
UPDATE department_projects SET client_name = 'Internal' WHERE proj_id = 502;
UPDATE department_projects SET client_name = 'External Client A' WHERE proj_id = 503;

UPDATE department_resources SET cost_per_unit = 1500.00 WHERE resource_id = 701;
UPDATE department_resources SET cost_per_unit = 800.00 WHERE resource_id = 702;
UPDATE department_resources SET cost_per_unit = 200.00 WHERE resource_id = 703;

UPDATE employee_performance SET feedback_status = 'DRAFT' WHERE performance_id = 1;
UPDATE employee_performance SET feedback_status = 'FINAL' WHERE performance_id = 2;
UPDATE employee_performance SET feedback_status = 'PENDING' WHERE performance_id = 3;

UPDATE project_milestones SET priority = 'HIGH' WHERE milestone_id = 901;
UPDATE project_milestones SET priority = 'MEDIUM' WHERE milestone_id = 902;
UPDATE project_milestones SET priority = 'LOW' WHERE milestone_id = 903;

UPDATE project_assignments SET task_category = 'Development' WHERE assignment_id = 1001;
UPDATE project_assignments SET task_category = 'Design' WHERE assignment_id = 1002;
UPDATE project_assignments SET task_category = 'Management' WHERE assignment_id = 1003;