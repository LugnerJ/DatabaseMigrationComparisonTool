DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    preferred_language VARCHAR(5) DEFAULT 'en',
    billing_address TEXT,
    shipping_address TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    supplier_id INTEGER,
    last_restock_date DATE,
    reorder_level INTEGER,
    weight_grams NUMERIC(10, 2),
    manufacturer VARCHAR(100)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_method VARCHAR(50),
    tracking_number VARCHAR(100),
    is_paid BOOLEAN DEFAULT FALSE,
    payment_method VARCHAR(50),
    notes TEXT,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    discount_amount NUMERIC(15, 2) DEFAULT 0.00,
    employee_id INTEGER
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase NUMERIC(15, 2) NOT NULL,
    line_discount NUMERIC(15, 2) DEFAULT 0.00,
    tax_rate_applied NUMERIC(5, 2) DEFAULT 0.00,
    shipment_status VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100),
    table_name VARCHAR(100),
    affected_rows INTEGER,
    previous_value TEXT,
    new_value TEXT,
    session_id VARCHAR(100),
    client_ip VARCHAR(45)
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON customers TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT ON audit_logs TO report_user;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_login_date TIMESTAMP;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS shelf_location VARCHAR(20);
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_period_months INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_wrap_included BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_customers_active ON customers(is_active);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_customers_name ON customers(last_name, first_name);
CREATE INDEX idx_products_price ON products(unit_price);
CREATE INDEX idx_orders_payment ON orders(is_paid);
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_name);
CREATE INDEX idx_customers_loyalty ON customers(loyalty_points);
CREATE INDEX idx_products_stock ON products(stock_quantity);
CREATE INDEX idx_orders_tracking ON orders(tracking_number);
CREATE INDEX idx_order_items_shipment ON order_items(shipment_status);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_performed);
CREATE INDEX idx_customers_phone ON customers(phone_number);
CREATE INDEX idx_products_supplier ON products(supplier_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_audit_logs_client_ip ON audit_logs(client_ip);
CREATE INDEX idx_products_discontinued ON products(is_discontinued);
CREATE INDEX idx_customers_created ON customers(created_at);