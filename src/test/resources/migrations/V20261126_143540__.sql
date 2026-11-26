DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE company_branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    established_date DATE,
    internal_code VARCHAR(50)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    branch_id INT REFERENCES company_branches(branch_id),
    budget_allocation NUMERIC(15, 2),
    head_count INT,
    operational_status VARCHAR(50)
);

CREATE TABLE employee_profiles (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    salary_grade INT,
    is_active BOOLEAN
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    manager_id INT REFERENCES employee_profiles(emp_id),
    total_budget NUMERIC(15, 2),
    priority_level INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employee_profiles(emp_id),
    due_date DATE,
    completion_percentage INT,
    estimated_hours INT,
    actual_hours INT,
    priority_order INT,
    is_milestone BOOLEAN
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT manager_role TO app_user;

INSERT INTO company_branches (branch_id, branch_name, location_city, established_date, internal_code) VALUES (1, 'Headquarters', 'New York', '2000-01-01', 'HQ-001');
INSERT INTO company_branches (branch_id, branch_name, location_city, established_date, internal_code) VALUES (2, 'West Branch', 'San Francisco', '2005-06-15', 'WB-002');
INSERT INTO company_branches (branch_id, branch_name, location_city, established_date, internal_code) VALUES (3, 'East Branch', 'Boston', '2010-12-01', 'EB-003');

INSERT INTO departments (dept_id, dept_name, branch_id, budget_allocation, head_count, operational_status) VALUES (10, 'Engineering', 1, 5000000.00, 50, 'Active');
INSERT INTO departments (dept_id, dept_name, branch_id, budget_allocation, head_count, operational_status) VALUES (20, 'Sales', 2, 2000000.00, 30, 'Active');
INSERT INTO departments (dept_id, dept_name, branch_id, budget_allocation, head_count, operational_status) VALUES (30, 'Marketing', 3, 1500000.00, 20, 'Active');

INSERT INTO employee_profiles (emp_id, first_name, last_name, email_address, hire_date, dept_id, job_title, salary_grade, is_active) VALUES (1001, 'Alice', 'Smith', 'alice.smith@company.com', '2015-03-10', 10, 'Director', 10, TRUE);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email_address, hire_date, dept_id, job_title, salary_grade, is_active) VALUES (1002, 'Bob', 'Johnson', 'bob.johnson@company.com', '2016-04-12', 10, 'Senior Engineer', 8, TRUE);
INSERT INTO employee_profiles (emp_id, first_name, last_name, email_address, hire_date, dept_id, job_title, salary_grade, is_active) VALUES (1003, 'Charlie', 'Brown', 'charlie.brown@company.com', '2018-07-20', 20, 'Sales Rep', 5, TRUE);

INSERT INTO projects (project_id, project_name, start_date, deadline, manager_id, total_budget, priority_level) VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 1001, 1000000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, deadline, manager_id, total_budget, priority_level) VALUES (501, 'Database Refactor', '2023-02-01', '2024-06-01', 1002, 500000.00, 2);

INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (500, 1002, 'Lead Backend', '2023-01-05');
INSERT INTO project_members (project_id, emp_id, role_description, assignment_date) VALUES (501, 1001, 'Technical Advisor', '2023-02-05');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, estimated_hours, actual_hours, priority_order, is_milestone) VALUES (500, 'Design Schema', 1002, '2023-03-01', 100, 40, 35, 1, TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, estimated_hours, actual_hours, priority_order, is_milestone) VALUES (500, 'Implement Auth', 1002, '2023-05-01', 50, 120, 60, 2, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completion_percentage, estimated_hours, actual_hours, priority_order, is_milestone) VALUES (501, 'Cleanup Old Data', 1001, '2023-06-01', 10, 200, 20, 1, FALSE);

ALTER TABLE employee_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE employee_profiles ADD COLUMN security_level INT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(100)[];
ALTER TABLE company_branches ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE projects ADD COLUMN review_cycle_days INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;

UPDATE project_tasks SET difficulty_rating = 5 WHERE task_id = 1;
UPDATE project_tasks SET difficulty_rating = 8 WHERE task_id = 2;
UPDATE project_tasks SET difficulty_rating = 3 WHERE task_id = 3;

UPDATE projects SET status = 'In Progress' WHERE project_id = 500;
UPDATE projects SET status = 'Planning' WHERE project_id = 501;

UPDATE employee_profiles SET security_level = 1 WHERE emp_id = 1001;
UPDATE employee_profiles SET security_level = 2 WHERE emp_id = 1002;
UPDATE employee_profiles SET security_level = 3 WHERE emp_id = 1003;

UPDATE company_branches SET contact_person = 'John Doe' WHERE branch_id = 1;
UPDATE company_branches SET contact_person = 'Jane Roe' WHERE branch_id = 2;
UPDATE company_branches SET contact_person = 'Bill Gates' WHERE branch_id = 3;

UPDATE departments SET internal_phone_ext = '1001' WHERE dept_id = 10;
UPDATE departments SET internal_phone_ext = '2001' WHERE dept_id = 20;
UPDATE departments SET internal_phone_ext = '3001' WHERE dept_id = 30;

UPDATE project_members SET hours_allocated = 100 WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 50 WHERE member_id = 2;

UPDATE projects SET project_tags = ARRAY['tech', 'cloud', 'migration'] WHERE project_id = 500;
UPDATE projects SET project_tags = ARRAY['db', 'sql'] WHERE project_id = 501;

UPDATE projects SET review_cycle_days = 30 WHERE project_id = 500;
UPDATE projects SET review_cycle_days = 14 WHERE project_id = 501;

UPDATE project_tasks SET error_log = 'None' WHERE task_id = 1;
UPDATE project_tasks SET error_log = 'Latency issues observed' WHERE task_id = 2;
UPDATE project_tasks SET error_log = 'Dependency missing' WHERE task_id = 3;

ALTER TABLE employee_profiles ADD COLUMN termination_date DATE;
ALTER TABLE employee_profiles ADD COLUMN manager_emp_id INT;
ALTER TABLE company_branches ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN physical_location_zone VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN supervisor_id INT;
ALTER TABLE projects ADD COLUMN primary_client VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE company_branches ADD COLUMN max_occupancy INT;

UPDATE company_branches SET facility_manager = 'Robert' WHERE branch_id = 1;
UPDATE company_branches SET facility_manager = 'Susan' WHERE branch_id = 2;
UPDATE company_branches SET facility_manager = 'Mike' WHERE branch_id = 3;

UPDATE departments SET physical_location_zone = 'A1' WHERE dept_id = 10;
UPDATE departments SET physical_location_zone = 'B2' WHERE dept_id = 20;
UPDATE departments SET physical_location_zone = 'C3' WHERE dept_id = 30;

UPDATE projects SET primary_client = 'ACME Corp' WHERE project_id = 500;
UPDATE projects SET primary_client = 'Global Solutions' WHERE project_id = 501;

UPDATE project_members SET is_remote = TRUE WHERE member_id = 1;
UPDATE project_members SET is_remote = FALSE WHERE member_id = 2;

UPDATE company_branches SET max_occupancy = 500 WHERE branch_id = 1;
UPDATE company_branches SET max_occupancy = 300 WHERE branch_id = 2;
UPDATE company_branches SET max_occupancy = 250 WHERE branch_id = 3;

UPDATE project_tasks SET last_updated = CURRENT_TIMESTAMP WHERE task_id = 1;
UPDATE project_tasks SET last_updated = CURRENT_TIMESTAMP WHERE task_id = 2;
UPDATE project_tasks SET last_updated = CURRENT_TIMESTAMP WHERE task_id = 3;

UPDATE employee_profiles SET clearance_code = 'RED-1' WHERE emp_id = 1001;
UPDATE employee_profiles SET clearance_code = 'BLUE-2' WHERE emp_id = 1002;
UPDATE employee_profiles SET clearance_code = 'GREEN-3' WHERE emp_id = 1003;

UPDATE employee_profiles SET manager_emp_id = 1001 WHERE emp_id = 1002;
UPDATE employee_profiles SET manager_emp_id = 1001 WHERE emp_id = 1003;

UPDATE project_tasks SET supervisor_id = 1001 WHERE task_id = 1;
UPDATE project_tasks SET supervisor_id = 1002 WHERE task_id = 2;
UPDATE project_tasks SET supervisor_id = 1002 WHERE task_id = 3