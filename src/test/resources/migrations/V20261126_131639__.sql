DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE company_branches (
    branch_id SERIAL PRIMARY KEY,
    branch_code VARCHAR(10) UNIQUE NOT NULL,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    country VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    branch_id INTEGER REFERENCES company_branches(branch_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    dept_type VARCHAR(20)
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_grade INTEGER,
    status VARCHAR(20)
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    quantity_in_stock INTEGER DEFAULT 0,
    unit_price NUMERIC(12, 2),
    last_restock_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_priority BOOLEAN DEFAULT FALSE,
    assigned_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    user_identifier VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_branches TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_records TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT, INSERT ON audit_logs TO application_manager;

GRANT SELECT ON company_branches TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employee_records TO auditor_user;
GRANT SELECT ON inventory_items TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO company_branches (branch_code, branch_name, city, country) VALUES ('LON01', 'London HQ', 'London', 'UK');
INSERT INTO company_branches (branch_code, branch_name, city, country) VALUES ('NYC01', 'New York Branch', 'New York', 'USA');
INSERT INTO company_branches (branch_code, branch_name, city, country) VALUES ('BER01', 'Berlin Office', 'Berlin', 'Germany');
INSERT INTO company_branches (branch_code, branch_name, city, country) VALUES ('TOK01', 'Tokyo Hub', 'Tokyo', 'Japan');
INSERT INTO company_branches (branch_code, branch_name, city, country) VALUES ('SYD01', 'Sydney Operations', 'Sydney', 'Australia');

INSERT INTO departments (branch_id, dept_name, manager_name, budget_allocation, dept_type) VALUES (1, 'Engineering', 'Alice Smith', 500000.00, 'Technical');
INSERT INTO departments (branch_id, dept_name, manager_name, budget_allocation, dept_type) VALUES (1, 'Human Resources', 'Bob Jones', 150000.00, 'Support');
INSERT INTO departments (branch_id, dept_name, manager_name, budget_allocation, dept_type) VALUES (2, 'Sales', 'Charlie Brown', 300000.00, 'Revenue');
INSERT INTO departments (branch_id, dept_name, manager_name, budget_allocation, dept_type) VALUES (3, 'Logistics', 'Dana White', 250000.00, 'Support');
INSERT INTO departments (branch_id, dept_name, manager_name, budget_allocation, dept_type) VALUES (4, 'R&D', 'Eve Black', 750000.00, 'Technical');

INSERT INTO employee_records (dept_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 5, 'Active');
INSERT INTO employee_records (dept_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (1, 'Jane', 'Roe', 'jane.roe@corp.com', '2021-03-22', 4, 'Active');
INSERT INTO employee_records (dept_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (3, 'Mike', 'Myers', 'mike.myers@corp.com', '2019-11-10', 3, 'Active');
INSERT INTO employee_records (dept_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (5, 'Sara', 'Conner', 'sara.conner@corp.com', '2022-06-05', 6, 'On Leave');
INSERT INTO employee_records (dept_id, first_name, last_name, email, hire_date, salary_grade, status) VALUES (2, 'Tom', 'Hanks', 'tom.hanks@corp.com', '2018-08-30', 2, 'Active');

INSERT INTO inventory_items (item_name, sku, quantity_in_stock, unit_price) VALUES ('Laptop Pro', 'HW-LP-001', 50, 1200.00);
INSERT INTO inventory_items (item_name, sku, quantity_in_stock, unit_price) VALUES ('Office Chair', 'FN-CH-002', 120, 250.00);
INSERT INTO inventory_items (item_name, sku, quantity_in_stock, unit_price) VALUES ('Monitor 27', 'HW-MN-003', 80, 350.00);
INSERT INTO inventory_items (item_name, sku, quantity_in_stock, unit_price) VALUES ('Keyboard Mech', 'HW-KB-004', 200, 80.00);
INSERT INTO inventory_items (item_name, sku, quantity_in_stock, unit_price) VALUES ('Mouse Wireless', 'HW-MS-005', 300, 40.00);

INSERT INTO project_assignments (employee_id, project_name, start_date, assigned_hours) VALUES (1, 'Cloud Migration', '2023-01-01', 120);
INSERT INTO project_assignments (employee_id, project_name, start_date, assigned_hours) VALUES (1, 'Data Backup', '2023-02-01', 80);
INSERT INTO project_assignments (employee_id, project_name, start_date, assigned_hours) VALUES (2, 'Frontend Redesign', '2023-01-15', 150);
INSERT INTO project_assignments (employee_id, project_name, start_date, assigned_hours) VALUES (3, 'Sales Portal', '2023-03-01', 200);
INSERT INTO project_assignments (employee_id, project_name, start_date, assigned_hours) VALUES (4, 'Quantum Computing', '2023-04-01', 500);

INSERT INTO audit_logs (action_type, user_identifier, details) VALUES ('INITIALIZE', 'SystemAdmin', 'Migration completed successfully.');
INSERT INTO audit_logs (action_type, user_identifier, details) VALUES ('DATA_LOAD', 'SystemAdmin', 'Initial inventory records inserted.');
INSERT INTO audit_logs (action_type, user_identifier, details) VALUES ('DATA_LOAD', 'SystemAdmin', 'Departmental records validated.');
INSERT INTO audit_logs (action_type, user_identifier, details) VALUES ('USER_SETUP', 'SystemAdmin', 'Application roles configured.');
INSERT INTO audit_logs (action_type, user_identifier, details) VALUES ('VERIFY', 'SystemAdmin', 'Database sanity check passed.');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE company_branches ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE inventory_items ALTER COLUMN item_name TYPE VARCHAR(150);
ALTER TABLE company_branches ALTER COLUMN branch_name TYPE VARCHAR(150);
ALTER TABLE employee_records ALTER COLUMN email TYPE VARCHAR(150);
ALTER TABLE project_assignments ALTER COLUMN project_name TYPE VARCHAR(150);
ALTER TABLE inventory_items ALTER COLUMN unit_price TYPE NUMERIC(16, 2);
ALTER TABLE departments ALTER COLUMN budget_allocation TYPE NUMERIC(18, 2);
ALTER TABLE employee_records ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE company_branches ADD COLUMN floor_count INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN is_hazardous BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_records ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE company_branches ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN dept_type TYPE VARCHAR(50);
ALTER TABLE employee_records ALTER COLUMN status TYPE VARCHAR(50);
ALTER TABLE inventory_items ALTER COLUMN sku TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN assigned_hours TYPE INTEGER;
ALTER TABLE company_branches ALTER COLUMN branch_code TYPE VARCHAR(20);
ALTER TABLE departments ALTER COLUMN manager_name TYPE VARCHAR(150);
ALTER TABLE employee_records ALTER COLUMN first_name TYPE VARCHAR(100);
ALTER TABLE inventory_items ALTER COLUMN last_restock_date TYPE TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN start_date TYPE DATE;
ALTER TABLE audit_logs ALTER COLUMN user_identifier TYPE VARCHAR(150);
ALTER TABLE company_branches ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE inventory_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE company_branches ALTER COLUMN country TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE employee_records ALTER COLUMN salary_grade SET DEFAULT 0;
ALTER TABLE inventory_items ALTER COLUMN quantity_in_stock SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN is_priority SET DEFAULT FALSE;
ALTER TABLE audit_logs ALTER COLUMN executed_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_branches ALTER COLUMN branch_id DROP DEFAULT;
ALTER TABLE departments ALTER COLUMN dept_id DROP DEFAULT;
ALTER TABLE employee_records ALTER COLUMN employee_id DROP DEFAULT;
ALTER TABLE inventory_items ALTER COLUMN item_id DROP DEFAULT;
ALTER TABLE project_assignments ALTER COLUMN assignment_id DROP DEFAULT;
ALTER TABLE audit_logs ALTER COLUMN log_id DROP DEFAULT;
ALTER TABLE company_branches ALTER COLUMN branch_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_records ALTER COLUMN email SET NOT NULL;
ALTER TABLE inventory_items ALTER COLUMN sku SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE company_branches ALTER COLUMN branch_code SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_id SET NOT NULL;
ALTER TABLE employee_records ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE inventory_items ALTER COLUMN item_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN log_id SET NOT NULL;
ALTER TABLE company_branches ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_records ADD COLUMN department_head_id INTEGER;
ALTER TABLE inventory_items ADD COLUMN supplier_name VARCHAR(150);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(50);