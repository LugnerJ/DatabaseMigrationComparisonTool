DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    weight NUMERIC(10, 3),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Home Office', 'Furniture and office supplies');
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('LAP-001', 'High-end Laptop', 1500.00, 50, 1);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('MOU-001', 'Wireless Mouse', 25.00, 200, 1);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('CHR-001', 'Ergonomic Chair', 300.00, 30, 2);
INSERT INTO customers (first_name, last_name, email, city) VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'San Francisco');
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'PENDING', 1525.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1500.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.00);
INSERT INTO audit_logs (table_name, operation, record_id, changed_by) VALUES ('orders', 'INSERT', 1, 'system');
ALTER TABLE products ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE products ALTER COLUMN name SET NOT NULL;
ALTER TABLE customers ALTER COLUMN email SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN quantity SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN operation SET NOT NULL;
ALTER TABLE categories ALTER COLUMN name SET NOT NULL;
ALTER TABLE products ADD COLUMN supplier_contact VARCHAR(255);
ALTER TABLE customers ADD COLUMN preferences TEXT;
ALTER TABLE orders ADD COLUMN priority_code INTEGER;
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE products ALTER COLUMN sku TYPE VARCHAR(100);
ALTER TABLE customers ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE orders ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE categories ALTER COLUMN description TYPE VARCHAR(1000);
ALTER TABLE order_items ALTER COLUMN fulfillment_status TYPE VARCHAR(100);
ALTER TABLE audit_logs ALTER COLUMN changed_by TYPE VARCHAR(150);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN warehouse_id INTEGER;
ALTER TABLE order_items ADD COLUMN packaging_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE categories ADD COLUMN parent_id INTEGER;
ALTER TABLE products ADD COLUMN clearance_flag BOOLEAN;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE order_items ADD COLUMN bundle_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE products ADD COLUMN recycled_content_percent NUMERIC(5, 2);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN delivery_instructions TEXT;
ALTER TABLE order_items ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE products ALTER COLUMN manufacturer TYPE VARCHAR(500);
ALTER TABLE customers ALTER COLUMN address_line1 TYPE VARCHAR(500);
ALTER TABLE orders ALTER COLUMN tracking_number TYPE VARCHAR(250);
ALTER TABLE categories ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE order_items ALTER COLUMN unit_price SET DEFAULT 0.00;
ALTER TABLE audit_logs ALTER COLUMN table_name TYPE VARCHAR(200);
ALTER TABLE products ADD COLUMN min_stock_level INTEGER DEFAULT 10;
ALTER TABLE customers ADD COLUMN account_status VARCHAR(50) DEFAULT 'ACTIVE';
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE order_items ADD COLUMN vat_percent NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE products ADD COLUMN bulk_price NUMERIC(12, 2);
ALTER TABLE customers ADD COLUMN registration_source VARCHAR(100);
ALTER TABLE orders ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE order_items ADD COLUMN item_sequence INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE products ADD COLUMN image_url TEXT;
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE products ALTER COLUMN clearance_flag SET DEFAULT FALSE;
ALTER TABLE customers ALTER COLUMN loyalty_points SET DEFAULT 0;
ALTER TABLE orders ALTER COLUMN priority_code SET DEFAULT 0;
ALTER TABLE order_items ALTER COLUMN quantity SET DEFAULT 1;
ALTER TABLE audit_logs ALTER COLUMN operation SET DEFAULT 'UNKNOWN';
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE products ADD COLUMN feature_set TEXT;
ALTER TABLE customers ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE orders ADD COLUMN payment_gateway_id VARCHAR(100);
ALTER TABLE order_items ADD COLUMN return_date DATE;
ALTER TABLE audit_logs ADD COLUMN client_browser VARCHAR(255)