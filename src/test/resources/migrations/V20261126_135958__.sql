DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hired_on DATE,
    department_id INTEGER,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100),
    hours_allocated INTEGER,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(id)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
INSERT INTO departments (name, budget, manager_id) VALUES ('Engineering', 500000.00, 1);
INSERT INTO departments (name, budget, manager_id) VALUES ('Human Resources', 150000.00, 2);
INSERT INTO departments (name, budget, manager_id) VALUES ('Marketing', 250000.00, 3);
INSERT INTO departments (name, budget, manager_id) VALUES ('Operations', 300000.00, 4);
INSERT INTO departments (name, budget, manager_id) VALUES ('Sales', 400000.00, 5);
INSERT INTO projects (title, description, deadline, department_id, status) VALUES ('Database Migration', 'Migration of legacy systems', '2025-12-31', 1, 'active');
INSERT INTO projects (title, description, deadline, department_id, status) VALUES ('Cloud Infrastructure', 'Migrate to cloud', '2026-06-30', 1, 'planned');
INSERT INTO projects (title, description, deadline, department_id, status) VALUES ('HR Portal', 'Internal employee portal', '2025-08-15', 2, 'active');
INSERT INTO projects (title, description, deadline, department_id, status) VALUES ('Q3 Campaign', 'Marketing campaign', '2025-09-30', 3, 'active');
INSERT INTO projects (title, description, deadline, department_id, status) VALUES ('Supply Chain Audit', 'Audit logistics', '2025-11-20', 4, 'active');
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000, '2022-05-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id) VALUES ('David', 'Wilson', 'david@company.com', 70000, '2022-07-01', 3);
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id) VALUES ('Eve', 'Davis', 'eve@company.com', 90000, '2019-11-12', 4);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Developer', 120);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 3, 'Project Coordinator', 80);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (4, 4, 'Creative Lead', 200);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (5, 5, 'Auditor', 150);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
UPDATE departments SET office_location = 'Building A' WHERE id = 1;
UPDATE departments SET office_location = 'Building B' WHERE id = 2;
UPDATE departments SET office_location = 'Building C' WHERE id = 3;
UPDATE departments SET office_location = 'Building D' WHERE id = 4;
UPDATE departments SET office_location = 'Building E' WHERE id = 5;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE projects SET priority = 1 WHERE id = 1;
UPDATE projects SET priority = 2 WHERE id = 2;
UPDATE projects SET priority = 3 WHERE id = 3;
UPDATE projects SET priority = 1 WHERE id = 4;
UPDATE projects SET priority = 2 WHERE id = 5;
INSERT INTO departments (name, budget, manager_id, office_location) VALUES ('Research', 600000.00, 6, 'Lab 1');
INSERT INTO departments (name, budget, manager_id, office_location) VALUES ('Legal', 200000.00, 7, 'Office 10');
INSERT INTO departments (name, budget, manager_id, office_location) VALUES ('Public Relations', 180000.00, 8, 'Office 12');
INSERT INTO departments (name, budget, manager_id, office_location) VALUES ('IT Support', 450000.00, 9, 'Data Center');
INSERT INTO departments (name, budget, manager_id, office_location) VALUES ('Facilities', 350000.00, 10, 'Basement');
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id, phone_number) VALUES ('Frank', 'Miller', 'frank@company.com', 110000, '2018-02-20', 6, '555-0201');
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id, phone_number) VALUES ('Grace', 'Taylor', 'grace@company.com', 105000, '2019-04-15', 7, '555-0202');
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id, phone_number) VALUES ('Hank', 'Anderson', 'hank@company.com', 95000, '2020-08-30', 8, '555-0203');
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id, phone_number) VALUES ('Ivy', 'Thomas', 'ivy@company.com', 80000, '2021-01-10', 9, '555-0204');
INSERT INTO employees (first_name, last_name, email, salary, hired_on, department_id, phone_number) VALUES ('Jack', 'Moore', 'jack@company.com', 75000, '2022-09-05', 10, '555-0205');
INSERT INTO projects (title, description, deadline, department_id, status, priority) VALUES ('Quantum Research', 'Basic research', '2027-01-01', 6, 'planned', 1);
INSERT INTO projects (title, description, deadline, department_id, status, priority) VALUES ('Contract Review', 'Legal checkup', '2025-12-01', 7, 'active', 2);
INSERT INTO projects (title, description, deadline, department_id, status, priority) VALUES ('Press Release', 'Quarterly report', '2025-10-15', 8, 'planned', 3);
INSERT INTO projects (title, description, deadline, department_id, status, priority) VALUES ('Server Upgrade', 'Hardware swap', '2025-12-25', 9, 'active', 1);
INSERT INTO projects (title, description, deadline, department_id, status, priority) VALUES ('HVAC Repair', 'Maintenance', '2025-11-01', 10, 'active', 2);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (6, 6, 'Principal Researcher', 400);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (7, 7, 'Legal Counsel', 100);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (8, 8, 'PR Manager', 50);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (9, 9, 'SysAdmin', 200);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (10, 10, 'Maintenance Lead', 120);
UPDATE projects SET description = 'CRITICAL: ' || description WHERE priority = 1;
UPDATE projects SET description = 'WARNING: ' || description WHERE priority = 2;
UPDATE projects SET description = 'NOTICE: ' || description WHERE priority = 3;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE employees SET is_active = FALSE WHERE salary < 75000;
UPDATE departments SET active_status = FALSE WHERE budget < 200000;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
UPDATE project_assignments SET completion_date = '2025-01-01' WHERE id < 5;
SELECT COUNT(*) FROM employees;
SELECT SUM(budget) FROM departments;
SELECT AVG(salary) FROM employees;
SELECT MAX(salary) FROM employees;
SELECT MIN(salary) FROM employees;
SELECT * FROM employees WHERE department_id = 1;
SELECT * FROM projects WHERE status = 'active';
SELECT * FROM departments WHERE budget > 300000;
SELECT first_name, last_name, email FROM employees WHERE is_active = TRUE;
SELECT id, title, deadline FROM projects WHERE deadline > '2025-12-31';
SELECT department_id, COUNT(*) FROM employees GROUP BY department_id;
SELECT project_id, SUM(hours_allocated) FROM project_assignments GROUP BY project_id;
SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.department_id = d.id;
SELECT p.title, d.name FROM projects p JOIN departments d ON p.department_id = d.id;
SELECT e.first_name, p.title FROM employees e JOIN project_assignments pa ON e.id = pa.employee_id JOIN projects p ON pa.project_id = p.id;
SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM departments ORDER BY budget ASC;
SELECT * FROM projects ORDER BY deadline ASC;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE id = 6;
UPDATE projects SET status = 'completed' WHERE deadline < '2025-10-01';
SELECT NOW();
SELECT CURRENT_USER;
SELECT version();