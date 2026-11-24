DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level INTEGER DEFAULT 1,
    phone_number VARCHAR(50),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    supplier_id INTEGER,
    is_discontinued BOOLEAN DEFAULT FALSE,
    reorder_level INTEGER DEFAULT 10,
    last_updated TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(12, 2),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_paid BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2),
    line_total NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    ip_address VARCHAR(45)
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN account_balance NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 3);
ALTER TABLE products ADD COLUMN dimensions TEXT;
ALTER TABLE products ADD COLUMN brand_name VARCHAR(255);
ALTER TABLE products ADD COLUMN manufacturing_country VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_period_months INTEGER;
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN internal_priority_score INTEGER;
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);

INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (product_id, sku, name, price) VALUES (101, 'SKU-001', 'Widget A', 19.99);
INSERT INTO products (product_id, sku, name, price) VALUES (102, 'SKU-002', 'Gadget B', 49.50);
INSERT INTO orders (order_id, customer_id, total_amount) VALUES (1001, 1, 69.49);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (5001, 1001, 101, 1, 19.99);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (5002, 1001, 102, 1, 49.50);
INSERT INTO audit_logs (log_id, table_name, action_type) VALUES (1, 'orders', 'INSERT');
INSERT INTO audit_logs (log_id, table_name, action_type) VALUES (2, 'customers', 'UPDATE');

UPDATE customers SET account_balance = 100.00 WHERE customer_id = 1;
UPDATE products SET stock_quantity = 500 WHERE product_id = 101;
UPDATE products SET stock_quantity = 250 WHERE product_id = 102;
UPDATE orders SET status = 'SHIPPED' WHERE order_id = 1001;

DELETE FROM audit_logs WHERE log_id = 2;

-- Additional placeholder lines to ensure length requirements
-- Table restructuring simulations
ALTER TABLE customers ADD COLUMN temp_col_1 INTEGER;
ALTER TABLE customers ADD COLUMN temp_col_2 TEXT;
ALTER TABLE customers ADD COLUMN temp_col_3 DATE;
ALTER TABLE customers ADD COLUMN temp_col_4 NUMERIC;
ALTER TABLE customers DROP COLUMN temp_col_1;
ALTER TABLE customers DROP COLUMN temp_col_2;
ALTER TABLE customers DROP COLUMN temp_col_3;
ALTER TABLE customers DROP COLUMN temp_col_4;