DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    loyalty_points INTEGER DEFAULT 0,
    metadata JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_customer_email CHECK (length(email) >= 5 AND email LIKE '%_@_%._%'),
    CONSTRAINT chk_customer_points CHECK (loyalty_points >= 0)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_category_slug CHECK (length(slug) >= 3 AND slug ~ '^[a-z0-9\-]+$')
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id INTEGER NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price_multiplier NUMERIC(10, 4) DEFAULT (1.0000 + 0.0500 - 0.0200 + (0.0100 * 3.0000)),
    base_price NUMERIC(12, 2) NOT NULL,
    tax_rate NUMERIC(5, 2) DEFAULT 0.19,
    stock_level INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_product_price CHECK (base_price > 0.00),
    CONSTRAINT chk_product_tax CHECK (tax_rate >= 0.00 AND tax_rate <= 1.00),
    CONSTRAINT chk_product_stock CHECK (stock_level >= 0 AND reorder_level >= 0)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(50) NOT NULL,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    tax_cost NUMERIC(12, 2) DEFAULT 0.00,
    total_cost NUMERIC(12, 2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    delivery_address_street VARCHAR(255),
    delivery_address_city VARCHAR(100),
    delivery_address_state VARCHAR(100),
    delivery_address_zip VARCHAR(20),
    delivery_address_country VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_order_costs CHECK (shipping_cost >= 0.00 AND tax_cost >= 0.00 AND total_cost >= 0.00)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_order_item_qty CHECK (quantity > 0),
    CONSTRAINT chk_order_item_price CHECK (unit_price >= 0.00 AND tax_amount >= 0.00 AND discount_amount >= 0.00)
);

CREATE TABLE shipping_details (
    shipping_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    carrier_name VARCHAR(100),
    tracking_number VARCHAR(150),
    shipping_status VARCHAR(50),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    transaction_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    payment_gateway VARCHAR(100),
    gateway_reference VARCHAR(255),
    amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    error_message TEXT,
    processed_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_payment_amount CHECK (amount > 0.00)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id UUID NOT NULL,
    quantity_changed INTEGER NOT NULL,
    reason VARCHAR(255),
    reference_order_id UUID,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE support_tickets (
    ticket_id UUID PRIMARY KEY,
    customer_id UUID,
    subject VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    status VARCHAR(50) DEFAULT 'OPEN',
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    assigned_agent_id UUID,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id VARCHAR(100) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE categories 
    ADD CONSTRAINT fk_categories_parent 
    FOREIGN KEY (parent_category_id) 
    REFERENCES categories(category_id);

ALTER TABLE products 
    ADD CONSTRAINT fk_products_category 
    FOREIGN KEY (category_id) 
    REFERENCES categories(category_id);

ALTER TABLE orders 
    ADD CONSTRAINT fk_orders_customer 
    FOREIGN KEY (customer_id) 
    REFERENCES customers(customer_id);

ALTER TABLE order_items 
    ADD CONSTRAINT fk_order_items_order 
    FOREIGN KEY (order_id) 
    REFERENCES orders(order_id);

ALTER TABLE order_items 
    ADD CONSTRAINT fk_order_items_product 
    FOREIGN KEY (product_id) 
    REFERENCES products(product_id);

ALTER TABLE shipping_details 
    ADD CONSTRAINT fk_shipping_order 
    FOREIGN KEY (order_id) 
    REFERENCES orders(order_id);

ALTER TABLE payment_transactions 
    ADD CONSTRAINT fk_payments_order 
    FOREIGN KEY (order_id) 
    REFERENCES orders(order_id);

ALTER TABLE inventory_logs 
    ADD CONSTRAINT fk_inventory_product 
    FOREIGN KEY (product_id) 
    REFERENCES products(product_id);

ALTER TABLE support_tickets 
    ADD CONSTRAINT fk_support_customer 
    FOREIGN KEY (customer_id) 
    REFERENCES customers(customer_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transactions TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_logs TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE support_tickets TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO application_user;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE shipping_details TO reporting_user;
GRANT SELECT ON TABLE payment_transactions TO reporting_user;
GRANT SELECT ON TABLE inventory_logs TO reporting_user;
GRANT SELECT ON TABLE support_tickets TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;

GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE shipping_details TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_logs TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE support_tickets TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE categories_category_id_seq TO application_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_logs_log_id_seq TO application_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_audit_id_seq TO application_user;

GRANT ALL PRIVILEGES ON SEQUENCE categories_category_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE inventory_logs_log_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO migration_admin;

INSERT INTO categories (category_id, parent_category_id, name, description, slug) VALUES 
(1, NULL, 'Electronics', 'Devices and consumer electronics', 'electronics'),
(2, 1, 'Smartphones', 'Mobile devices and cellular phones', 'smartphones'),
(3, 1, 'Laptops', 'High-performance computing notebooks', 'laptops'),
(4, NULL, 'Appliances', 'Household utility devices', 'appliances'),
(5, 4, 'Kitchen', 'Kitchen utensils and appliances', 'kitchen');

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, date_of_birth, status, loyalty_points, metadata) VALUES 
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'John', 'Doe', 'john.doe@enterprise-sandbox.io', '+1-555-0101', '1985-04-12', 'ACTIVE', 120, '{"preferred_payment": "Credit Card", "newsletter_opt_in": true}'),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Jane', 'Smith', 'jane.smith@enterprise-sandbox.io', '+1-555-0102', '1990-11-23', 'ACTIVE', 450, '{"preferred_payment": "PayPal", "newsletter_opt_in": false}'),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a23', 'Robert', 'Johnson', 'robert.johnson@enterprise-sandbox.io', '+1-555-0103', '1978-02-09', 'ACTIVE', 0, '{"preferred_payment": "Bank Transfer", "newsletter_opt_in": false}');

INSERT INTO products (product_id, category_id, sku, name, description, base_price, tax_rate, stock_level, reorder_level) VALUES 
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 2, 'SKU-PHONE-XYZ-001', 'QuantumX Smartphone', 'High-end smartphone with NPU.', 899.99, 0.19, 150, 20),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 2, 'SKU-PHONE-XYZ-002', 'LiteX Smartphone', 'Affordable version of QuantumX.', 499.99, 0.19, 300, 50),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 3, 'SKU-LAP-ULTRA-001', 'Apex Ultrabook 14', 'Super thin 14-inch laptop.', 1499.50, 0.19, 75, 10),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', 3, 'SKU-LAP-GAME-002', 'Titanium Pro Gaming Laptop', 'Heavy duty gaming machine.', 2499.00, 0.19, 40, 5),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a15', 5, 'SKU-KIT-BREW-001', 'Espresso Automatica', 'Fully automated bean-to-cup machine.', 799.00, 0.19, 60, 15);

INSERT INTO orders (order_id, customer_id, order_number, status, shipping_cost, tax_cost, total_cost, currency, delivery_address_street, delivery_address_city, delivery_address_state, delivery_address_zip, delivery_address_country) VALUES 
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'ORD-2023-10001', 'COMPLETED', 15.00, 170.99, 1085.98, 'USD', '123 Tech Boulevard', 'San Jose', 'CA', '95112', 'USA'),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'ORD-2023-10002', 'PROCESSING', 0.00, 284.91, 1784.41, 'USD', '456 Willow Lane', 'Austin', 'TX', '78701', 'USA');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, tax_amount, discount_amount) VALUES 
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 1, 899.99, 170.99, 0.00),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 1, 1499.50, 284.91, 0.00);

INSERT INTO shipping_details (shipping_id, order_id, carrier_name, tracking_number, shipping_status, estimated_delivery, actual_delivery, shipping_notes) VALUES 
('00eebc99-9c0b-4ef8-bb6d-6bb9bd380a51', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'FedEx', '123456789012', 'DELIVERED', '2023-10-15 14:00:00', '2023-10-14 16:30:00', 'Left on front porch as requested.'),
('00eebc99-9c0b-4ef8-bb6d-6bb9bd380a52', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'UPS', '987654321098', 'IN_TRANSIT', '2023-10-20 12:00:00', NULL, 'Signature required on delivery.');

INSERT INTO payment_transactions (transaction_id, order_id, payment_gateway, gateway_reference, amount, status, error_message, processed_at) VALUES 
('10eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'STRIPE', 'ch_1N3kL82eZvKYlo2C88abcXYZ', 1085.98, 'SUCCESS', NULL, '2023-10-12 09:15:30'),
('10eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'PAYPAL', 'PAYID-MT3849582J839485', 1784.41, 'SUCCESS', NULL, '2023-10-13 11:22:15');

INSERT INTO inventory_logs (product_id, quantity_changed, reason, reference_order_id) VALUES 
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', -1, 'Order completed', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31'),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', -1, 'Order processing', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32');

INSERT INTO support_tickets (ticket_id, customer_id, subject, description, status, priority) VALUES 
('20eebc99-9c0b-4ef8-bb6d-6bb9bd380a71', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'Delivery damage inquiry', 'The outer box was slightly crushed but the product inside seems unharmed.', 'RESOLVED', 'LOW'),
('20eebc99-9c0b-4ef8-bb6d-6bb9bd380a72', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Order status update request', 'Can you confirm when my package will ship?', 'OPEN', 'MEDIUM');

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values, performed_by) VALUES 
('customers', 'INSERT', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', NULL, '{"first_name": "John", "last_name": "Doe", "email": "john.doe@enterprise-sandbox.io"}', 'migration_system'),
('customers', 'INSERT', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', NULL, '{"first_name": "Jane", "last_name": "Smith", "email": "jane.smith@enterprise-sandbox.io"}', 'migration_system');