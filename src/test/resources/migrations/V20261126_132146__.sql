DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS internal_inventory;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS auditor_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_employee_id INT REFERENCES employees(employee_id),
    priority_level INT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INT
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    review_date DATE,
    rating INT,
    comments TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE task_metadata (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(255),
    complexity_score INT,
    deadline TIMESTAMP,
    associated_team VARCHAR(100)
);
CREATE TABLE internal_inventory (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    quantity INT,
    storage_bay VARCHAR(50),
    last_updated TIMESTAMP
);
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT ON audit_logs TO auditor_user;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Support', 'Building A', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 85000, 'Junior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-20', 70000, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-07-01', 75000, 'Marketing Lead');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', '2018-11-12', 65000, 'Sales Rep');
INSERT INTO projects (project_name, start_date, end_date, lead_employee_id, priority_level) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, lead_employee_id, priority_level) VALUES ('Beta', '2023-02-01', '2023-06-30', 2, 2);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 1000);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Developer', 800);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Developer', 500);
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (1, '2023-01-15', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, rating, comments) VALUES (2, '2023-01-15', 4, 'Very good growth');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'employees', 'admin', 'Added employee Alice Smith');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('INSERT', 'projects', 'admin', 'Created project Alpha');
INSERT INTO task_metadata (task_name, complexity_score, deadline, associated_team) VALUES ('Setup Server', 3, '2023-12-01 10:00:00', 'IT');
INSERT INTO task_metadata (task_name, complexity_score, deadline, associated_team) VALUES ('Market Research', 2, '2023-11-15 12:00:00', 'Marketing');
INSERT INTO internal_inventory (item_name, quantity, storage_bay, last_updated) VALUES ('Laptop', 50, 'A1', CURRENT_TIMESTAMP);
INSERT INTO internal_inventory (item_name, quantity, storage_bay, last_updated) VALUES ('Monitor', 100, 'B2', CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_limit INT;
ALTER TABLE internal_inventory ADD COLUMN supplier VARCHAR(100);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE projects SET budget_limit = 50000 WHERE project_id = 1;
UPDATE projects SET budget_limit = 25000 WHERE project_id = 2;
UPDATE internal_inventory SET supplier = 'TechCorp' WHERE item_id = 1;
UPDATE internal_inventory SET supplier = 'ScreenCo' WHERE item_id = 2;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'General Staff';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE task_metadata ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE internal_inventory ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE internal_inventory RENAME COLUMN supplier TO vendor_name;
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('UPDATE', 'employees', 'admin', 'Added contact details');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('UPDATE', 'projects', 'admin', 'Added budget limits');
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('UPDATE', 'internal_inventory', 'admin', 'Added vendor info');
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE priority_level = 1;
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM internal_inventory WHERE quantity < 100;
SELECT * FROM task_metadata WHERE deadline < CURRENT_TIMESTAMP + INTERVAL '30 days';
INSERT INTO audit_logs (action_type, table_name, performed_by, details) VALUES ('QUERY', 'multiple', 'admin', 'Performed analytical queries');