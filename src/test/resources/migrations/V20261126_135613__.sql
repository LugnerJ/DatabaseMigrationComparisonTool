DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    project_status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES 
('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 75000.00),
('Bob', 'Johnson', 'bob.johnson@corp.com', '2021-03-22', 68000.00),
('Charlie', 'Davis', 'charlie.davis@corp.com', '2019-06-10', 92000.00),
('Diana', 'Evans', 'diana.evans@corp.com', '2022-08-05', 55000.00),
('Edward', 'Wilson', 'edward.wilson@corp.com', '2023-01-12', 62000.00);

INSERT INTO departments (department_name, location, manager_id, budget_allocation) VALUES
('Engineering', 'Building A', 3, 500000.00),
('Marketing', 'Building B', 1, 250000.00),
('Human Resources', 'Building C', 2, 100000.00);

INSERT INTO projects (project_name, start_date, department_id, project_status, priority_level) VALUES
('Cloud Migration', '2023-02-01', 1, 'in_progress', 5),
('Q4 Campaign', '2023-09-01', 2, 'planned', 3),
('Staff Training', '2023-05-15', 3, 'completed', 2);

INSERT INTO project_members (project_id, employee_id, role_assigned, allocation_percentage) VALUES
(1, 3, 'Lead Architect', 100),
(1, 5, 'Backend Developer', 80),
(2, 1, 'Marketing Lead', 50),
(3, 2, 'HR Coordinator', 100);

INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, estimated_hours) VALUES
(1, 3, 'Setup VPC and Networking', '2023-03-01', 40),
(1, 5, 'Migrate User Databases', '2023-03-15', 120),
(2, 1, 'Draft Campaign Assets', '2023-09-20', 30),
(3, 2, 'Schedule Seminars', '2023-06-01', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE projects SET internal_code = 'CLD-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'MKT-002' WHERE project_id = 2;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE department_id = 1;
UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 3;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_executing VARCHAR(100)
);

INSERT INTO audit_log (table_name, action_type, user_executing) VALUES ('projects', 'CREATE', 'admin');
INSERT INTO audit_log (table_name, action_type, user_executing) VALUES ('employees', 'CREATE', 'admin');
INSERT INTO audit_log (table_name, action_type, user_executing) VALUES ('departments', 'CREATE', 'admin');
INSERT INTO audit_log (table_name, action_type, user_executing) VALUES ('project_members', 'CREATE', 'admin');
INSERT INTO audit_log (table_name, action_type, user_executing) VALUES ('project_tasks', 'CREATE', 'admin');

CREATE TABLE office_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100),
    serial_number VARCHAR(50) UNIQUE,
    purchase_date DATE,
    assigned_to_employee INTEGER REFERENCES employees(employee_id)
);

INSERT INTO office_assets (asset_name, serial_number, purchase_date, assigned_to_employee) VALUES
('Laptop Dell', 'SN-1001', '2023-01-10', 3),
('Monitor LG', 'SN-2002', '2023-02-15', 5),
('Office Chair', 'SN-3003', '2022-12-01', 1);

CREATE TABLE vendor_contacts (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(100),
    contact_person VARCHAR(100),
    contract_start DATE,
    contract_end DATE
);

INSERT INTO vendor_contacts (vendor_name, contact_person, contract_start, contract_end) VALUES
('Cloud Services Inc', 'Mark Vendor', '2023-01-01', '2025-12-31'),
('Marketing Agency LLC', 'Sarah Ad', '2023-06-01', '2024-06-01');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;