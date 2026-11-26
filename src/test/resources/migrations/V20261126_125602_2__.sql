DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    status VARCHAR(20)
);
CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    hours_worked DECIMAL(5, 2),
    log_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Research', 'Building E', 750000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15', 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22', 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 70000, '2019-11-05', 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, status) VALUES (104, 'David', 'Davis', 'david@company.com', 3, 65000, '2022-07-19', 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, status) VALUES (105, 'Eve', 'Evans', 'eve@company.com', 4, 80000, '2023-02-10', 'Active');
INSERT INTO work_logs (emp_id, task_description, hours_worked) VALUES (101, 'Refactoring core modules', 8.5);
INSERT INTO work_logs (emp_id, task_description, hours_worked) VALUES (102, 'Fixing API bugs', 7.0);
INSERT INTO work_logs (emp_id, task_description, hours_worked) VALUES (103, 'Social media campaign planning', 6.5);
INSERT INTO work_logs (emp_id, task_description, hours_worked) VALUES (104, 'Interviewing candidates', 4.0);
INSERT INTO work_logs (emp_id, task_description, hours_worked) VALUES (105, 'Client meetings', 5.5);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE work_logs ADD COLUMN verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (101, 'System update deployment', 4.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (102, 'Database optimization', 5.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (103, 'Analytics report generation', 3.5, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (104, 'Payroll processing', 8.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (105, 'Q3 sales forecast', 6.0, FALSE);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (101, 'Project Phoenix', '2024-01-01', '2024-12-31', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (102, 'Project Titan', '2024-02-01', '2024-06-30', 2);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (103, 'Project Aurora', '2024-03-15', '2024-09-15', 3);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (104, 'Project Horizon', '2024-04-01', '2024-10-01', 2);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (105, 'Project Neptune', '2024-05-01', '2024-11-01', 1);
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE dept_id = 2;
UPDATE employees SET salary = salary * 1.02 WHERE dept_id = 3;
UPDATE employees SET salary = salary * 1.04 WHERE dept_id = 4;
UPDATE employees SET salary = salary * 1.06 WHERE dept_id = 5;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'RND-05' WHERE dept_id = 5;
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (101, 'Legacy code cleanup', 2.0, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (102, 'Documentation update', 1.5, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (103, 'Competitor analysis', 4.0, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (104, 'Employee onboarding', 3.0, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (105, 'Contract review', 2.5, FALSE);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (101, 'Infrastructure Upgrade', '2024-06-01', '2024-07-01', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (102, 'Cloud Migration', '2024-07-01', '2024-08-01', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (103, 'Brand Rejuvenation', '2024-08-01', '2024-09-01', 2);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (104, 'Training Program', '2024-09-01', '2024-10-01', 3);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (105, 'Sales Expansion', '2024-10-01', '2024-11-01', 2);
UPDATE departments SET location = 'North Wing, Level 1' WHERE dept_id = 1;
UPDATE departments SET location = 'North Wing, Level 2' WHERE dept_id = 2;
UPDATE departments SET location = 'South Wing, Level 1' WHERE dept_id = 3;
UPDATE departments SET location = 'South Wing, Level 2' WHERE dept_id = 4;
UPDATE departments SET location = 'Research Block, Building E' WHERE dept_id = 5;
UPDATE employees SET status = 'Retired' WHERE emp_id = 104 AND hire_date < '2020-01-01';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;
UPDATE employees SET address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET address = '789 Pine Rd' WHERE emp_id = 103;
UPDATE employees SET address = '321 Elm St' WHERE emp_id = 104;
UPDATE employees SET address = '654 Birch Ln' WHERE emp_id = 105;
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (101, 'Security audit preparation', 5.0, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (102, 'Load testing', 4.5, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (103, 'User survey analysis', 3.0, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (104, 'Compliance review', 2.0, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (105, 'Quarterly report draft', 7.0, FALSE);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (101, 'Security Patching', '2024-11-01', '2024-11-15', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (102, 'Performance Tuning', '2024-11-15', '2024-11-30', 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (103, 'Customer Feedback Analysis', '2024-12-01', '2024-12-15', 2);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (104, 'Staff Workshop', '2024-12-15', '2024-12-20', 3);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (105, 'Year End Sales Review', '2024-12-20', '2024-12-30', 1);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
UPDATE departments SET active_status = TRUE WHERE dept_id IN (1, 2, 3, 4, 5);
UPDATE employees SET status = 'Active' WHERE status IS NULL;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
INSERT INTO departments (dept_id, name, location, budget, internal_code, active_status) VALUES (6, 'Logistics', 'Warehouse A', 200000.00, 'LOG-06', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, status, phone_number, address) VALUES (106, 'Frank', 'Fletcher', 'frank@company.com', 6, 75000, '2024-01-01', 'Active', '555-0106', '999 Cedar Dr');
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (106, 'Supply chain audit', 9.0, FALSE);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (106, 'Inventory Management', '2024-06-01', '2024-12-01', 2);
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Marketing';
UPDATE departments SET budget = budget * 1.02 WHERE name = 'Human Resources';
UPDATE departments SET budget = budget * 1.03 WHERE name = 'Sales';
UPDATE departments SET budget = budget * 1.08 WHERE name = 'Research';
UPDATE departments SET budget = budget * 1.04 WHERE name = 'Logistics';
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (106, 'Vendor evaluation', 6.0, FALSE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (106, 'Safety protocol update', 2.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (101, 'Code review sessions', 4.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (102, 'System monitoring', 3.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (103, 'Ad copy design', 5.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (104, 'Policy handbook revision', 7.0, TRUE);
INSERT INTO work_logs (emp_id, task_description, hours_worked, verified) VALUES (105, 'Market research', 6.0, TRUE);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, priority_level) VALUES (106, 'Warehouse Expansion', '2024-09-01', '2024-12-31', 2);
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 101;
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 102;
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 103;
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 104;
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 105;
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 106;