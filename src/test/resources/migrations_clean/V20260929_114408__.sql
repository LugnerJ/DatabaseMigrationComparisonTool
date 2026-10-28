DROP VIEW IF EXISTS order_summaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    weight_kg NUMERIC(8, 3),
    is_digital BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_point INTEGER NOT NULL DEFAULT 10,
    last_restocked TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100),
    billing_address_street VARCHAR(255),
    billing_address_city VARCHAR(100),
    billing_address_state VARCHAR(100),
    billing_address_postal_code VARCHAR(20),
    billing_address_country VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_item_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE RESTRICT,
    payment_method VARCHAR(50) NOT NULL,
    payment_gateway VARCHAR(100),
    transaction_id VARCHAR(255) UNIQUE,
    payment_status VARCHAR(50) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    error_message TEXT,
    processed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE RESTRICT,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipment_status VARCHAR(50) NOT NULL,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action VARCHAR(20) NOT NULL,
    old_value JSONB,
    new_value JSONB,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_inventory_product ON inventory (product_id);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_number ON orders (order_number);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_payments_order ON payments (order_id);
CREATE INDEX idx_shipments_order ON shipments (order_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs (table_name, record_id);

ALTER TABLE shipments ADD COLUMN return_tracking_number VARCHAR(150);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;

CREATE VIEW order_summaries AS
SELECT 
    o.order_id,
    o.order_number,
    o.order_status,
    c.customer_id,
    COALESCE(c.middle_name, '') AS customer_middle_name,
    c.first_name || ' ' || COALESCE(c.middle_name || ' ', '') || c.last_name AS customer_full_name,
    c.email AS customer_email,
    o.total_amount,
    (SELECT COUNT(*) FROM order_items oi WHERE oi.order_id = o.order_id) AS total_items,
    (SELECT SUM(oi.quantity) FROM order_items oi WHERE oi.order_id = o.order_id) AS total_quantity,
    p.payment_status,
    p.payment_method,
    s.shipment_status,
    s.carrier_name,
    s.tracking_number,
    o.created_at AS order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN shipments s ON o.order_id = s.order_id;

GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON categories TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON inventory TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON payments TO app_reader;
GRANT SELECT ON shipments TO app_reader;
GRANT SELECT ON audit_logs TO app_reader;
GRANT SELECT ON order_summaries TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;