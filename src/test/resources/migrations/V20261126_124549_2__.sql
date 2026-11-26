DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS dev_team;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    building_name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100),
    start_date DATE,
    end_date DATE
);
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_team WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON TABLE office_locations TO data_analyst;
GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE tasks TO data_analyst;
GRANT SELECT ON TABLE project_assignments TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO dev_team;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO dev_team;
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code) VALUES (1, 'Main HQ', 1, 'Berlin', '10115');
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code) VALUES (2, 'Tech Hub', 3, 'Munich', '80331');
INSERT INTO departments (department_id, department_name, office_id, budget) VALUES (1, 'Engineering', 2, 500000.00);
INSERT INTO departments (department_id, department_name, office_id, budget) VALUES (2, 'Human Resources', 1, 150000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2022-01-15', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2022-02-20', 92000);
INSERT INTO tasks (task_id, task_name, priority, assigned_to, due_date, status) VALUES (1, 'Database Migration', 1, 1, '2023-12-31 23:59:59+00', 'In Progress');
INSERT INTO tasks (task_id, task_name, priority, assigned_to, due_date, status) VALUES (2, 'Security Audit', 2, 2, '2024-01-15 17:00:00+00', 'Pending');
INSERT INTO project_assignments (assignment_id, project_name, employee_id, role_title, start_date, end_date) VALUES (1, 'Cloud Migration', 1, 'Lead Architect', '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (assignment_id, project_name, employee_id, role_title, start_date, end_date) VALUES (2, 'Legacy Cleanup', 2, 'Developer', '2023-06-01', '2024-06-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code) VALUES (3, 'Annex Building', 2, 'Hamburg', '20095');
INSERT INTO departments (department_id, department_name, office_id, budget) VALUES (3, 'Sales', 3, 200000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, middle_name, phone_number) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 3, '2023-03-10', 65000, 'J', '0123456789');
INSERT INTO tasks (task_id, task_name, priority, assigned_to, due_date, status, description, estimated_hours) VALUES (3, 'Sales Outreach', 3, 3, '2024-02-01 12:00:00+00', 'Open', 'Monthly outreach to key clients', 40);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, role_title, start_date, end_date, client_name) VALUES (3, 'Q1 Campaign', 3, 'Sales Lead', '2024-01-01', '2024-03-31', 'GlobalCorp');
ALTER TABLE office_locations ALTER COLUMN city SET NOT NULL;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code) VALUES (4, 'West End', 1, 'Berlin', '10117');
INSERT INTO departments (department_id, department_name, office_id, budget) VALUES (4, 'Marketing', 4, 300000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 4, '2023-05-01', 75000);
INSERT INTO tasks (task_id, task_name, priority, assigned_to, due_date, status) VALUES (4, 'Social Media Blast', 2, 4, '2024-02-15 10:00:00+00', 'Open');
INSERT INTO project_assignments (assignment_id, project_name, employee_id, role_title, start_date, end_date, client_name) VALUES (4, 'Brand Launch', 4, 'Strategist', '2024-01-15', '2024-06-30', 'RetailCo');
ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN square_meters INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead VARCHAR(100);
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code, square_meters) VALUES (5, 'North Tower', 10, 'Berlin', '10118', 2500);
INSERT INTO departments (department_id, department_name, office_id, budget, manager_name) VALUES (5, 'Operations', 5, 400000.00, 'Eve White');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, country_code) VALUES (5, 'Eve', 'White', 'eve@company.com', 5, '2023-06-01', 95000, 'DE');
INSERT INTO tasks (task_id, task_name, priority, assigned_to, due_date, status, created_by_id) VALUES (5, 'Process Review', 1, 5, '2024-03-01 09:00:00+00', 'Open', 1);
INSERT INTO project_assignments (assignment_id, project_name, employee_id, role_title, start_date, end_date, client_name, project_lead) VALUES (5, 'Ops Optimization', 5, 'Project Manager', '2024-02-01', '2024-12-31', 'Internal', 'Eve White');
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE departments SET budget = budget * 1.10 WHERE department_name = 'Engineering';
UPDATE tasks SET status = 'Completed' WHERE due_date < '2024-01-01';
UPDATE project_assignments SET role_title = 'Senior Lead' WHERE role_title = 'Lead Architect';
UPDATE office_locations SET square_meters = 1000 WHERE square_meters IS NULL;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE office_locations ADD COLUMN is_owned BOOLEAN;
UPDATE employees SET emergency_contact = 'N/A' WHERE emergency_contact IS NULL;
UPDATE departments SET region = 'Europe' WHERE region IS NULL;
UPDATE tasks SET category = 'General' WHERE category IS NULL;
UPDATE project_assignments SET budget_estimate = 0.00 WHERE budget_estimate IS NULL;
UPDATE office_locations SET is_owned = FALSE WHERE is_owned IS NULL;
INSERT INTO office_locations (location_id, building_name, floor_number, city, zip_code, square_meters, is_owned) VALUES (6, 'South Block', 1, 'Hamburg', '20099', 500, TRUE);
INSERT INTO departments (department_id, department_name, office_id, budget, manager_name, region) VALUES (6, 'Legal', 6, 250000.00, 'Frank Black', 'Europe');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, country_code, emergency_contact) VALUES (6, 'Frank', 'Black', 'frank@company.com', 6, '2023-08-01', 110000, 'DE', 'Legal Services');
INSERT INTO tasks (task_id, task_name, priority, assigned_to, due_date, status, created_by_id, category) VALUES (6, 'Contract Review', 1, 6, '2024-04-01 15:00:00+00', 'Open', 1, 'Legal');
INSERT INTO project_assignments (assignment_id, project_name, employee_id, role_title, start_date, end_date, client_name, project_lead, budget_estimate) VALUES (6, 'GDPR Compliance', 6, 'Compliance Officer', '2024-03-01', '2024-09-01', 'Internal', 'Frank Black', 50000.00);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO dev_team;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO dev_team;
GRANT SELECT ON TABLE office_locations TO dev_team;
REVOKE INSERT, UPDATE, DELETE ON TABLE office_locations FROM dev_team;