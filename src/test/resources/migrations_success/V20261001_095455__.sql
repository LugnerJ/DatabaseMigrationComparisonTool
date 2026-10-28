DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE audit_logs (
    audit_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id VARCHAR(100),
    old_state JSONB,
    new_state JSONB,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    status VARCHAR(20) DEFAULT 'active' NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    parent_id UUID REFERENCES categories(category_id),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2),
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    category_id UUID REFERENCES categories(category_id),
    is_available BOOLEAN DEFAULT TRUE NOT NULL,
    weight_kg NUMERIC(6, 2),
    dimensions_cm VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(30) DEFAULT 'pending' NOT NULL,
    total_items_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_fee NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_order_amount NUMERIC(12, 2) NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    billing_address_street VARCHAR(255),
    billing_address_city VARCHAR(100),
    billing_address_state VARCHAR(100),
    billing_address_zip VARCHAR(20),
    billing_address_country VARCHAR(100),
    promo_code VARCHAR(50),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_line_amount NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipment_status VARCHAR(50) DEFAULT 'label_created' NOT NULL,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    shipping_label_url VARCHAR(512)
);

CREATE TABLE payments (
    payment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    payment_method VARCHAR(50) NOT NULL,
    payment_gateway VARCHAR(50) NOT NULL,
    transaction_reference VARCHAR(150) UNIQUE,
    amount_paid NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(10) DEFAULT 'USD' NOT NULL,
    payment_status VARCHAR(30) DEFAULT 'initiated' NOT NULL,
    gateway_response JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    completed_at TIMESTAMP WITH TIME ZONE
);

INSERT INTO categories (category_id, name, description, parent_id, is_active)
VALUES 
('e4e4e4e4-e4e4-e4e4-e4e4-e4e4e4e4e4e4', 'Electronics', 'Devices, gadgets, and general electronic hardware', NULL, TRUE),
('55555555-5555-5555-5555-555555555555', 'Smartphones', 'Mobile smart devices and cellular phones', 'e4e4e4e4-e4e4-e4e4-e4e4-e4e4e4e4e4e4', TRUE),
('66666666-6666-6666-6666-666666666666', 'Laptops', 'Portable personal computers and notebooks', 'e4e4e4e4-e4e4-e4e4-e4e4-e4e4e4e4e4e4', TRUE);

INSERT INTO customers (customer_id, email, first_name, last_name, phone_number, date_of_birth, status)
VALUES 
('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'john.doe@example.com', 'John', 'Doe', '+15550199', '1985-05-15', 'active'),
('f1e2d3c4-b5a6-9f8e-7d6c-5b4a3f2e1d0c', 'jane.smith@example.com', 'Jane', 'Smith', '+15550188', '1990-09-20', 'active');

INSERT INTO products (product_id, sku, name, description, price, discount_price, stock_quantity, category_id, is_available, weight_kg, dimensions_cm)
VALUES 
('11111111-2222-3333-4444-555555555555', 'ELEC-SMP-001', 'QuantumPhone X1', 'Flagship smartphone with high-end capabilities', 999.99, 899.99, 150, '55555555-5555-5555-5555-555555555555', TRUE, 0.22, '15.8x7.3x0.8'),
('77777777-7777-7777-7777-777777777777', 'ELEC-LAP-002', 'TitanBook Pro 15', 'High performance developer workstation laptop', 1899.50, NULL, 45, '66666666-6666-6666-6666-666666666666', TRUE, 1.85, '35.2x24.0x1.7');

INSERT INTO orders (order_id, customer_id, order_date, status, total_items_amount, tax_amount, shipping_fee, total_order_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country)
VALUES 
('99999999-8888-7777-6666-555555555555', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', CURRENT_TIMESTAMP, 'processed', 2799.49, 223.96, 15.00, 3038.45, '123 Main Street', 'Metropolis', 'NY', '10001', 'United States');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_applied, total_line_amount)
VALUES 
(gen_random_uuid(), '99999999-8888-7777-6666-555555555555', '11111111-2222-3333-4444-555555555555', 1, 899.99, 100.00, 899.99),
(gen_random_uuid(), '99999999-8888-7777-6666-555555555555', '77777777-7777-7777-7777-777777777777', 1, 1899.50, 0.00, 1899.50);

INSERT INTO shipments (shipment_id, order_id, carrier, tracking_number, shipment_status, estimated_delivery)
VALUES 
(gen_random_uuid(), '99999999-8888-7777-6666-555555555555', 'FedEx', '123456789012', 'shipped', CURRENT_TIMESTAMP + INTERVAL '3 days');

INSERT INTO payments (payment_id, order_id, payment_method, payment_gateway, transaction_reference, amount_paid, payment_status)
VALUES 
(gen_random_uuid(), '99999999-8888-7777-6666-555555555555', 'Credit Card', 'Stripe', 'ch_1N3x8a9Y8z0q', 3038.45, 'completed');

ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;