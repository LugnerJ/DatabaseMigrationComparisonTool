DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INTEGER DEFAULT 0
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase NUMERIC(15, 2) NOT NULL,
    discount NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT SELECT ON TABLE categories TO report_viewer;
GRANT SELECT ON TABLE products TO report_viewer;
GRANT SELECT ON TABLE customers TO report_viewer;
GRANT SELECT ON TABLE orders TO report_viewer;
GRANT SELECT ON TABLE order_items TO report_viewer;
INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Gadgets and hardware');
INSERT INTO categories (category_name, description) VALUES ('Home', 'Furniture and appliances');
INSERT INTO categories (category_name, description) VALUES ('Books', 'Literary works');
INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity) VALUES (1, 'Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity) VALUES (1, 'Smartphone', 'PHO-001', 800.00, 100);
INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity) VALUES (2, 'Desk Lamp', 'DL-001', 25.50, 200);
INSERT INTO products (category_id, product_name, sku, unit_price, stock_quantity) VALUES (3, 'Novel', 'BOK-001', 15.00, 500);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'PENDING', 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 1200.00);
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('customers', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('orders', 'INSERT', 'system');
ALTER TABLE categories ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN transaction_id UUID DEFAULT gen_random_uuid();