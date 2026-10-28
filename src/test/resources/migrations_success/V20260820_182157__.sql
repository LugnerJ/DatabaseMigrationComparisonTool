DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS addresses CASCADE;
CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id BIGINT REFERENCES departments(department_id),
    address_id BIGINT REFERENCES addresses(address_id),
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'PLANNED',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS employee_projects CASCADE;
CREATE TABLE employee_projects (
    employee_id BIGINT REFERENCES employees(employee_id),
    project_id BIGINT REFERENCES projects(project_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100) DEFAULT 'CONTRIBUTOR',
    PRIMARY KEY (employee_id, project_id)
);
DROP TABLE IF EXISTS client_profiles CASCADE;
CREATE TABLE client_profiles (
    client_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150) NOT NULL,
    contact_email VARCHAR(255) UNIQUE NOT NULL,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    rating INTEGER DEFAULT 5,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS transactions CASCADE;
CREATE TABLE transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT REFERENCES client_profiles(client_id),
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    reference_number UUID DEFAULT gen_random_uuid(),
    description TEXT,
    processed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS inventory_items CASCADE;
CREATE TABLE inventory_items (
    item_id BIGSERIAL PRIMARY KEY,
    item_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS orders CASCADE;
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT REFERENCES client_profiles(client_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'PENDING'
);
DROP TABLE IF EXISTS order_items CASCADE;
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    item_id BIGINT REFERENCES inventory_items(item_id),
    quantity INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(10, 2) NOT NULL
);
DROP TABLE IF EXISTS system_configurations CASCADE;
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT NOT NULL,
    description TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS notifications CASCADE;
CREATE TABLE notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    recipient_email VARCHAR(255) NOT NULL,
    subject VARCHAR(255) NOT NULL,
    body TEXT NOT NULL,
    is_sent BOOLEAN DEFAULT FALSE,
    scheduled_for TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (department_name, department_code, budget, is_active) 
VALUES ('Executive Management', 'EXEC-001', 5000000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) 
VALUES ('Research and Development', 'RND-002', 3500000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) 
VALUES ('Human Resources', 'HR-003', 1200000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) 
VALUES ('Sales and Marketing', 'SALES-004', 2800000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) 
VALUES ('Information Technology', 'IT-005', 4200000.00, TRUE);
INSERT INTO addresses (street, city, state, postal_code, country) 
VALUES ('123 Corporate Parkway', 'Metropolis', 'NY', '10001', 'USA');
INSERT INTO addresses (street, city, state, postal_code, country) 
VALUES ('456 Innovation Way', 'Silicon Valley', 'CA', '94025', 'USA');
INSERT INTO addresses (street, city, state, postal_code, country) 
VALUES ('789 Employee Avenue', 'Chicago', 'IL', '60601', 'USA');
INSERT INTO addresses (street, city, state, postal_code, country) 
VALUES ('321 Market Street', 'San Francisco', 'CA', '94105', 'USA');
INSERT INTO addresses (street, city, state, postal_code, country) 
VALUES ('654 Tech Boulevard', 'Austin', 'TX', '73301', 'USA');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, address_id, metadata) 
VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 120000.00, 1, 1, '{"level": "senior", "clearance": "top"}');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, address_id, metadata) 
VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 95000.00, 2, 2, '{"level": "mid", "clearance": "standard"}');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, address_id, metadata) 
VALUES ('Alice', 'Johnson', 'alice.johnson@company.com', '2019-07-10', 110000.00, 3, 3, '{"level": "senior", "clearance": "standard"}');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, address_id, metadata) 
VALUES ('Bob', 'Brown', 'bob.brown@company.com', '2022-06-01', 80000.00, 4, 4, '{"level": "junior", "clearance": "none"}');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, address_id, metadata) 
VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', '2018-11-05', 135000.00, 5, 5, '{"level": "lead", "clearance": "top"}');
INSERT INTO projects (project_name, project_code, start_date, end_date, estimated_cost, status) 
VALUES ('Cloud Migration Alpha', 'PRJ-CLD-01', '2023-01-01', '2023-12-31', 250000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, project_code, start_date, end_date, estimated_cost, status) 
VALUES ('Next-Gen CRM', 'PRJ-CRM-02', '2023-05-15', '2024-05-15', 450000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, project_code, start_date, end_date, estimated_cost, status) 
VALUES ('HR Automation', 'PRJ-HRA-03', '2023-02-01', '2023-08-30', 80000.00, 'COMPLETED');
INSERT INTO employee_projects (employee_id, project_id, role_in_project) VALUES (1, 1, 'Project Sponsor');
INSERT INTO employee_projects (employee_id, project_id, role_in_project) VALUES (5, 1, 'Lead Architect');
INSERT INTO employee_projects (employee_id, project_id, role_in_project) VALUES (2, 2, 'Lead Developer');
INSERT INTO employee_projects (employee_id, project_id, role_in_project) VALUES (3, 3, 'Product Owner');
INSERT INTO client_profiles (company_name, contact_name, contact_email, account_balance, rating) 
VALUES ('Acme Corporation', 'Wile Coyote', 'wile@acme.com', 15000.00, 4);
INSERT INTO client_profiles (company_name, contact_name, contact_email, account_balance, rating) 
VALUES ('Stark Industries', 'Pepper Potts', 'pepper@stark.com', 75000.00, 5);
INSERT INTO client_profiles (company_name, contact_name, contact_email, account_balance, rating) 
VALUES ('Wayne Enterprises', 'Lucius Fox', 'lucius@wayne.com', 50000.00, 5);
INSERT INTO inventory_items (item_name, sku, unit_price, stock_quantity, reorder_level) 
VALUES ('Enterprise Server Rack', 'HW-SRV-001', 3500.00, 15, 3);
INSERT INTO inventory_items (item_name, sku, unit_price, stock_quantity, reorder_level) 
VALUES ('Developer Workstation Pro', 'HW-WS-002', 2200.00, 40, 10);
INSERT INTO inventory_items (item_name, sku, unit_price, stock_quantity, reorder_level) 
VALUES ('Ergonomic Office Chair', 'FR-CHR-003', 350.00, 100, 20);
INSERT INTO transactions (client_id, amount, transaction_type, description) 
VALUES (1, 5000.00, 'DEPOSIT', 'Initial project advance payment');
INSERT INTO transactions (client_id, amount, transaction_type, description) 
VALUES (2, 25000.00, 'DEPOSIT', 'Quarterly subscription renewal');
INSERT INTO transactions (client_id, amount, transaction_type, description) 
VALUES (3, 12500.00, 'PAYMENT', 'Hardware procurement milestone');
INSERT INTO system_configurations (config_key, config_value, description) 
VALUES ('maintenance_mode', 'false', 'Global flag to restrict application access during updates');
INSERT INTO system_configurations (config_key, config_value, description) 
VALUES ('session_timeout_minutes', '30', 'Inactivity timeout limit for logged-in users');
INSERT INTO system_configurations (config_key, config_value, description) 
VALUES ('max_upload_size_mb', '50', 'Maximum permitted file upload size for documents');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT INSERT, UPDATE ON audit_log TO app_user;
GRANT INSERT, UPDATE ON notifications TO app_user;
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM app_user