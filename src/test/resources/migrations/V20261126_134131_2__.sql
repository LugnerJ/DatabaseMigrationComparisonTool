DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS web_app_user;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active',
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code VARCHAR(2)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    order_status VARCHAR(50) DEFAULT 'pending',
    shipping_method VARCHAR(50),
    tracking_number VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE,
    internal_notes TEXT
);

CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES product_categories(category_id),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES product_categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    item_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    supplier_name VARCHAR(255),
    last_restock_date TIMESTAMP WITH TIME ZONE,
    is_taxable BOOLEAN DEFAULT TRUE,
    weight_grams NUMERIC(10, 2),
    dimensions_cm VARCHAR(50),
    manufacturer VARCHAR(255)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action_type VARCHAR(20),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_state TEXT,
    new_state TEXT,
    ip_address VARCHAR(45)
);

CREATE ROLE app_user_role;
CREATE USER web_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO web_app_user;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO app_user_role;
GRANT SELECT, INSERT ON audit_logs TO app_user_role;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE product_categories_category_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE inventory_items_item_id_seq TO app_user_role;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_user_role;

INSERT INTO product_categories (category_name, description) VALUES ('Electronics', 'All electronic gadgets');
INSERT INTO product_categories (category_name, description) VALUES ('Home Appliances', 'Kitchen and living items');
INSERT INTO product_categories (category_name, description) VALUES ('Office Supplies', 'Paper and stationary');

INSERT INTO inventory_items (category_id, sku, item_name, unit_price, stock_quantity) VALUES (1, 'ELC-001', 'Laptop', 999.99, 50);
INSERT INTO inventory_items (category_id, sku, item_name, unit_price, stock_quantity) VALUES (1, 'ELC-002', 'Mouse', 25.50, 200);
INSERT INTO inventory_items (category_id, sku, item_name, unit_price, stock_quantity) VALUES (2, 'HME-001', 'Toaster', 45.00, 30);
INSERT INTO inventory_items (category_id, sku, item_name, unit_price, stock_quantity) VALUES (3, 'OFC-001', 'A4 Paper', 5.99, 500);

INSERT INTO customers (first_name, last_name, email, city) VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Los Angeles');

INSERT INTO orders (customer_id, total_amount, order_status) VALUES (1, 1025.49, 'shipped');
INSERT INTO orders (customer_id, total_amount, order_status) VALUES (2, 5.99, 'pending');

ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE customers ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;

ALTER TABLE inventory_items ADD COLUMN shelf_location VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN warranty_months INTEGER;
ALTER TABLE inventory_items ADD COLUMN color VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN material VARCHAR(100);
ALTER TABLE inventory_items ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN origin_country VARCHAR(50);

ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN delivery_date DATE;
ALTER TABLE orders ADD COLUMN returned BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(10, 2) DEFAULT 0.00;

ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN context_info TEXT;