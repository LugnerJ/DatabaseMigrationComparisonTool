DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    founded_year INT,
    hq_location TEXT,
    tax_id TEXT UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    floor_number INT,
    manager_name TEXT
);

CREATE TABLE employee_profiles (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary INT,
    job_title TEXT,
    performance_score INT,
    last_review_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    budget_allocated INT,
    status TEXT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    hours_allocated INT,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INT,
    estimated_days INT,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

GRANT SELECT ON companies TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employee_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

INSERT INTO companies (company_id, name, industry, founded_year, hq_location, tax_id) VALUES (1, 'TechGlobal', 'Software', 2010, 'Berlin', 'DE123456');
INSERT INTO departments (dept_id, company_id, dept_name, budget, floor_number, manager_name) VALUES (1, 1, 'Development', 500000, 2, 'Alice Smith');
INSERT INTO employee_profiles (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_score) VALUES (1, 1, 'John', 'Doe', 'john.doe@tech.de', '2020-01-15', 75000, 'Developer', 5);
INSERT INTO projects (project_id, dept_id, project_name, start_date, deadline, budget_allocated, status) VALUES (1, 1, 'Migration V2', '2023-01-01', '2024-01-01', 100000, 'In Progress');
INSERT INTO project_members (member_id, project_id, emp_id, role_description, hours_allocated, is_lead) VALUES (1, 1, 1, 'Lead Architect', 40, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_days, is_completed, notes) VALUES (1, 1, 'Database Design', 1, 10, FALSE, 'Critical path');

UPDATE employee_profiles SET salary = salary + 5000 WHERE performance_score > 4;
UPDATE projects SET status = 'Completed' WHERE deadline < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE companies SET hq_location = 'Munich' WHERE company_id = 1;
UPDATE departments SET budget = budget + 10000 WHERE dept_name = 'Development';
UPDATE project_members SET hours_allocated = 50 WHERE is_lead = TRUE;

INSERT INTO companies (company_id, name, industry, founded_year, hq_location, tax_id) VALUES (2, 'FinanceGroup', 'Banking', 1995, 'Frankfurt', 'DE987654');
INSERT INTO departments (dept_id, company_id, dept_name, budget, floor_number, manager_name) VALUES (2, 2, 'Accounting', 300000, 5, 'Bob Brown');
INSERT INTO employee_profiles (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_score) VALUES (2, 2, 'Jane', 'Roe', 'jane.roe@finance.de', '2019-05-20', 85000, 'Accountant', 4);
INSERT INTO projects (project_id, dept_id, project_name, start_date, deadline, budget_allocated, status) VALUES (2, 2, 'Audit 2024', '2024-02-01', '2024-12-31', 200000, 'Planning');
INSERT INTO project_members (member_id, project_id, emp_id, role_description, hours_allocated, is_lead) VALUES (2, 2, 2, 'Lead Auditor', 30, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_days, is_completed, notes) VALUES (2, 2, 'Risk Assessment', 2, 20, FALSE, 'Required');

UPDATE employee_profiles SET job_title = 'Senior Developer' WHERE emp_id = 1;
UPDATE projects SET priority_level = 'High' WHERE project_id = 1;
UPDATE project_tasks SET notes = 'Completed on time' WHERE task_id = 1;
UPDATE companies SET industry = 'FinTech' WHERE company_id = 2;
UPDATE departments SET internal_code = 'FIN-01' WHERE dept_id = 2;
UPDATE project_members SET join_date = '2023-02-01' WHERE member_id = 1;
UPDATE project_tasks SET due_date = '2024-12-01' WHERE task_id = 2;

INSERT INTO companies (company_id, name, industry, founded_year, hq_location, tax_id) VALUES (3, 'RetailFast', 'Logistics', 2015, 'Hamburg', 'DE112233');
INSERT INTO departments (dept_id, company_id, dept_name, budget, floor_number, manager_name) VALUES (3, 3, 'SupplyChain', 150000, 1, 'Charlie Day');
INSERT INTO employee_profiles (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title, performance_score) VALUES (3, 3, 'Sam', 'Black', 'sam.black@retail.de', '2021-11-11', 55000, 'Logistics Officer', 3);
INSERT INTO projects (project_id, dept_id, project_name, start_date, deadline, budget_allocated, status) VALUES (3, 3, 'Fleet Management', '2024-03-01', '2024-09-01', 50000, 'Active');
INSERT INTO project_members (member_id, project_id, emp_id, role_description, hours_allocated, is_lead) VALUES (3, 3, 3, 'Member', 20, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_days, is_completed, notes) VALUES (3, 3, 'Vehicle Check', 3, 5, TRUE, 'Routine');

UPDATE employee_profiles SET secondary_email = 'sam.black@external.de' WHERE emp_id = 3;
UPDATE projects SET priority_level = 'Medium' WHERE project_id = 3;
UPDATE project_tasks SET due_date = '2024-09-01' WHERE task_id = 3;
UPDATE companies SET is_active = FALSE WHERE company_id = 3;
UPDATE departments SET internal_code = 'SC-01' WHERE dept_id = 3;
UPDATE project_members SET join_date = '2024-03-05' WHERE member_id = 3;
UPDATE project_tasks SET notes = 'Verified' WHERE task_id = 3;

ALTER TABLE companies ADD COLUMN category TEXT;
ALTER TABLE departments ADD COLUMN office_building TEXT;
ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INT;

UPDATE companies SET category = 'Enterprise' WHERE company_id = 1;
UPDATE departments SET office_building = 'Building A' WHERE dept_id = 1;
UPDATE employee_profiles SET remote_work_eligibility = TRUE WHERE emp_id = 1;
UPDATE projects SET documentation_link = 'https://docs.local/1' WHERE project_id = 1;
UPDATE project_members SET emergency_contact = 'Jane Doe' WHERE member_id = 1;
UPDATE project_tasks SET owner_id = 1 WHERE task_id = 1;

UPDATE companies SET category = 'Medium Enterprise' WHERE company_id = 2;
UPDATE departments SET office_building = 'Building B' WHERE dept_id = 2;
UPDATE employee_profiles SET remote_work_eligibility = FALSE WHERE emp_id = 2;
UPDATE projects SET documentation_link = 'https://docs.local/2' WHERE project_id = 2;
UPDATE project_members SET emergency_contact = 'John Doe' WHERE member_id = 2;
UPDATE project_tasks SET owner_id = 2 WHERE task_id = 2;

UPDATE companies SET category = 'Small Business' WHERE company_id = 3;
UPDATE departments SET office_building = 'Building C' WHERE dept_id = 3;
UPDATE employee_profiles SET remote_work_eligibility = TRUE WHERE emp_id = 3;
UPDATE projects SET documentation_link = 'https://docs.local/3' WHERE project_id = 3;
UPDATE project_members SET emergency_contact = 'Pat White' WHERE member_id = 3;
UPDATE project_tasks SET owner_id = 3 WHERE task_id = 3;

ALTER TABLE companies ADD COLUMN risk_rating INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE project_members ADD COLUMN vacation_days INT;
ALTER TABLE project_tasks ADD COLUMN severity_level TEXT;

UPDATE companies SET risk_rating = 1 WHERE company_id = 1;
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_id = 1;
UPDATE employee_profiles SET skill_set = 'Java, SQL, Docker' WHERE emp_id = 1;
UPDATE projects SET complexity_score = 8 WHERE project_id = 1;
UPDATE project_members SET vacation_days = 25 WHERE member_id = 1;
UPDATE project_tasks SET severity_level = 'High' WHERE task_id = 1;

UPDATE companies SET risk_rating = 2 WHERE company_id = 2;
UPDATE departments SET is_remote_friendly = FALSE WHERE dept_id = 2;
UPDATE employee_profiles SET skill_set = 'Accounting, Excel, ERP' WHERE emp_id = 2;
UPDATE projects SET complexity_score = 6 WHERE project_id = 2;
UPDATE project_members SET vacation_days = 22 WHERE member_id = 2;
UPDATE project_tasks SET severity_level = 'Medium' WHERE task_id = 2;

UPDATE companies SET risk_rating = 3 WHERE company_id = 3;
UPDATE departments SET is_remote_friendly = TRUE WHERE dept_id = 3;
UPDATE employee_profiles SET skill_set = 'Logistics, SAP' WHERE emp_id = 3;
UPDATE projects SET complexity_score = 4 WHERE project_id = 3;
UPDATE project_members SET vacation_days = 20 WHERE member_id = 3;
UPDATE project_tasks SET severity_level = 'Low' WHERE task_id = 3;

ALTER TABLE companies ADD COLUMN last_updated_by TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE employee_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN assigned_department_id INT;

UPDATE companies SET last_updated_by = 'admin' WHERE company_id = 1;
UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE employee_profiles SET preferred_language = 'English' WHERE emp_id = 1;
UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE project_members SET active_status = TRUE WHERE member_id = 1;
UPDATE project_tasks SET assigned_department_id = 1 WHERE task_id = 1;

UPDATE companies SET last_updated_by = 'admin' WHERE company_id = 2;
UPDATE departments SET region = 'Central' WHERE dept_id = 2;
UPDATE employee_profiles SET preferred_language = 'German' WHERE emp_id = 2;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;
UPDATE project_members SET active_status = TRUE WHERE member_id = 2;
UPDATE project_tasks SET assigned_department_id = 2 WHERE task_id = 2;

UPDATE companies SET last_updated_by = 'admin' WHERE company_id = 3;
UPDATE departments SET region = 'South' WHERE dept_id = 3;
UPDATE employee_profiles SET preferred_language = 'English' WHERE emp_id = 3;
UPDATE projects SET manager_id = 3 WHERE project_id = 3;
UPDATE project_members SET active_status = TRUE WHERE member_id = 3;
UPDATE project_tasks SET assigned_department_id = 3 WHERE task_id = 3