DROP TABLE IF EXISTS order_coupons;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS coupons;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE addresses (
    address_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    address_type VARCHAR(20) NOT NULL,
    street_address TEXT NOT NULL,
    apartment_suite VARCHAR(50),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default_billing BOOLEAN DEFAULT FALSE NOT NULL,
    is_default_shipping BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY,
    parent_category_id UUID REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id UUID NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    low_stock_threshold INTEGER DEFAULT 10 NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE inventory_log (
    log_id UUID PRIMARY KEY,
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity_change INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    performed_by VARCHAR(100),
    notes TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE coupons (
    coupon_id UUID PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    discount_type VARCHAR(20) NOT NULL,
    discount_value NUMERIC(12, 2) NOT NULL,
    min_spend NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    max_discount NUMERIC(12, 2),
    starts_at TIMESTAMP WITH TIME ZONE,
    expires_at TIMESTAMP WITH TIME ZONE,
    usage_limit INTEGER,
    usage_count INTEGER DEFAULT 0 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    shipping_address_id UUID NOT NULL REFERENCES addresses(address_id),
    billing_address_id UUID NOT NULL REFERENCES addresses(address_id),
    order_status VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    payment_method VARCHAR(50),
    subtotal_price NUMERIC(12, 2) NOT NULL,
    shipping_price NUMERIC(12, 2) NOT NULL,
    tax_price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    tracking_number VARCHAR(100),
    carrier VARCHAR(100),
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_coupons (
    order_id UUID NOT NULL REFERENCES orders(order_id),
    coupon_id UUID NOT NULL REFERENCES coupons(coupon_id),
    applied_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY (order_id, coupon_id)
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_active ON customers(is_active);
CREATE INDEX idx_addresses_customer ON addresses(customer_id);
CREATE INDEX idx_categories_slug ON categories(slug);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_slug ON products(slug);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_inventory_log_product ON inventory_log(product_id);
CREATE INDEX idx_coupons_code ON coupons(code);
CREATE INDEX idx_coupons_active ON coupons(is_active);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_orders_placed_at ON orders(placed_at);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, date_of_birth, is_active, loyalty_points, notes) VALUES
('c0000000-0000-0000-0000-000000000001', 'John', 'Doe', 'john.doe@example.com', '+15551234567', '1985-05-15', true, 120, 'Vip customer'),
('c0000000-0000-0000-0000-000000000002', 'Jane', 'Smith', 'jane.smith@example.com', '+15557654321', '1990-09-20', true, 50, 'Prefers email communication'),
('c0000000-0000-0000-0000-000000000003', 'Bob', 'Johnson', 'bob.johnson@example.com', NULL, NULL, false, 0, 'Account suspended due to inactivity');

INSERT INTO addresses (address_id, customer_id, address_type, street_address, apartment_suite, city, state_province, postal_code, country, is_default_billing, is_default_shipping) VALUES
('a0000000-0000-0000-0000-000000000001', 'c0000000-0000-0000-0000-000000000001', 'shipping', '123 Main St', 'Apt 4B', 'New York', 'NY', '10001', 'USA', true, true),
('a0000000-0000-0000-0000-000000000002', 'c0000000-0000-0000-0000-000000000002', 'shipping', '456 Oak Rd', NULL, 'San Francisco', 'CA', '94102', 'USA', true, true),
('a0000000-0000-0000-0000-000000000003', 'c0000000-0000-0000-0000-000000000001', 'billing', '789 Pine Ave', NULL, 'New York', 'NY', '10002', 'USA', false, false);

INSERT INTO categories (category_id, parent_category_id, category_name, slug, description, is_active, display_order) VALUES
('ca000000-0000-0000-0000-000000000001', NULL, 'Electronics', 'electronics', 'Electronic devices and gadgets', true, 1),
('ca000000-0000-0000-0000-000000000002', 'ca000000-0000-0000-0000-000000000001', 'Smartphones', 'smartphones', 'Mobile phones and handheld devices', true, 1),
('ca000000-0000-0000-0000-000000000003', NULL, 'Accessories', 'accessories', 'General purpose accessories', true, 2);

INSERT INTO products (product_id, category_id, sku, product_name, slug, description, price, compare_at_price, cost_price, quantity_in_stock, low_stock_threshold, weight_kg, is_published) VALUES
('b0000000-0000-0000-0000-000000000001', 'ca000000-0000-0000-0000-000000000002', 'PHN-X12-BLK', 'Phone X12 Black', 'phone-x12-black', 'High-end smartphone with advanced features', 999.99, 1099.99, 600.00, 50, 5, 0.220, true),
('b0000000-0000-0000-0000-000000000002', 'ca000000-0000-0000-0000-000000000002', 'PHN-Y5-WHT', 'Phone Y5 White', 'phone-y5-white', 'Budget friendly smartphone', 499.99, NULL, 300.00, 150, 20, 0.180, true),
('b0000000-0000-0000-0000-000000000003', 'ca000000-0000-0000-0000-000000000003', 'ACC-USB-C2M', 'USB-C Cable 2m', 'usb-c-cable-2m', 'High-speed charging braided cable', 19.99, 24.99, 5.00, 500, 50, 0.050, true);

INSERT INTO inventory_log (log_id, product_id, quantity_change, reason, performed_by, notes) VALUES
('d0000000-0000-0000-0000-000000000001', 'b0000000-0000-0000-0000-000000000001', 50, 'Initial Stock', 'admin', 'First batch received from supplier'),
('d0000000-0000-0000-0000-000000000002', 'b0000000-0000-0000-0000-000000000002', 150, 'Initial Stock', 'admin', 'First batch received from supplier'),
('d0000000-0000-0000-0000-000000000003', 'b0000000-0000-0000-0000-000000000003', 500, 'Initial Stock', 'admin', 'Bulk purchase');

INSERT INTO coupons (coupon_id, code, discount_type, discount_value, min_spend, max_discount, starts_at, expires_at, usage_limit, usage_count, is_active) VALUES
('de000000-0000-0000-0000-000000000001', 'SAVE10', 'percentage', 10.00, 50.00, 100.00, '2023-01-01 00:00:00+00', '2026-12-31 23:59:59+00', 1000, 1, true),
('de000000-0000-0000-0000-000000000002', 'FREESHIP', 'fixed_amount', 15.00, 100.00, 15.00, '2023-01-01 00:00:00+00', '2026-12-31 23:59:59+00', 500, 1, true);

INSERT INTO orders (order_id, customer_id, shipping_address_id, billing_address_id, order_status, payment_status, payment_method, subtotal_price, shipping_price, tax_price, discount_price, total_price, tracking_number, carrier, notes, placed_at) VALUES
('e0000000-0000-0000-0000-000000000001', 'c0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000001', 'completed', 'paid', 'credit_card', 1019.98, 15.00, 80.00, 102.00, 1012.98, 'TRK123456789', 'FedEx', 'Leave on front porch', '2023-11-15 14:30:00+00'),
('e0000000-0000-0000-0000-000000000002', 'c0000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000002', 'shipped', 'paid', 'paypal', 499.99, 0.00, 40.00, 15.00, 524.99, 'TRK987654321', 'UPS', NULL, '2023-11-16 10:15:00+00');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, total_price, discount_applied) VALUES
('f0000000-0000-0000-0000-000000000001', 'e0000000-0000-0000-0000-000000000001', 'b0000000-0000-0000-0000-000000000001', 1, 999.99, 999.99, 100.00),
('f0000000-0000-0000-0000-000000000002', 'e0000000-0000-0000-0000-000000000001', 'b0000000-0000-0000-0000-000000000003', 1, 19.99, 19.99, 2.00),
('f0000000-0000-0000-0000-000000000003', 'e0000000-0000-0000-0000-000000000002', 'b0000000-0000-0000-0000-000000000002', 1, 499.99, 499.99, 0.00);

INSERT INTO order_coupons (order_id, coupon_id) VALUES
('e0000000-0000-0000-0000-000000000001', 'de000000-0000-0000-0000-000000000001'),
('e0000000-0000-0000-0000-000000000002', 'de000000-0000-0000-0000-000000000002');

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_log TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON coupons TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_coupons TO app_developer;

GRANT SELECT ON customers TO app_reporter;
GRANT SELECT ON addresses TO app_reporter;
GRANT SELECT ON categories TO app_reporter;
GRANT SELECT ON products TO app_reporter;
GRANT SELECT ON inventory_log TO app_reporter;
GRANT SELECT ON coupons TO app_reporter;
GRANT SELECT ON orders TO app_reporter;
GRANT SELECT ON order_items TO app_reporter;
GRANT SELECT ON order_coupons TO app_reporter;