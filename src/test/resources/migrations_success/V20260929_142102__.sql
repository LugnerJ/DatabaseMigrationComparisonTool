DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS erp_admin_user;
DROP USER IF EXISTS erp_read_user;
DROP USER IF EXISTS erp_write_user;

CREATE USER erp_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    manager_name VARCHAR(100),
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    description TEXT,
    office_location VARCHAR(255),
    cost_center_code VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    is_full_time BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150),
    contact_title VARCHAR(100),
    contact_email VARCHAR(150),
    phone VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    website TEXT,
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(50),
    billing_address VARCHAR(255) NOT NULL,
    shipping_address VARCHAR(255) NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00,
    is_tax_exempt BOOLEAN DEFAULT FALSE,
    registration_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(50) DEFAULT 'Active',
    notes TEXT
);

CREATE TABLE inventory (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    barcode VARCHAR(100),
    description TEXT,
    supplier_id INTEGER REFERENCES suppliers(supplier_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    retail_price NUMERIC(10, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via VARCHAR(100),
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(200),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    order_status VARCHAR(50) DEFAULT 'Pending',
    payment_method VARCHAR(50)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    item_id INTEGER NOT NULL REFERENCES inventory(item_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_rate NUMERIC(4, 3) DEFAULT 0.000,
    notes TEXT
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    changed_by VARCHAR(100) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);

ALTER TABLE departments ADD COLUMN division_name VARCHAR(100) DEFAULT 'Global';
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(150);
ALTER TABLE inventory ADD COLUMN storage_location VARCHAR(100);

INSERT INTO departments (department_name, manager_name, budget, description, office_location, cost_center_code) VALUES
('Corporate Administration', 'Alice Vance', 1200000.00, 'Central management and executive offices', 'Building A, Suite 400', 'CC-ADMIN-01'),
('Research and Development', 'Bob Smith', 2500000.00, 'Product engineering and innovation lab', 'Building B, Lab 2', 'CC-RD-02'),
('Sales and Marketing', 'Charlie Brown', 1800000.00, 'Global sales campaigns and customer relations', 'Building A, Suite 100', 'CC-SALES-03');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, is_full_time, notes) VALUES
('John', 'Doe', 'john.doe@company.com', '555-0192', '2020-01-15', 'Chief Executive Officer', 150000.00, 1, TRUE, 'Founding executive'),
('Jane', 'Miller', 'jane.miller@company.com', '555-0193', '2021-03-22', 'Lead Engineer', 110000.00, 2, TRUE, 'Expert in legacy systems migration'),
('Sarah', 'Connors', 'sarah.connors@company.com', '555-0194', '2022-06-01', 'Sales Director', 95000.00, 3, TRUE, 'Bilingual professional');

INSERT INTO suppliers (company_name, contact_name, contact_title, contact_email, phone, address, city, postal_code, country, website, is_preferred) VALUES
('Global Parts Corp', 'David Wright', 'Sales Manager', 'david@globalparts.com', '555-9876', '123 Industrial Way', 'Chicago', '60601', 'USA', 'http://www.globalparts.com', TRUE),
('TechLogistics Ltd', 'Emma Stone', 'Operations Director', 'emma@techlogistics.co.uk', '44-20-7946-0192', '45 High St', 'London', 'EC1A 1BB', 'UK', 'http://www.techlogistics.co.uk', FALSE);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, billing_address, shipping_address, credit_limit, is_tax_exempt, status) VALUES
('Acme Industries', 'Wile', 'Coyote', 'wile@acme.com', '555-4321', 'Desert Road 1', 'Desert Road 1', 50000.00, FALSE, 'Active'),
('Cyberdyne Systems', 'Miles', 'Dyson', 'miles@cyberdyne.com', '555-1997', 'Skynet Blvd 101', 'Skynet Blvd 101', 100000.00, TRUE, 'Active');

INSERT INTO inventory (item_name, sku, barcode, description, supplier_id, unit_price, retail_price, quantity_in_stock, reorder_level) VALUES
('High Performance Server Case', 'CHASSIS-HP-01', '123456789012', '4U rackmount server chassis with redundant power supplies', 2, 120.00, 199.99, 50, 10),
('Precision Copper Screws', 'SCREW-COP-05', '987654321098', 'Industrial grade copper alloy screws, pack of 100', 1, 5.50, 12.50, 1200, 100);

INSERT INTO orders (customer_id, employee_id, ship_via, freight_charge, ship_name, ship_address, ship_city, ship_postal_code, ship_country, order_status, payment_method) VALUES
(1, 3, 'FedEx Express', 75.50, 'Acme Industries HQ', 'Desert Road 1', 'Phoenix', '85001', 'USA', 'Processing', 'Credit Card'),
(2, 2, 'DHL Global', 150.00, 'Cyberdyne Lab A', 'Skynet Blvd 101', 'Sunnyvale', '94085', 'USA', 'Pending', 'Bank Transfer');

INSERT INTO order_items (order_id, item_id, quantity, unit_price, discount_rate, notes) VALUES
(1, 2, 10, 12.50, 0.05, 'Bulk discount applied to screw packs'),
(2, 1, 5, 199.99, 0.00, 'Urgent shipping requested for server cases');

INSERT INTO audit_logs (table_name, operation_type, record_id, changed_by, old_value, new_value, ip_address) VALUES
('departments', 'INSERT', 1, 'system_migration', NULL, '{"department_name": "Corporate Administration", "budget": 1200000.00}', '127.0.0.1'),
('employees', 'INSERT', 1, 'system_migration', NULL, '{"first_name": "John", "last_name": "Doe", "email": "john.doe@company.com"}', '127.0.0.1');

GRANT SELECT ON TABLE departments TO erp_read_user;
GRANT SELECT ON TABLE employees TO erp_read_user;
GRANT SELECT ON TABLE suppliers TO erp_read_user;
GRANT SELECT ON TABLE customers TO erp_read_user;
GRANT SELECT ON TABLE inventory TO erp_read_user;
GRANT SELECT ON TABLE orders TO erp_read_user;
GRANT SELECT ON TABLE order_items TO erp_read_user;
GRANT SELECT ON TABLE audit_logs TO erp_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO erp_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO erp_write_user;

GRANT ALL PRIVILEGES ON TABLE departments TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE suppliers TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE customers TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE inventory TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE orders TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE order_items TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO erp_admin_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO erp_write_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO erp_write_user;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq TO erp_write_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO erp_write_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_item_id_seq TO erp_write_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO erp_write_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO erp_write_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO erp_write_user;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO erp_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO erp_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE suppliers_supplier_id_seq TO erp_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE customers_customer_id_seq TO erp_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE inventory_item_id_seq TO erp_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE orders_order_id_seq TO erp_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE order_items_order_item_id_seq TO erp_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_log_id_seq TO erp_admin_user;