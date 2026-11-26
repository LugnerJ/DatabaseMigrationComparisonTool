DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    revenue_usd NUMERIC(20, 2),
    is_active BOOLEAN DEFAULT TRUE,
    hq_city VARCHAR(100),
    tax_identifier VARCHAR(50) UNIQUE
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    company_id INT REFERENCES companies(company_id),
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    manager_email VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    employment_level INT,
    work_phone VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    task_name VARCHAR(200),
    description TEXT,
    priority INT,
    estimated_hours INT,
    due_date TIMESTAMP,
    dept_id INT REFERENCES departments(dept_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    task_id INT REFERENCES tasks(task_id),
    assigned_date DATE,
    status VARCHAR(50),
    notes TEXT
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON companies TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO companies (company_id, company_name, industry, revenue_usd, tax_identifier) VALUES (1, 'TechCorp', 'Software', 5000000.00, 'TC-001');
INSERT INTO departments (dept_id, dept_name, company_id, budget_allocation) VALUES (1, 'Engineering', 1, 1000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (1, 'John', 'Doe', 'john.doe@techcorp.com', 1, 95000.00);
INSERT INTO tasks (task_id, task_name, priority, dept_id) VALUES (1, 'Database Migration', 1, 1);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, status) VALUES (1, 1, 1, 'In Progress');

ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN assigned_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;

INSERT INTO companies (company_id, company_name, industry, revenue_usd, tax_identifier) VALUES (2, 'BioHealth', 'Biotech', 2000000.00, 'BH-002');
INSERT INTO departments (dept_id, dept_name, company_id, budget_allocation) VALUES (2, 'Research', 2, 500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@biohealth.com', 2, 105000.00);
INSERT INTO tasks (task_id, task_name, priority, dept_id) VALUES (2, 'Lab Analysis', 2, 2);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, status) VALUES (2, 2, 2, 'Pending');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE tasks SET priority = 3 WHERE priority = 1;
UPDATE project_assignments SET status = 'Completed' WHERE status = 'In Progress';

ALTER TABLE companies ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);

INSERT INTO companies (company_id, company_name, industry, revenue_usd, tax_identifier) VALUES (3, 'LogisticsCo', 'Shipping', 3000000.00, 'LC-003');
INSERT INTO departments (dept_id, dept_name, company_id, budget_allocation) VALUES (3, 'Logistics', 3, 750000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (3, 'Robert', 'Brown', 'robert.brown@logisticsco.com', 3, 85000.00);
INSERT INTO tasks (task_id, task_name, priority, dept_id) VALUES (3, 'Inventory Audit', 1, 3);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, status) VALUES (3, 3, 3, 'Open');

UPDATE departments SET budget_allocation = budget_allocation + 50000 WHERE dept_id = 2;
UPDATE employees SET remote_work_status = TRUE WHERE emp_id = 3;

ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN final_report_link VARCHAR(255);
ALTER TABLE companies ADD COLUMN founding_year INT;

INSERT INTO companies (company_id, company_name, industry, revenue_usd, tax_identifier) VALUES (4, 'RetailGiant', 'Commerce', 8000000.00, 'RG-004');
INSERT INTO departments (dept_id, dept_name, company_id, budget_allocation) VALUES (4, 'Sales', 4, 1200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (4, 'Alice', 'White', 'alice.white@retailgiant.com', 4, 70000.00);
INSERT INTO tasks (task_id, task_name, priority, dept_id) VALUES (4, 'Quarterly Review', 2, 4);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, status) VALUES (4, 4, 4, 'Active');

UPDATE companies SET founding_year = 1995 WHERE company_id = 1;
UPDATE companies SET founding_year = 2005 WHERE company_id = 2;
UPDATE companies SET founding_year = 2010 WHERE company_id = 3;
UPDATE companies SET founding_year = 1980 WHERE company_id = 4;