DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_manager_role;
DROP USER IF EXISTS service_worker;
DROP USER IF EXISTS admin_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line_1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    total_spend NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(15, 2) DEFAULT 0.00,
    tracking_number VARCHAR(100),
    internal_notes TEXT
);

CREATE TABLE product_inventory (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    quantity_in_stock INTEGER DEFAULT 0,
    min_stock_level INTEGER DEFAULT 10,
    supplier_name VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE ROLE app_user_role;
CREATE ROLE app_manager_role;

CREATE USER service_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_role;
GRANT SELECT ON product_inventory TO app_user_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_manager_role;

GRANT app_user_role TO service_worker;
GRANT app_manager_role TO admin_user;

INSERT INTO categories (category_name, description, priority_level) VALUES ('Electronics', 'Devices and gadgets', 1);
INSERT INTO categories (category_name, description, priority_level) VALUES ('Furniture', 'Home and office furnishings', 2);
INSERT INTO categories (category_name, description, priority_level) VALUES ('Books', 'Educational and leisure reading', 3);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO product_inventory (category_id, product_name, sku, unit_price, quantity_in_stock) VALUES (1, 'Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO product_inventory (category_id, product_name, sku, unit_price, quantity_in_stock) VALUES (1, 'Mouse', 'MOU-002', 25.50, 200);
INSERT INTO product_inventory (category_id, product_name, sku, unit_price, quantity_in_stock) VALUES (2, 'Office Chair', 'CHR-003', 150.00, 30);

INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.50, 'COMPLETED');
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 150.00, 'PROCESSING');

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('orders', 1, 'INSERT', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('orders', 2, 'INSERT', 'system');

ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE product_inventory ADD COLUMN warehouse_location VARCHAR(50) DEFAULT 'Main';
ALTER TABLE categories ADD COLUMN display_color VARCHAR(20) DEFAULT '#FFFFFF';

UPDATE product_inventory SET quantity_in_stock = quantity_in_stock - 1 WHERE sku = 'LAP-001';
UPDATE customers SET total_spend = 1225.50 WHERE email = 'john.doe@example.com';
UPDATE categories SET priority_level = 10 WHERE category_name = 'Electronics';

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('product_inventory', 1, 'UPDATE', 'admin_user');
INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('customers', 1, 'UPDATE', 'admin_user');

CREATE TABLE shipping_methods (
    method_id SERIAL PRIMARY KEY,
    method_name VARCHAR(100),
    cost_multiplier NUMERIC(5, 2)
);

INSERT INTO shipping_methods (method_name, cost_multiplier) VALUES ('Standard', 1.00), ('Express', 2.50), ('Overnight', 5.00);

ALTER TABLE orders ADD COLUMN shipping_method_id INTEGER REFERENCES shipping_methods(method_id);

CREATE TABLE discounts (
    discount_id SERIAL PRIMARY KEY,
    discount_code VARCHAR(20) UNIQUE,
    percentage NUMERIC(5, 2),
    expiry_date DATE
);

INSERT INTO discounts (discount_code, percentage, expiry_date) VALUES ('SAVE10', 10.00, '2025-12-31');

ALTER TABLE orders ADD COLUMN discount_id INTEGER REFERENCES discounts(discount_id);

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('shipping_methods', 1, 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, record_id, action_type, performed_by) VALUES ('discounts', 1, 'INSERT', 'admin_user');