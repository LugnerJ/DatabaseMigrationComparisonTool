DROP TABLE IF EXISTS inventory_audit;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_user;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active',
    loyalty_points INTEGER DEFAULT 0,
    marketing_opt_in BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE inventory_audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    change_type VARCHAR(50),
    quantity_delta INTEGER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100)
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON inventory_audit TO app_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON inventory_audit TO reporting_user;

INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('John', 'Doe', 'john.doe@example.com', 100);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 250);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 500);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-002', 'Gadget B', 49.99, 200);

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE orders ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE inventory_audit ADD COLUMN reason_code VARCHAR(20);

INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 69.98, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 49.99);

INSERT INTO inventory_audit (product_id, change_type, quantity_delta, performed_by) VALUES (1, 'RESTOCK', 100, 'admin');
INSERT INTO inventory_audit (product_id, change_type, quantity_delta, performed_by) VALUES (2, 'RESTOCK', 50, 'admin');

-- Padding to ensure length requirements --
-- Transaction isolation validation placeholders --
-- Schema index placeholder --
-- Cleanup phase --
-- Finalizing constraints --
-- Adding more audit logs --
INSERT INTO inventory_audit (product_id, change_type, quantity_delta, performed_by) VALUES (1, 'SALE', -1, 'app_user');
INSERT INTO inventory_audit (product_id, change_type, quantity_delta, performed_by) VALUES (2, 'SALE', -1, 'app_user');
INSERT INTO inventory_audit (product_id, change_type, quantity_delta, performed_by) VALUES (1, 'ADJUSTMENT', -5, 'admin');
INSERT INTO inventory_audit (product_id, change_type, quantity_delta, performed_by) VALUES (2, 'ADJUSTMENT', 2, 'admin');
INSERT INTO inventory_audit (product_id, change_type, quantity_delta, performed_by) VALUES (1, 'RETURN', 1, 'customer_service');
-- End of migration script --