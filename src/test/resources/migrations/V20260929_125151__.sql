DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_app_user;
DROP USER IF EXISTS erp_read_only;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_code VARCHAR(50) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    company_name VARCHAR(150),
    billing_street VARCHAR(255) NOT NULL,
    billing_city VARCHAR(100) NOT NULL,
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20) NOT NULL,
    billing_country VARCHAR(100) NOT NULL,
    shipping_street VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    custom_metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    compare_at_price NUMERIC(10, 2),
    cost_price NUMERIC(10, 2) NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    weight_kg NUMERIC(8, 2),
    is_taxable BOOLEAN DEFAULT TRUE NOT NULL,
    product_status VARCHAR(50) DEFAULT 'draft' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_status VARCHAR(50) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    promo_code VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    net_amount NUMERIC(10, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_changed INTEGER NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    reference_document VARCHAR(100),
    remarks TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    transaction_reference VARCHAR(100) UNIQUE,
    amount NUMERIC(12, 2) NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    gateway_response JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    shipping_carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) NOT NULL,
    shipping_label_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

INSERT INTO customers (customer_code, first_name, last_name, email, phone_number, company_name, billing_street, billing_city, billing_state, billing_postal_code, billing_country, is_active, credit_limit, custom_metadata)
VALUES 
('CUST-001', 'John', 'Doe', 'john.doe@example.com', '123-456-7890', 'Acme Corp', '123 Main St', 'Metropolis', 'NY', '10001', 'USA', TRUE, 5000.00, '{"segment": "enterprise", "referred_by": "marketing"}'),
('CUST-002', 'Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', 'Global Industries', '456 Broad Ave', 'Gotham', 'NJ', '07001', 'USA', TRUE, 10000.00, '{"segment": "enterprise", "referred_by": "direct"}'),
('CUST-003', 'Bob', 'Johnson', 'bob.johnson@example.com', '555-123-4567', NULL, '789 Pine Rd', 'Smalville', 'KS', '66002', 'USA', TRUE, 1500.00, '{"segment": "retail"}');

INSERT INTO products (sku, product_name, product_description, category, unit_price, compare_at_price, cost_price, quantity_on_hand, reorder_level, weight_kg, is_taxable, product_status)
VALUES 
('PROD-LAP-01', 'Enterprise Laptop 15"', 'High performance developer laptop with 32GB RAM and 1TB SSD', 'Electronics', 1499.99, 1699.99, 900.00, 50, 5, 2.10, TRUE, 'published'),
('PROD-MOU-02', 'Wireless Ergonomic Mouse', 'Ergonomic silent optical wireless mouse', 'Accessories', 49.99, 59.99, 15.00, 200, 20, 0.15, TRUE, 'published'),
('PROD-MON-03', 'UltraWide 34" Monitor', 'Curved IPS ultrawide monitor for productivity', 'Electronics', 599.99, NULL, 350.00, 15, 2, 8.50, TRUE, 'published');

INSERT INTO orders (order_number, customer_id, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, promo_code, notes)
VALUES 
('ORD-2023-001', 1, 'Completed', 1549.98, 124.00, 15.00, 1688.98, NULL, 'Deliver before 5 PM'),
('ORD-2023-002', 2, 'Processing', 599.99, 48.00, 0.00, 647.99, 'FREESHIP', 'Leave at front desk');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, net_amount)
VALUES 
(1, 1, 1, 1499.99, 0.00, 1499.99),
(1, 2, 1, 49.99, 0.00, 49.99),
(2, 3, 1, 599.99, 0.00, 599.99);

INSERT INTO inventory_logs (product_id, quantity_changed, transaction_type, reference_document, remarks)
VALUES 
(1, 50, 'Initial Stock', 'PO-1001', 'Initial bulk purchase ingestion'),
(2, 200, 'Initial Stock', 'PO-1002', 'Initial bulk purchase ingestion'),
(3, 15, 'Initial Stock', 'PO-1003', 'Initial bulk purchase ingestion'),
(1, -1, 'Order Allocation', 'ORD-2023-001', 'Stock reserved for order ORD-2023-001'),
(2, -1, 'Order Allocation', 'ORD-2023-001', 'Stock reserved for order ORD-2023-001'),
(3, -1, 'Order Allocation', 'ORD-2023-002', 'Stock reserved for order ORD-2023-002');

INSERT INTO payments (order_id, payment_method, transaction_reference, amount, payment_status, gateway_response)
VALUES 
(1, 'Credit Card', 'TXN-7788992211', 1688.98, 'Captured', '{"gateway": "Stripe", "status": "success", "charge_id": "ch_3Mv1"}'),
(2, 'Bank Transfer', 'TXN-1122334455', 647.99, 'Pending', '{"gateway": "ACH Direct", "status": "initiated"}');

INSERT INTO shipments (order_id, shipping_carrier, tracking_number, estimated_delivery, shipment_status)
VALUES 
(1, 'FedEx', 'TRACK-FDX-998811', CURRENT_TIMESTAMP + INTERVAL '3 days', 'Shipped'),
(2, 'UPS', NULL, CURRENT_TIMESTAMP + INTERVAL '5 days', 'Pending');

GRANT USAGE ON SCHEMA public TO erp_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT USAGE ON SCHEMA public TO erp_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_app_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_app_user;

GRANT USAGE ON SCHEMA public TO erp_read_only;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_read_only;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_read_only;

CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_logs_product_id ON inventory_logs(product_id);
CREATE INDEX idx_payments_order_id ON payments(order_id);
CREATE INDEX idx_shipments_order_id ON shipments(order_id);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;