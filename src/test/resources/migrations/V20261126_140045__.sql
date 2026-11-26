DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    revenue_usd NUMERIC(20, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget_allocation NUMERIC(15, 2)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    difficulty_rating INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(5, 2)
);
GRANT SELECT, INSERT, UPDATE ON companies TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON companies TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
INSERT INTO companies (company_id, name, industry, revenue_usd) VALUES (1, 'TechGlobal Corp', 'Software', 5000000.00);
INSERT INTO departments (dept_id, company_id, dept_name, floor_number, budget_allocation) VALUES (1, 1, 'Development', 5, 100000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 1, 'John', 'Doe', 'john.doe@techglobal.com', 85000.00, 'Senior Engineer');
INSERT INTO projects (project_id, dept_id, project_name, start_date, status) VALUES (1, 1, 'Database Migration', '2023-01-01', 'In Progress');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, difficulty_rating, complexity_index) VALUES (1, 1, 'Setup Schema', 20, 5, 8);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated, completion_percentage) VALUES (1, 1, 1, 'Lead Developer', 40.0, 50);
INSERT INTO companies (company_id, name, industry, revenue_usd) VALUES (2, 'BioHealth Solutions', 'Healthcare', 2500000.00);
INSERT INTO departments (dept_id, company_id, dept_name, floor_number, budget_allocation) VALUES (2, 2, 'Research', 2, 75000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 2, 'Jane', 'Smith', 'jane.smith@biohealth.com', 92000.00, 'Lead Researcher');
INSERT INTO projects (project_id, dept_id, project_name, start_date, status) VALUES (2, 2, 'Genomics Study', '2023-02-01', 'Planning');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, difficulty_rating, complexity_index) VALUES (2, 2, 'Data Collection', 150, 9, 10);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated, completion_percentage) VALUES (2, 2, 2, 'Project Manager', 80.0, 10);
INSERT INTO companies (company_id, name, industry, revenue_usd) VALUES (3, 'RetailFast', 'Retail', 1200000.00);
INSERT INTO departments (dept_id, company_id, dept_name, floor_number, budget_allocation) VALUES (3, 3, 'Logistics', 1, 45000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (3, 3, 'Bob', 'Johnson', 'bob.johnson@retailfast.com', 55000.00, 'Coordinator');
INSERT INTO projects (project_id, dept_id, project_name, start_date, status) VALUES (3, 3, 'Supply Chain Opt', '2023-03-01', 'Active');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, difficulty_rating, complexity_index) VALUES (3, 3, 'Route Analysis', 60, 4, 3);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated, completion_percentage) VALUES (3, 3, 3, 'Ops Manager', 120.0, 30);
INSERT INTO companies (company_id, name, industry, revenue_usd) VALUES (4, 'FinStream', 'Finance', 3400000.00);
INSERT INTO departments (dept_id, company_id, dept_name, floor_number, budget_allocation) VALUES (4, 4, 'Audit', 3, 60000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (4, 4, 'Alice', 'Williams', 'alice.williams@finstream.com', 95000.00, 'Auditor');
INSERT INTO projects (project_id, dept_id, project_name, start_date, status) VALUES (4, 4, 'Q1 Review', '2023-04-01', 'Active');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, difficulty_rating, complexity_index) VALUES (4, 4, 'Tax Compliance', 40, 7, 6);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated, completion_percentage) VALUES (4, 4, 4, 'Financial Advisor', 20.0, 90);
INSERT INTO companies (company_id, name, industry, revenue_usd) VALUES (5, 'GreenEnergy', 'Energy', 8900000.00);
INSERT INTO departments (dept_id, company_id, dept_name, floor_number, budget_allocation) VALUES (5, 5, 'Operations', 4, 200000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (5, 5, 'Charlie', 'Brown', 'charlie.brown@greenenergy.com', 72000.00, 'Field Engineer');
INSERT INTO projects (project_id, dept_id, project_name, start_date, status) VALUES (5, 5, 'Solar Farm A', '2023-05-01', 'Active');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, difficulty_rating, complexity_index) VALUES (5, 5, 'Hardware Install', 300, 8, 9);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated, completion_percentage) VALUES (5, 5, 5, 'Field Lead', 500.0, 25);
ALTER TABLE companies ADD COLUMN sector_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
UPDATE employees SET performance_rating = 5 WHERE emp_id = 1;
UPDATE employees SET performance_rating = 4 WHERE emp_id = 2;
UPDATE employees SET performance_rating = 3 WHERE emp_id = 3;
UPDATE employees SET performance_rating = 5 WHERE emp_id = 4;
UPDATE employees SET performance_rating = 4 WHERE emp_id = 5;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 500000.00 WHERE project_id = 5;
UPDATE tasks SET priority_label = 'HIGH' WHERE task_id = 1;
UPDATE tasks SET priority_label = 'CRITICAL' WHERE task_id = 2;
UPDATE tasks SET priority_label = 'LOW' WHERE task_id = 3;
UPDATE tasks SET priority_label = 'MEDIUM' WHERE task_id = 4;
UPDATE tasks SET priority_label = 'HIGH' WHERE task_id = 5;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 2;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 4;
UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 5;
UPDATE companies SET sector_code = 'S1' WHERE company_id = 1;
UPDATE companies SET sector_code = 'H1' WHERE company_id = 2;
UPDATE companies SET sector_code = 'R1' WHERE company_id = 3;
UPDATE companies SET sector_code = 'F1' WHERE company_id = 4;
UPDATE companies SET sector_code = 'E1' WHERE company_id = 5;
UPDATE departments SET manager_name = 'Sarah Connor' WHERE dept_id = 1;
UPDATE departments SET manager_name = 'Kyle Reese' WHERE dept_id = 2;
UPDATE departments SET manager_name = 'Ellen Ripley' WHERE dept_id = 3;
UPDATE departments SET manager_name = 'Luke Skywalker' WHERE dept_id = 4;
UPDATE departments SET manager_name = 'Leia Organa' WHERE dept_id = 5;
ALTER TABLE companies ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
UPDATE companies SET location_city = 'San Francisco' WHERE company_id = 1;
UPDATE companies SET location_city = 'Boston' WHERE company_id = 2;
UPDATE companies SET location_city = 'Chicago' WHERE company_id = 3;
UPDATE companies SET location_city = 'New York' WHERE company_id = 4;
UPDATE companies SET location_city = 'Austin' WHERE company_id = 5;
UPDATE departments SET region_code = 'US-W' WHERE dept_id = 1;
UPDATE departments SET region_code = 'US-E' WHERE dept_id = 2;
UPDATE departments SET region_code = 'US-C' WHERE dept_id = 3;
UPDATE departments SET region_code = 'US-E' WHERE dept_id = 4;
UPDATE departments SET region_code = 'US-S' WHERE dept_id = 5;
UPDATE employees SET years_of_experience = 10 WHERE emp_id = 1;
UPDATE employees SET years_of_experience = 15 WHERE emp_id = 2;
UPDATE employees SET years_of_experience = 5 WHERE emp_id = 3;
UPDATE employees SET years_of_experience = 8 WHERE emp_id = 4;
UPDATE employees SET years_of_experience = 7 WHERE emp_id = 5;
UPDATE projects SET currency_type = 'USD' WHERE project_id = 1;
UPDATE projects SET currency_type = 'USD' WHERE project_id = 2;
UPDATE projects SET currency_type = 'USD' WHERE project_id = 3;
UPDATE projects SET currency_type = 'USD' WHERE project_id = 4;
UPDATE projects SET currency_type = 'USD' WHERE project_id = 5;
UPDATE tasks SET is_billable = TRUE WHERE task_id = 1;
UPDATE tasks SET is_billable = TRUE WHERE task_id = 2;
UPDATE tasks SET is_billable = FALSE WHERE task_id = 3;
UPDATE tasks SET is_billable = TRUE WHERE task_id = 4;
UPDATE tasks SET is_billable = TRUE WHERE task_id = 5;
UPDATE project_assignments SET comments = 'Standard development' WHERE assignment_id = 1;
UPDATE project_assignments SET comments = 'Complex research' WHERE assignment_id = 2;
UPDATE project_assignments SET comments = 'Routine logistics' WHERE assignment_id = 3;
UPDATE project_assignments SET comments = 'Annual compliance' WHERE assignment_id = 4;
UPDATE project_assignments SET comments = 'Field install' WHERE assignment_id = 5;