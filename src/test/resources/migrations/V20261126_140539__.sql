DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    branch_id INT REFERENCES company_branches(branch_id),
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255)
);

CREATE TABLE employee_details (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employee_details(emp_id),
    task_id INT REFERENCES project_tasks(task_id),
    hours_allocated INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON company_branches TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employee_details TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_admin;

GRANT SELECT ON company_branches TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_details TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE company_branches ADD COLUMN contact_number VARCHAR(50);
ALTER TABLE company_branches ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_wing VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);

INSERT INTO company_branches (branch_id, branch_name, region_code, established_date, is_active, contact_number, office_floor) VALUES (1, 'North HQ', 'NHQ', '2020-01-01', TRUE, '555-0100', 1);
INSERT INTO departments (dept_id, branch_id, dept_name, budget, manager_name, internal_code, building_wing) VALUES (1, 1, 'Engineering', 500000, 'Alice Smith', 'ENG-01', 'A');
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, phone_extension, emergency_contact) VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', '2021-05-15', 85000, 'Senior Developer', '101', 'Jane Doe');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, sponsor_name, department_owner_id) VALUES (500, 'Migration Alpha', '2023-01-01', '2024-01-01', 1, 'Corporate', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, deadline, status, priority_weight, estimated_hours) VALUES (1001, 500, 'Refactor DB', '2023-12-31 23:59:59', 'In Progress', 5, 120);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated, role_description, approval_status) VALUES (9001, 101, 1001, 40, 'Lead Backend', 'Approved');

UPDATE company_branches SET contact_number = '555-9999' WHERE branch_id = 1;
UPDATE departments SET budget = 600000 WHERE dept_id = 1;
UPDATE employee_details SET salary = 90000 WHERE emp_id = 101;
UPDATE projects SET priority_level = 2 WHERE project_id = 500;
UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1001;
UPDATE project_assignments SET approval_status = 'Finalized' WHERE assignment_id = 9001;

INSERT INTO company_branches (branch_id, branch_name, region_code, established_date, is_active, contact_number, office_floor) VALUES (2, 'South Office', 'SOQ', '2021-02-15', TRUE, '555-0200', 2);
INSERT INTO departments (dept_id, branch_id, dept_name, budget, manager_name, internal_code, building_wing) VALUES (2, 2, 'HR', 150000, 'Bob Brown', 'HR-02', 'B');
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, phone_extension, emergency_contact) VALUES (102, 2, 'Charlie', 'Davis', 'charlie.davis@example.com', '2022-03-10', 65000, 'Recruiter', '202', 'Sarah Davis');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, sponsor_name, department_owner_id) VALUES (501, 'HR Portal', '2023-06-01', '2024-06-01', 3, 'Internal', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, deadline, status, priority_weight, estimated_hours) VALUES (1002, 501, 'Setup Users', '2023-12-01 12:00:00', 'Pending', 2, 80);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated, role_description, approval_status) VALUES (9002, 102, 1002, 20, 'Coordinator', 'Pending');

UPDATE company_branches SET office_floor = 3 WHERE branch_id = 2;
UPDATE departments SET manager_name = 'Eve White' WHERE dept_id = 2;
UPDATE employee_details SET job_title = 'Senior Recruiter' WHERE emp_id = 102;
UPDATE projects SET priority_level = 1 WHERE project_id = 501;
UPDATE project_tasks SET priority_weight = 3 WHERE task_id = 1002;
UPDATE project_assignments SET hours_allocated = 25 WHERE assignment_id = 9002;

INSERT INTO company_branches (branch_id, branch_name, region_code, established_date, is_active, contact_number, office_floor) VALUES (3, 'East Office', 'EOQ', '2022-08-20', TRUE, '555-0300', 4);
INSERT INTO departments (dept_id, branch_id, dept_name, budget, manager_name, internal_code, building_wing) VALUES (3, 3, 'Marketing', 300000, 'Grace Kelly', 'MKT-03', 'C');
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, phone_extension, emergency_contact) VALUES (103, 3, 'Frank', 'Miller', 'frank.miller@example.com', '2023-01-05', 70000, 'SEO Specialist', '303', 'Helen Miller');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, sponsor_name, department_owner_id) VALUES (502, 'Campaign X', '2023-10-01', '2024-10-01', 1, 'CMO', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, deadline, status, priority_weight, estimated_hours) VALUES (1003, 502, 'Keyword Analysis', '2024-01-15 09:00:00', 'In Progress', 4, 150);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated, role_description, approval_status) VALUES (9003, 103, 1003, 50, 'Analyst', 'Approved');

UPDATE company_branches SET is_active = FALSE WHERE branch_id = 3;
UPDATE departments SET budget = 350000 WHERE dept_id = 3;
UPDATE employee_details SET salary = 75000 WHERE emp_id = 103;
UPDATE projects SET priority_level = 2 WHERE project_id = 502;
UPDATE project_tasks SET status = 'In Review' WHERE task_id = 1003;
UPDATE project_assignments SET role_description = 'Lead Analyst' WHERE assignment_id = 9003