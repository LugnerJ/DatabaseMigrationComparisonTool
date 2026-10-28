DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    metadata JSON DEFAULT '{}'::json,
    notes TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    last_login TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL,
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_info JSON DEFAULT '{}'::json,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    delivery_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    tracking_number VARCHAR(100),
    internal_comments TEXT,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_purchase NUMERIC(10, 2) NOT NULL CHECK (unit_price_at_purchase >= 0.00),
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED',
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    target_record_id INTEGER,
    previous_state JSON DEFAULT '{}'::json,
    new_state JSON DEFAULT '{}'::json,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES ('Electronics', 'Devices, gadgets and electronic components', TRUE, 1);

INSERT INTO categories (category_name, description, is_featured, display_order) 
VALUES ('Books', 'Paperbacks, hardcovers, and digital publications', FALSE, 2);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, tags)
VALUES (1, 'ELEC-LAP-001', 'High Performance Laptop 15 inch', 1299.99, 45, 2.100, ARRAY['computer', 'laptop', 'electronics']);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, tags)
VALUES (2, 'BOOK-SQL-999', 'Advanced PostgreSQL Migrations Guide', 49.99, 120, 0.650, ARRAY['books', 'database', 'sql']);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, credit_limit)
VALUES ('Jane', 'Doe', 'jane.doe@example.com', '+1-555-019-2834', 150, 2500.00);

INSERT INTO orders (customer_id, order_status, delivery_address, billing_address, shipping_cost, discount_amount, tax_amount, total_amount, internal_comments)
VALUES (1, 'COMPLETED', '123 Main Street, Cityville', '123 Main Street, Cityville', 15.00, 10.00, 105.00, 1409.98, 'Express delivery requested by customer.');

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_purchase, discount_applied, line_total, fulfillment_status)
VALUES (1, 1, 1, 1299.99, 10.00, 1289.99, 'FULFILLED');

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_purchase, discount_applied, line_total, fulfillment_status)
VALUES (1, 2, 2, 49.99, 0.00, 99.98, 'FULFILLED');

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, previous_state, new_state, ip_address)
VALUES ('system_admin', 'INSERT', 'orders', 1, '{}'::json, '{"order_id": 1, "status": "COMPLETED"}'::json, '192.168.1.50')