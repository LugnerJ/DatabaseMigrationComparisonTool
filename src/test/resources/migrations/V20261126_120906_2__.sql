DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    region VARCHAR(50)
);
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER
);
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INTEGER DEFAULT 0,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50),
    shipping_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100)
);
CREATE TABLE product_items (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(15, 2),
    stock_quantity INTEGER,
    last_restock_date DATE,
    min_stock_level INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE ON TABLE suppliers TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE product_items TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;
GRANT SELECT ON TABLE suppliers TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE product_items TO reporting_user;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE product_items ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE product_items ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN website_url VARCHAR(255);
INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Electronic devices and gadgets');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Furniture', 'Home and office furniture');
INSERT INTO suppliers (supplier_id, company_name, contact_name, email, region) VALUES (101, 'Global Tech Inc', 'Alice Smith', 'alice@globaltech.com', 'North America');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO product_items (product_id, category_id, supplier_id, sku, product_name, unit_price, stock_quantity) VALUES (1001, 1, 101, 'GT-001', 'Smartphone X', 799.99, 50);
INSERT INTO product_items (product_id, category_id, supplier_id, sku, product_name, unit_price, stock_quantity) VALUES (1002, 1, 101, 'GT-002', 'Laptop Pro', 1299.99, 20);
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('product_items', 'INSERT', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('customers', 'INSERT', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('suppliers', 'INSERT', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('categories', 'INSERT', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('orders', 'INSERT', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('product_items', 'UPDATE', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('customers', 'UPDATE', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('suppliers', 'UPDATE', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('categories', 'UPDATE', 'admin_migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('orders', 'UPDATE', 'admin_migration');