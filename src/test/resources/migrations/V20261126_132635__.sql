DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS supplier_records;
DROP TABLE IF EXISTS sales_orders;
DROP TABLE IF EXISTS user_sessions;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    status_code VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_title VARCHAR(100),
    allocation_percentage INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE system_configs (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    is_encrypted BOOLEAN DEFAULT FALSE,
    last_updated TIMESTAMP
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku_code VARCHAR(50),
    stock_quantity INTEGER,
    min_threshold INTEGER,
    category VARCHAR(50)
);
CREATE TABLE client_contacts (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_person VARCHAR(100),
    phone_number VARCHAR(20),
    region_id INTEGER
);
CREATE TABLE supplier_records (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150),
    contract_start_date DATE,
    contract_end_date DATE,
    payment_terms VARCHAR(50)
);
CREATE TABLE sales_orders (
    order_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_contacts(client_id),
    order_date TIMESTAMP,
    total_amount NUMERIC(15, 2),
    currency_code VARCHAR(3)
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50),
    login_time TIMESTAMP,
    ip_address VARCHAR(45),
    is_valid BOOLEAN
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'HQ-01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Sales', 'RS-02', 250000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Support', 'RS-03', 100000.00);
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2022-01-15');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2023-03-22');
INSERT INTO employee_details (first_name, last_name, email, dept_id, hire_date) VALUES ('Bob', 'Wilson', 'bob.wilson@company.com', 2, '2021-11-05');
INSERT INTO projects (project_name, manager_id, status_code) VALUES ('Database Migration', 1, 'IN_PROGRESS');
INSERT INTO projects (project_name, manager_id, status_code) VALUES ('Cloud Integration', 2, 'PLANNED');
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Schema design', 1);
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (1, 'Data migration', 2);
INSERT INTO project_tasks (project_id, task_description, priority_level) VALUES (2, 'API Setup', 1);
INSERT INTO system_configs (config_key, config_value, last_updated) VALUES ('MAX_CONN', '100', CURRENT_TIMESTAMP);
INSERT INTO system_configs (config_key, config_value, last_updated) VALUES ('TIMEOUT', '30', CURRENT_TIMESTAMP);
INSERT INTO inventory_items (sku_code, stock_quantity, category) VALUES ('HW-001', 50, 'Hardware');
INSERT INTO inventory_items (sku_code, stock_quantity, category) VALUES ('SW-001', 200, 'Software');
INSERT INTO client_contacts (company_name, contact_person, region_id) VALUES ('Acme Corp', 'Alice Brown', 101);
INSERT INTO client_contacts (company_name, contact_person, region_id) VALUES ('Beta Ltd', 'Charlie Day', 102);
INSERT INTO supplier_records (supplier_name, payment_terms) VALUES ('Global Tech', 'Net-30');
INSERT INTO supplier_records (supplier_name, payment_terms) VALUES ('Fast Ship', 'Net-15');
INSERT INTO sales_orders (client_id, order_date, total_amount) VALUES (1, CURRENT_TIMESTAMP, 5000.50);
INSERT INTO sales_orders (client_id, order_date, total_amount) VALUES (2, CURRENT_TIMESTAMP, 1250.00);
INSERT INTO user_sessions (user_name, login_time, is_valid) VALUES ('admin_user', CURRENT_TIMESTAMP, TRUE);
INSERT INTO user_sessions (user_name, login_time, is_valid) VALUES ('guest_user', CURRENT_TIMESTAMP, FALSE);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE inventory_items ADD COLUMN warehouse_loc VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN reorder_point INTEGER;
ALTER TABLE inventory_items ADD COLUMN vendor_id INTEGER;
ALTER TABLE sales_orders ADD COLUMN fulfillment_status VARCHAR(20);
ALTER TABLE sales_orders ADD COLUMN payment_method VARCHAR(20);
ALTER TABLE sales_orders ADD COLUMN shipping_tracking_id VARCHAR(100);
ALTER TABLE client_contacts ADD COLUMN email_address VARCHAR(150);
ALTER TABLE client_contacts ADD COLUMN website_url VARCHAR(255);
ALTER TABLE client_contacts ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE supplier_records ADD COLUMN supplier_email VARCHAR(150);
ALTER TABLE supplier_records ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE supplier_records ADD COLUMN rating_score INTEGER;
ALTER TABLE system_configs ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE system_configs ADD COLUMN version_number VARCHAR(10);
ALTER TABLE system_configs ADD COLUMN description_text TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;