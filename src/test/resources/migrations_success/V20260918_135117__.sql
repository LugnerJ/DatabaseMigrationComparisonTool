DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000);
INSERT INTO projects (proj_id, dept_id, title, start_date, status) VALUES (5001, 1, 'Database Migration', '2023-01-01', 'Active');
INSERT INTO projects (proj_id, dept_id, title, start_date, status) VALUES (5002, 2, 'Brand Campaign', '2023-02-15', 'Planning');
INSERT INTO project_members (proj_id, emp_id, role) VALUES (5001, 101, 'Lead Architect');
INSERT INTO project_members (proj_id, emp_id, role) VALUES (5001, 102, 'Developer');
INSERT INTO project_tasks (proj_id, title, priority, due_date) VALUES (5001, 'Setup Tables', 1, '2023-06-01');
INSERT INTO project_tasks (proj_id, title, priority, due_date) VALUES (5001, 'Configure Roles', 2, '2023-06-15');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
UPDATE departments SET department_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET department_code = 'MKT' WHERE dept_id = 2;
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (3, 'HR', 'Chicago', 150000, 'HR01');
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (4, 'Sales', 'Los Angeles', 400000, 'SLS01');
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (5, 'Operations', 'Houston', 300000, 'OPS01');
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (6, 'IT', 'Seattle', 600000, 'IT01');
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (7, 'Legal', 'DC', 200000, 'LGL01');
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (8, 'Finance', 'Boston', 350000, 'FIN01');
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (9, 'R&D', 'Austin', 700000, 'RD01');
INSERT INTO departments (dept_id, name, location, budget, department_code) VALUES (10, 'Support', 'Denver', 120000, 'SUP01');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (104, 3, 'David', 'Miller', 'david@company.com', '2022-01-10', 65000, 101);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (105, 4, 'Eve', 'Davis', 'eve@company.com', '2021-09-12', 80000, 102);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (106, 5, 'Frank', 'Wilson', 'frank@company.com', '2020-05-20', 70000, 103);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (107, 6, 'Grace', 'Moore', 'grace@company.com', '2018-08-30', 95000, 104);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (108, 7, 'Henry', 'Taylor', 'henry@company.com', '2017-04-14', 105000, 105);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (109, 8, 'Ivy', 'Anderson', 'ivy@company.com', '2023-02-01', 92000, 106);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (110, 9, 'Jack', 'Thomas', 'jack@company.com', '2016-12-05', 120000, 107);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, office_number) VALUES (111, 10, 'Kelly', 'White', 'kelly@company.com', '2022-10-22', 55000, 108);
INSERT INTO projects (proj_id, dept_id, title, start_date, status, progress_percentage, priority_level) VALUES (5003, 3, 'HR Portal', '2023-03-01', 'In-Progress', 45, 'Medium');
INSERT INTO projects (proj_id, dept_id, title, start_date, status, progress_percentage, priority_level) VALUES (5004, 4, 'Sales Growth', '2023-04-01', 'Active', 20, 'High');
INSERT INTO projects (proj_id, dept_id, title, start_date, status, progress_percentage, priority_level) VALUES (5005, 5, 'Inventory Refactor', '2023-05-01', 'Active', 10, 'Low');
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5003, 'Draft Requirements', 'Define HR needs', 1, '2023-07-01', TRUE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5003, 'Select Vendor', 'Interview firms', 2, '2023-07-15', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5004, 'New Lead Gen', 'Social media ads', 1, '2023-08-01', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5004, 'Sales Deck', 'Prepare pitch', 2, '2023-08-15', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5005, 'Warehouse Audit', 'Manual check', 1, '2023-09-01', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5005, 'Update Systems', 'Migration process', 2, '2023-09-15', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5001, 'Backend API', 'Service layers', 1, '2023-10-01', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5001, 'Frontend UI', 'React interface', 2, '2023-10-15', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5002, 'Brand Audit', 'Current logo check', 1, '2023-11-01', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5002, 'Agency Selection', 'Compare quotes', 2, '2023-11-15', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5003, 'Testing', 'QA cycle', 3, '2023-12-01', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5004, 'Launch', 'Go live date', 3, '2023-12-15', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5005, 'Documentation', 'Standardize logs', 3, '2024-01-01', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5001, 'Unit Tests', 'Coverage target 90', 3, '2024-01-15', FALSE);
INSERT INTO project_tasks (proj_id, title, description, priority, due_date, completed) VALUES (5002, 'Social Strategy', 'Content calendar', 3, '2024-02-01', FALSE);
UPDATE projects SET status = 'Completed' WHERE proj_id = 5001;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE dept_id = 2;
UPDATE employees SET salary = salary * 1.02 WHERE salary < 60000;
UPDATE projects SET progress_percentage = 100 WHERE status = 'Completed';
UPDATE project_tasks SET completed = TRUE WHERE priority = 1 AND due_date < '2023-07-01';
UPDATE departments SET budget = budget * 1.10 WHERE location = 'New York';
UPDATE departments SET budget = budget * 1.05 WHERE location = 'Chicago';
UPDATE projects SET status = 'Paused' WHERE priority_level = 'Low' AND progress_percentage < 20;
UPDATE project_members SET role = 'Senior ' || role WHERE role NOT LIKE 'Senior%';
ALTER TABLE employees ALTER COLUMN phone_number SET DATA TYPE VARCHAR(30);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role SET DATA TYPE VARCHAR(200);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 'Medium';
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN start_time TIME;
ALTER TABLE employees ADD COLUMN end_time TIME;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
UPDATE departments SET is_tax_exempt = TRUE WHERE dept_id = 7;
UPDATE employees SET office_building = 'Building A' WHERE office_number < 105;
UPDATE employees SET office_building = 'Building B' WHERE office_number >= 105;
UPDATE projects SET notes = 'Urgent' WHERE priority_level = 'High';
UPDATE projects SET notes = 'Regular' WHERE priority_level != 'High';
COMMIT;