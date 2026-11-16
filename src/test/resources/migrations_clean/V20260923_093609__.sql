DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_writer_user;
DROP USER IF EXISTS maintenance_user;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS discounts;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER maintenance_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    category VARCHAR(100),
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE discounts (
    discount_id BIGSERIAL PRIMARY KEY,
    discount_code VARCHAR(50) UNIQUE NOT NULL,
    discount_type VARCHAR(20) NOT NULL,
    value NUMERIC(12, 2) NOT NULL,
    start_date TIMESTAMP WITH TIME ZONE NOT NULL,
    end_date TIMESTAMP WITH TIME ZONE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    discount_id BIGINT REFERENCES discounts(discount_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100) NOT NULL,
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER NOT NULL,
    quantity_reserved INTEGER DEFAULT 0,
    reorder_threshold INTEGER DEFAULT 10,
    last_restocked TIMESTAMP WITH TIME ZONE
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(255),
    shipment_status VARCHAR(50) NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    review_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSONB,
    new_values JSONB
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_shipments_order_id ON shipments(order_id);
CREATE INDEX idx_product_reviews_product_id ON product_reviews(product_id);

ALTER TABLE products ADD COLUMN promo_code VARCHAR(50) DEFAULT NULL;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;

INSERT INTO customers (first_name, last_name, email, phone_number, metadata, loyalty_points) VALUES 
('John', 'Doe', 'john.doe@example.com', '+15550100', '{"tags": ["VIP", "Early Adopter"], "preferences": {"marketing": true}}', 150),
('Jane', 'Smith', 'jane.smith@example.com', '+15550101', '{"tags": ["Regular"], "preferences": {"marketing": false}}', 45),
('Alice', 'Johnson', 'alice.johnson@example.com', NULL, '{"tags": ["Corporate"], "preferences": {"marketing": true}}', 500),
('Bob', 'Miller', 'bob.miller@example.com', '+15550103', '{"tags": ["Inactive"], "preferences": {"marketing": false}}', 0);

INSERT INTO products (sku, product_name, description, price, cost_price, category, weight_kg) VALUES
('PROD-A-001', 'Ergonomic Office Chair', 'High-back ergonomic chair with lumbar support', 299.99, 120.00, 'Furniture', 15.500),
('PROD-B-002', 'Mechanical Keyboard', 'RGB backlit mechanical keyboard with blue switches', 89.99, 35.00, 'Electronics', 1.200),
('PROD-C-003', 'Ultra-Wide Monitor', '34-inch curved ultra-wide gaming monitor', 450.00, 210.00, 'Electronics', 8.400),
('PROD-D-004', 'Standing Desk', 'Dual-motor electric standing desk with memory presets', 599.99, 300.00, 'Furniture', 32.000);

INSERT INTO discounts (discount_code, discount_type, value, start_date, end_date, is_active) VALUES
('WINTER10', 'Percentage', 10.00, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP + INTERVAL '20 days', TRUE),
('FREESHIP', 'Fixed', 15.00, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '15 days', TRUE);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, quantity_reserved, reorder_threshold, last_restocked)
SELECT product_id, 'WH-ALPHA-01', 50, 5, 10, CURRENT_TIMESTAMP FROM products WHERE sku = 'PROD-A-001' UNION ALL
SELECT product_id, 'WH-BETA-02', 120, 15, 20, CURRENT_TIMESTAMP FROM products WHERE sku = 'PROD-B-002' UNION ALL
SELECT product_id, 'WH-ALPHA-03', 30, 2, 5, CURRENT_TIMESTAMP FROM products WHERE sku = 'PROD-C-003' UNION ALL
SELECT product_id, 'WH-GAMMA-01', 15, 1, 5, CURRENT_TIMESTAMP FROM products WHERE sku = 'PROD-D-004';

INSERT INTO orders (customer_id, discount_id, order_date, status, total_amount, tax_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country)
SELECT c.customer_id, d.discount_id, CURRENT_TIMESTAMP - INTERVAL '2 days', 'Shipped', 350.98, 28.08, '123 Main St', 'Seattle', 'WA', '98101', 'USA'
FROM customers c, discounts d WHERE c.email = 'john.doe@example.com' AND d.discount_code = 'WINTER10';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount)
SELECT o.order_id, p.product_id, 1, 299.99, 30.00
FROM orders o, products p
WHERE o.total_amount = 350.98 AND p.sku = 'PROD-A-001';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount)
SELECT o.order_id, p.product_id, 1, 89.99, 9.00
FROM orders o, products p
WHERE o.total_amount = 350.98 AND p.sku = 'PROD-B-002';

INSERT INTO orders (customer_id, discount_id, order_date, status, total_amount, tax_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country)
SELECT customer_id, NULL, CURRENT_TIMESTAMP, 'Processing', 450.00, 36.00, '456 Oak Rd', 'Austin', 'TX', '73301', 'USA'
FROM customers WHERE email = 'jane.smith@example.com';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount)
SELECT o.order_id, p.product_id, 1, 450.00, 0.00
FROM orders o, products p
WHERE o.total_amount = 450.00 AND p.sku = 'PROD-C-003';

INSERT INTO shipments (order_id, carrier, tracking_number, shipment_status, shipped_date, estimated_delivery)
SELECT order_id, 'FedEx', '1A2B3C4D5E6F', 'In Transit', CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '3 days'
FROM orders WHERE status = 'Shipped';

INSERT INTO product_reviews (product_id, customer_id, rating, review_text)
SELECT p.product_id, c.customer_id, 5, 'Absolutely amazing chair, worth every penny!'
FROM products p, customers c
WHERE p.sku = 'PROD-A-001' AND c.email = 'john.doe@example.com';

INSERT INTO audit_logs (table_name, action_type, performed_by, old_values, new_values) VALUES
('customers', 'INSERT', 'migration_runner', NULL, '{"customer_id": 1, "email": "john.doe@example.com"}'),
('products', 'INSERT', 'migration_runner', NULL, '{"product_id": 1, "sku": "PROD-A-001"}'),
('discounts', 'INSERT', 'migration_runner', NULL, '{"discount_id": 1, "discount_code": "WINTER10"}');

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO app_writer_user;
GRANT USAGE ON SCHEMA public TO maintenance_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON discounts TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_reviews TO app_writer_user;
GRANT SELECT, INSERT ON audit_logs TO app_writer_user;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE ON ALL TABLES IN SCHEMA public TO maintenance_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE discounts_discount_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE product_reviews_review_id_seq TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_writer_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO maintenance_user;