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
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    address_line1 TEXT,
    city VARCHAR(100),
    country_code CHAR(2)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_discontinued BOOLEAN DEFAULT FALSE,
    min_stock_level INTEGER DEFAULT 10,
    reorder_quantity INTEGER DEFAULT 50,
    supplier_id INTEGER,
    weight_grams NUMERIC(10, 2),
    is_taxable BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    estimated_delivery DATE,
    notes TEXT,
    currency_code CHAR(3) DEFAULT 'USD',
    discount_applied NUMERIC(15, 2) DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_time NUMERIC(15, 2) NOT NULL,
    line_total NUMERIC(15, 2),
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    is_returned BOOLEAN DEFAULT FALSE,
    batch_number VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    record_id INTEGER,
    user_performed VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_state TEXT,
    new_state TEXT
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

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO products (sku, product_name, unit_price) VALUES ('P-001', 'Generic Widget', 19.99);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'PENDING', 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time) VALUES (1, 1, 1, 19.99);

COMMENT ON TABLE customers IS 'Primary storage for customer demographic data';
COMMENT ON TABLE products IS 'Inventory management of all sellable items';
COMMENT ON TABLE orders IS 'Central repository for transaction history';
COMMENT ON TABLE order_items IS 'Line level detail for order transactions';
COMMENT ON TABLE audit_logs IS 'Traceability log for administrative changes';

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_audit_logs_time ON audit_logs(changed_at);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_customers_active ON customers(is_active);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_performed);
CREATE INDEX idx_products_supplier ON products(supplier_id);
CREATE INDEX idx_customers_country ON customers(country_code);
CREATE INDEX idx_orders_tracking ON orders(tracking_number);
CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_customers_points ON customers(loyalty_points);
CREATE INDEX idx_products_price ON products(unit_price);
CREATE INDEX idx_orders_currency ON orders(currency_code);
CREATE INDEX idx_order_items_batch ON order_items(batch_number);
CREATE INDEX idx_audit_logs_operation ON audit_logs(operation_type);
CREATE INDEX idx_customers_registration ON customers(registration_date);
CREATE INDEX idx_products_stock ON products(stock_quantity);
CREATE INDEX idx_orders_payment ON orders(payment_method);
CREATE INDEX idx_order_items_returned ON order_items(is_returned);
CREATE INDEX idx_audit_logs_record ON audit_logs(record_id);
CREATE INDEX idx_customers_city ON customers(city);
CREATE INDEX idx_products_discontinued ON products(is_discontinued);
CREATE INDEX idx_orders_delivery ON orders(estimated_delivery);
CREATE INDEX idx_order_items_total ON order_items(line_total);