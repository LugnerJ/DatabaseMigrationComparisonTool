DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_directory;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS service_orders;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS auditor_service;
CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_directory (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_head_name VARCHAR(255),
    budget_code INTEGER,
    office_location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    dept_id INTEGER REFERENCES department_directory(dept_id),
    hire_date DATE,
    salary_tier INTEGER,
    performance_rating NUMERIC(3, 2)
);
CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    project_manager_id INTEGER REFERENCES employee_records(emp_id),
    priority_level INTEGER,
    risk_assessment_score INTEGER
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    task_description TEXT,
    assigned_to_emp_id INTEGER REFERENCES employee_records(emp_id),
    due_date TIMESTAMP,
    completion_status VARCHAR(50),
    complexity_index INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    allocation_percentage NUMERIC(5, 2),
    assignment_role VARCHAR(100)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    user_invoking VARCHAR(100),
    timestamp_executed TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details_context TEXT
);
CREATE TABLE system_parameters (
    param_key VARCHAR(100) PRIMARY KEY,
    param_value TEXT,
    last_updated TIMESTAMP
);
CREATE TABLE client_contacts (
    contact_id INTEGER PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(255),
    phone_number VARCHAR(20),
    client_industry VARCHAR(100)
);
CREATE TABLE service_orders (
    order_id INTEGER PRIMARY KEY,
    client_id INTEGER REFERENCES client_contacts(contact_id),
    order_date DATE,
    total_value NUMERIC(15, 2),
    order_status VARCHAR(50)
);
CREATE TABLE invoice_items (
    invoice_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES service_orders(order_id),
    item_name VARCHAR(255),
    quantity INTEGER,
    unit_price NUMERIC(12, 2)
);
GRANT SELECT, INSERT, UPDATE ON department_directory TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON employee_records TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON system_parameters TO migration_manager;
GRANT SELECT ON audit_logs TO auditor_service;
GRANT SELECT ON employee_records TO auditor_service;
GRANT SELECT ON project_metadata TO auditor_service;
INSERT INTO department_directory (dept_id, dept_name, dept_head_name, budget_code, office_location) VALUES (1, 'Engineering', 'Alice Smith', 1001, 'North Wing');
INSERT INTO department_directory (dept_id, dept_name, dept_head_name, budget_code, office_location) VALUES (2, 'Marketing', 'Bob Jones', 1002, 'South Wing');
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id, hire_date, salary_tier, performance_rating) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 5, 4.5);
INSERT INTO employee_records (emp_id, first_name, last_name, email_address, dept_id, hire_date, salary_tier, performance_rating) VALUES (102, 'Jane', 'Brown', 'jbrown@corp.com', 1, '2021-03-22', 4, 4.8);
INSERT INTO project_metadata (project_id, project_title, start_date, project_manager_id, priority_level, risk_assessment_score) VALUES (501, 'Data Migration Phase 1', '2023-06-01', 101, 1, 10);
INSERT INTO project_metadata (project_id, project_title, start_date, project_manager_id, priority_level, risk_assessment_score) VALUES (502, 'Cloud Transition', '2023-09-15', 102, 2, 15);
INSERT INTO system_parameters (param_key, param_value, last_updated) VALUES ('MAX_RETRY_ATTEMPTS', '5', CURRENT_TIMESTAMP);
INSERT INTO system_parameters (param_key, param_value, last_updated) VALUES ('SESSION_TIMEOUT', '3600', CURRENT_TIMESTAMP);
INSERT INTO system_parameters (param_key, param_value, last_updated) VALUES ('ENCRYPTION_ENABLED', 'TRUE', CURRENT_TIMESTAMP);
INSERT INTO client_contacts (contact_id, client_name, contact_email, phone_number, client_industry) VALUES (901, 'Global Tech', 'contact@global.com', '555-0101', 'Technology');
INSERT INTO service_orders (order_id, client_id, order_date, total_value, order_status) VALUES (8001, 901, '2023-10-01', 50000.00, 'Pending');
INSERT INTO invoice_items (invoice_id, order_id, item_name, quantity, unit_price) VALUES (70001, 8001, 'Consulting Hours', 100, 500.00);
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN status_code INTEGER;
ALTER TABLE project_metadata ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_metadata ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE service_orders ADD COLUMN shipping_address TEXT;
ALTER TABLE service_orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE department_directory ADD COLUMN secondary_office VARCHAR(100);
ALTER TABLE department_directory ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;