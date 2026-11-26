DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    department_owner INTEGER REFERENCES departments(dept_id),
    project_status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 2500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Human Resources', 'Building C', 1000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 3000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (5, 'Finance', 'Building E', 1500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, base_salary, role_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000.00, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, base_salary, role_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 1, 88000.00, 'Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, base_salary, role_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-01', 2, 75000.00, 'Coordinator');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, base_salary, role_title) VALUES (104, 'David', 'Wilson', 'david@company.com', '2018-11-10', 4, 82000.00, 'Account Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, base_salary, role_title) VALUES (105, 'Eve', 'Davis', 'eve@company.com', '2022-02-14', 5, 92000.00, 'Financial Analyst');
INSERT INTO projects (project_id, project_name, priority_level, department_owner, project_status) VALUES (1, 'Infrastructure Upgrade', 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, priority_level, department_owner, project_status) VALUES (2, 'Q3 Campaign', 2, 2, 'Planned');
INSERT INTO projects (project_id, project_name, priority_level, department_owner, project_status) VALUES (3, 'Annual Budget Review', 1, 5, 'Started');
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (1001, 1, 'Server Migrations', 'Move data to cloud', 120.00);
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (1002, 1, 'Network Security', 'Configure firewalls', 80.00);
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (1003, 2, 'Content Strategy', 'Define social media strategy', 40.00);
INSERT INTO project_tasks (task_id, project_id, task_name, description, estimated_hours) VALUES (1004, 3, 'Revenue Projections', 'Draft Q4 revenue forecast', 60.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (1, 101, 1001, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (2, 102, 1002, 'Security Analyst');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (3, 103, 1003, 'Content Writer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (4, 105, 1004, 'Lead Financial Planner');
ALTER TABLE employees ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_spent NUMERIC(6,2) DEFAULT 0.00;
UPDATE employees SET seniority_years = 4 WHERE emp_id = 101;
UPDATE employees SET seniority_years = 5 WHERE emp_id = 102;
UPDATE employees SET seniority_years = 3 WHERE emp_id = 103;
UPDATE employees SET seniority_years = 6 WHERE emp_id = 104;
UPDATE employees SET seniority_years = 2 WHERE emp_id = 105;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'FIN-05' WHERE dept_id = 5;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 3;
UPDATE project_tasks SET priority_label = 'Critical' WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1002;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 1003;
UPDATE project_tasks SET priority_label = 'Critical' WHERE task_id = 1004;
UPDATE project_assignments SET completion_status = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET completion_status = FALSE WHERE assignment_id = 2;
UPDATE project_assignments SET completion_status = FALSE WHERE assignment_id = 3;
UPDATE project_assignments SET completion_status = FALSE WHERE assignment_id = 4;
ALTER TABLE employees ALTER COLUMN base_salary SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN emp_id SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET DEFAULT 'not_provided@company.com';
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN project_status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General Task';
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_comments TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_id INTEGER;
UPDATE employees SET last_review_date = '2023-12-01' WHERE emp_id = 101;
UPDATE employees SET last_review_date = '2023-11-15' WHERE emp_id = 102;
UPDATE employees SET last_review_date = '2023-10-20' WHERE emp_id = 103;
UPDATE employees SET last_review_date = '2023-09-05' WHERE emp_id = 104;
UPDATE employees SET last_review_date = '2023-08-12' WHERE emp_id = 105;
UPDATE departments SET region_zone = 'North' WHERE dept_id = 1;
UPDATE departments SET region_zone = 'South' WHERE dept_id = 2;
UPDATE departments SET region_zone = 'East' WHERE dept_id = 3;
UPDATE departments SET region_zone = 'West' WHERE dept_id = 4;
UPDATE departments SET region_zone = 'Global' WHERE dept_id = 5;
UPDATE projects SET target_market = 'Internal' WHERE project_id = 1;
UPDATE projects SET target_market = 'Public' WHERE project_id = 2;
UPDATE projects SET target_market = 'Financial' WHERE project_id = 3;
UPDATE project_tasks SET technical_debt_score = 5 WHERE task_id = 1001;
UPDATE project_tasks SET technical_debt_score = 2 WHERE task_id = 1002;
UPDATE project_tasks SET technical_debt_score = 1 WHERE task_id = 1003;
UPDATE project_tasks SET technical_debt_score = 0 WHERE task_id = 1004;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN primary_system_identifier VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_code VARCHAR(10)