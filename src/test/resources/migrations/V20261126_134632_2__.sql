DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_projects;
DROP USER IF EXISTS service_app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER,
    assigned_date DATE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON company_projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;

INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (1, 'Engineering', 500000.00, 101);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (2, 'Marketing', 250000.00, 102);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (3, 'Human Resources', 150000.00, 103);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (4, 'Sales', 300000.00, 104);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (5, 'Operations', 400000.00, 105);

INSERT INTO company_projects (project_id, project_name, start_date, status, department_id, priority_level) VALUES (10, 'Infrastructure Upgrade', '2023-01-01', 'Active', 1, 1);
INSERT INTO company_projects (project_id, project_name, start_date, status, department_id, priority_level) VALUES (11, 'Market Expansion', '2023-03-15', 'Planning', 2, 2);
INSERT INTO company_projects (project_id, project_name, start_date, status, department_id, priority_level) VALUES (12, 'Employee Portal', '2023-06-01', 'Active', 3, 3);
INSERT INTO company_projects (project_id, project_name, start_date, status, department_id, priority_level) VALUES (13, 'Global Sales Drive', '2023-07-20', 'Active', 4, 1);
INSERT INTO company_projects (project_id, project_name, start_date, status, department_id, priority_level) VALUES (14, 'Logistics Optimization', '2023-09-10', 'Planning', 5, 2);

INSERT INTO employee_profiles (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'asmith@example.com', '2020-01-15', 95000, 1);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bjones@example.com', '2021-02-20', 85000, 2);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Davis', 'cdavis@example.com', '2019-05-10', 75000, 3);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'Diana', 'Evans', 'devans@example.com', '2022-03-05', 90000, 4);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Edward', 'Frank', 'efrank@example.com', '2018-11-12', 105000, 5);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_status) VALUES (1001, 10, 'Server Migration', 101, '2023-12-01', 40, 35, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_status) VALUES (1002, 11, 'Ads Campaign', 102, '2023-12-15', 20, 0, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_status) VALUES (1003, 12, 'UI Updates', 103, '2024-01-10', 30, 5, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_status) VALUES (1004, 13, 'Lead Generation', 104, '2024-02-01', 50, 0, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, task_status) VALUES (1005, 14, 'Supply Chain Audit', 105, '2024-02-15', 60, 0, 'Pending');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, assigned_date) VALUES (501, 10, 101, 'Lead Engineer', 100, '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, assigned_date) VALUES (502, 11, 102, 'Manager', 80, '2023-03-15');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, assigned_date) VALUES (503, 12, 103, 'HR Specialist', 50, '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, assigned_date) VALUES (504, 13, 104, 'Sales Lead', 90, '2023-07-20');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, allocation_percentage, assigned_date) VALUES (505, 14, 105, 'Ops Manager', 100, '2023-09-10');

ALTER TABLE employee_profiles ADD COLUMN internal_rating INTEGER DEFAULT 5;
ALTER TABLE employee_profiles ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN office_location VARCHAR(100) DEFAULT 'Headquarters';
ALTER TABLE employee_profiles ADD COLUMN remote_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50) DEFAULT 'English';

UPDATE employee_profiles SET internal_rating = 10 WHERE emp_id = 101;
UPDATE employee_profiles SET internal_rating = 8 WHERE emp_id = 105;
UPDATE employee_profiles SET remote_eligible = TRUE WHERE emp_id = 103;
UPDATE employee_profiles SET certification_count = 3 WHERE emp_id = 101;
UPDATE employee_profiles SET certification_count = 1 WHERE emp_id = 102;
UPDATE employee_profiles SET certification_count = 2 WHERE emp_id = 103;
UPDATE employee_profiles SET certification_count = 5 WHERE emp_id = 104;
UPDATE employee_profiles SET certification_count = 4 WHERE emp_id = 105;

ALTER TABLE company_projects ADD COLUMN external_funding NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE company_projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE company_projects ADD COLUMN technical_debt_score INTEGER DEFAULT 0;
ALTER TABLE company_projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN primary_technology VARCHAR(100);

UPDATE company_projects SET external_funding = 50000.00 WHERE project_id = 10;
UPDATE company_projects SET external_funding = 100000.00 WHERE project_id = 11;
UPDATE company_projects SET compliance_flag = TRUE WHERE project_id = 12;
UPDATE company_projects SET technical_debt_score = 10 WHERE project_id = 10;
UPDATE company_projects SET technical_debt_score = 2 WHERE project_id = 13;
UPDATE company_projects SET project_sponsor = 'Board' WHERE project_id = 10;
UPDATE company_projects SET project_sponsor = 'VP Marketing' WHERE project_id = 11;
UPDATE company_projects SET primary_technology = 'PostgreSQL' WHERE project_id = 10;
UPDATE company_projects SET primary_technology = 'Java' WHERE project_id = 12;
UPDATE company_projects SET primary_technology = 'Python' WHERE project_id = 14;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'Low';
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority_label = 'Critical' WHERE task_id = 1003;
UPDATE project_tasks SET is_billable = FALSE WHERE task_id = 1005;
UPDATE project_tasks SET review_required = TRUE WHERE task_id = 1001;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1001;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 1003;
UPDATE project_tasks SET complexity_score = 4 WHERE task_id = 1005;
UPDATE project_tasks SET dependency_task_id = 1001 WHERE task_id = 1003;
UPDATE project_tasks SET dependency_task_id = 1002 WHERE task_id = 1004;

ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_auditor_id INTEGER;

UPDATE departments SET regional_headquarters = 'New York' WHERE dept_id = 1;
UPDATE departments SET regional_headquarters = 'London' WHERE dept_id = 2;
UPDATE departments SET regional_headquarters = 'Tokyo' WHERE dept_id = 3;
UPDATE departments SET regional_headquarters = 'Berlin' WHERE dept_id = 4;
UPDATE departments SET regional_headquarters = 'San Francisco' WHERE dept_id = 5;
UPDATE departments SET cost_center_code = 'CC-100' WHERE dept_id = 1;
UPDATE departments SET cost_center_code = 'CC-200' WHERE dept_id = 2;
UPDATE departments SET cost_center_code = 'CC-300' WHERE dept_id = 3;
UPDATE departments SET cost_center_code = 'CC-400' WHERE dept_id = 4;
UPDATE departments SET cost_center_code = 'CC-500' WHERE dept_id = 5;
UPDATE departments SET department_head_email = 'head1@company.com' WHERE dept_id = 1;
UPDATE departments SET department_head_email = 'head2@company.com' WHERE dept_id = 2;
UPDATE departments SET department_head_email = 'head3@company.com' WHERE dept_id = 3;
UPDATE departments SET department_head_email = 'head4@company.com' WHERE dept_id = 4;
UPDATE departments SET department_head_email = 'head5@company.com' WHERE dept_id = 5;