DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS alice_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE alice_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;
GRANT manager_role TO alice_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (department_name, location, budget) VALUES ('HR', 'Chicago', 1000000);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000);
INSERT INTO departments (department_name, location, budget) VALUES ('Sales', 'Austin', 3000000);
INSERT INTO departments (department_name, location, budget) VALUES ('Support', 'Denver', 800000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 2, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 1, 105000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', '2022-07-01', 3, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', '2018-11-12', 4, 90000);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'active');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('HR Portal', '2023-02-15', 2, 'completed');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Marketing Refresh', '2023-03-10', 4, 'active');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Sales Automation', '2023-04-05', 5, 'active');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Customer Satisfaction', '2023-05-20', 2, 'planned');
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline) VALUES (1, 'Setup AWS', 1, 1, '2023-06-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline) VALUES (1, 'Migrate DB', 3, 1, '2023-07-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline) VALUES (2, 'Design UX', 2, 2, '2023-05-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline) VALUES (3, 'Social Media', 4, 3, '2023-08-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline) VALUES (4, 'CRM Sync', 5, 2, '2023-09-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 1, 'Developer', 120);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 2, 'Manager', 80);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (4, 3, 'Specialist', 200);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (5, 4, 'Analyst', 150);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('R&D', 'Seattle', 4000000, 'RD01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Legal', 'Washington', 1500000, 'LG01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Finance', 'New York', 2000000, 'FN01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('IT Ops', 'Austin', 1200000, 'IT01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Operations', 'Denver', 3000000, 'OP01');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Eve', 'Black', 'eve.black@corp.com', '2023-01-01', 6, 92000, '555-0101');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Frank', 'Gold', 'frank.gold@corp.com', '2023-02-01', 7, 98000, '555-0102');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Grace', 'Blue', 'grace.blue@corp.com', '2023-03-01', 8, 91000, '555-0103');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Hank', 'Red', 'hank.red@corp.com', '2023-04-01', 9, 88000, '555-0104');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Ivy', 'Yellow', 'ivy.yellow@corp.com', '2023-05-01', 10, 89000, '555-0105');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('AI Research', '2023-06-01', 6, 'active', 'Advanced ML models');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Policy Update', '2023-07-01', 7, 'active', 'Update corporate legal');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Q3 Audit', '2023-08-01', 8, 'active', 'Financial deep dive');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Server Maintenance', '2023-09-01', 9, 'active', 'Infrastructure patch');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Office Logistics', '2023-10-01', 10, 'active', 'Facility management');
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (6, 'ML Pipeline', 6, 1, '2023-12-01', 400);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (7, 'Drafting', 7, 2, '2023-11-01', 100);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (8, 'Data Collection', 8, 1, '2023-10-01', 200);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (9, 'Patching', 9, 1, '2023-09-15', 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (10, 'Asset Audit', 10, 3, '2023-10-15', 30);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (6, 6, 'Researcher', 400, '2023-06-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (7, 7, 'Counsel', 100, '2023-07-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (8, 8, 'Auditor', 200, '2023-08-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (9, 9, 'Admin', 50, '2023-09-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (10, 10, 'Manager', 30, '2023-10-01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Procurement', 'Boston', 2000000, 'PR01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Logistics', 'Miami', 1500000, 'LG02');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Security', 'New York', 3000000, 'SC01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Design', 'Los Angeles', 1200000, 'DS01');
INSERT INTO departments (department_name, location, budget, internal_code) VALUES ('Media', 'Chicago', 900000, 'MD01');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Jack', 'Grey', 'jack.grey@corp.com', '2023-06-01', 11, 85000, '555-0201');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Jill', 'Pink', 'jill.pink@corp.com', '2023-07-01', 12, 82000, '555-0202');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Ken', 'Orange', 'ken.orange@corp.com', '2023-08-01', 13, 87000, '555-0203');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Leo', 'Purple', 'leo.purple@corp.com', '2023-09-01', 14, 86000, '555-0204');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Mia', 'Cyan', 'mia.cyan@corp.com', '2023-10-01', 15, 84000, '555-0205');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Supplier Audit', '2023-11-01', 11, 'active', 'Global procurement review');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Route Optimization', '2023-12-01', 12, 'active', 'Shipping logic upgrade');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Cyber Defense', '2024-01-01', 13, 'active', 'Network security sweep');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Brand Identity', '2024-02-01', 14, 'active', 'UI/UX revamp');
INSERT INTO projects (project_name, start_date, manager_id, status, description) VALUES ('Content Strategy', '2024-03-01', 15, 'active', 'Marketing campaign');
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (11, 'Audit Log', 11, 2, '2024-01-15', 300);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (12, 'Route Logic', 12, 1, '2024-02-15', 250);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (13, 'Firewall', 13, 1, '2024-03-15', 500);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (14, 'UI Kit', 14, 2, '2024-04-15', 150);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, deadline, estimated_hours) VALUES (15, 'SEO Content', 15, 3, '2024-05-15', 100);
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (11, 11, 'Auditor', 300, '2023-11-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (12, 12, 'Analyst', 250, '2023-12-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (13, 13, 'SecOp', 500, '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (14, 14, 'Designer', 150, '2024-02-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, hours_allocated, start_date) VALUES (15, 15, 'Creator', 100, '2024-03-01')