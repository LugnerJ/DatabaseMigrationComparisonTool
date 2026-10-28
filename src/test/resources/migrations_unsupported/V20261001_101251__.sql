DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS coupons;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT
);

CREATE TABLE coupons (
    coupon_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_percent NUMERIC(5, 2) NOT NULL,
    max_discount_amount NUMERIC(12, 2),
    valid_from TIMESTAMP WITH TIME ZONE NOT NULL,
    valid_to TIMESTAMP WITH TIME ZONE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_category_id UUID REFERENCES categories(category_id),
    name VARCHAR(150) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id UUID REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_published BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID REFERENCES customers(customer_id),
    coupon_id UUID REFERENCES coupons(coupon_id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(50) NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_fee NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_log (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_change INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    reference_order_id UUID REFERENCES orders(order_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_reviews (
    review_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id UUID REFERENCES customers(customer_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    title VARCHAR(255),
    comment TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_status VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payments (
    payment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(100) NOT NULL,
    transaction_id VARCHAR(255) UNIQUE NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    payment_status VARCHAR(100) NOT NULL,
    gateway_response TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_order_number ON orders(order_number);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_log_product_id ON inventory_log(product_id);
CREATE INDEX idx_customer_reviews_product_id ON customer_reviews(product_id);
CREATE INDEX idx_customer_reviews_customer_id ON customer_reviews(customer_id);
CREATE INDEX idx_shipping_details_order_id ON shipping_details(order_id);
CREATE INDEX idx_payments_order_id ON payments(order_id);

GRANT SELECT ON customers TO migration_readonly_user;
GRANT SELECT ON coupons TO migration_readonly_user;
GRANT SELECT ON categories TO migration_readonly_user;
GRANT SELECT ON products TO migration_readonly_user;
GRANT SELECT ON orders TO migration_readonly_user;
GRANT SELECT ON order_items TO migration_readonly_user;
GRANT SELECT ON inventory_log TO migration_readonly_user;
GRANT SELECT ON customer_reviews TO migration_readonly_user;
GRANT SELECT ON shipping_details TO migration_readonly_user;
GRANT SELECT ON payments TO migration_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON coupons TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_log TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_reviews TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipping_details TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO migration_readwrite_user;

GRANT ALL PRIVILEGES ON customers TO migration_admin_user;
GRANT ALL PRIVILEGES ON coupons TO migration_admin_user;
GRANT ALL PRIVILEGES ON categories TO migration_admin_user;
GRANT ALL PRIVILEGES ON products TO migration_admin_user;
GRANT ALL PRIVILEGES ON orders TO migration_admin_user;
GRANT ALL PRIVILEGES ON order_items TO migration_admin_user;
GRANT ALL PRIVILEGES ON inventory_log TO migration_admin_user;
GRANT ALL PRIVILEGES ON customer_reviews TO migration_admin_user;
GRANT ALL PRIVILEGES ON shipping_details TO migration_admin_user;
GRANT ALL PRIVILEGES ON payments TO migration_admin_user;

WITH parent_cats AS (
    INSERT INTO categories (category_id, name, description, slug)
    VALUES 
    ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Electronics', 'Electronic devices and gadgets', 'electronics'),
    ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Apparel', 'Clothing and fashion accessories', 'apparel'),
    ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'Home & Kitchen', 'Home furniture and kitchen appliances', 'home-kitchen')
    RETURNING category_id, slug
)
INSERT INTO categories (parent_category_id, name, description, slug)
SELECT 
    category_id,
    CASE 
        WHEN slug = 'electronics' THEN 'Smartphones'
        WHEN slug = 'apparel' THEN 'Menswear'
        WHEN slug = 'home-kitchen' THEN 'Cookware'
    END,
    CASE 
        WHEN slug = 'electronics' THEN 'Mobile phones and accessories'
        WHEN slug = 'apparel' THEN 'Clothing designed for men'
        WHEN slug = 'home-kitchen' THEN 'Pots, pans, and baking essential tools'
    END,
    CASE 
        WHEN slug = 'electronics' THEN 'smartphones'
        WHEN slug = 'apparel' THEN 'menswear'
        WHEN slug = 'home-kitchen' THEN 'cookware'
    END
FROM parent_cats;

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, date_of_birth, metadata)
VALUES 
('b11ebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'John', 'Doe', 'john.doe@example.com', '+15550101', '1985-05-12', 'Active loyal customer'),
('b11ebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 'Jane', 'Smith', 'jane.smith@example.com', '+15550102', '1990-11-23', 'Subscribed to newsletter'),
('b11ebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 'Alice', 'Johnson', 'alice.j@example.com', '+15550103', '1978-02-15', 'VIP client');

INSERT INTO coupons (coupon_id, code, discount_percent, max_discount_amount, valid_from, valid_to)
VALUES 
('c22ebc99-9c0b-4ef8-bb6d-6bb9bd380b01', 'WELCOME10', 10.00, 50.00, NOW() - INTERVAL '10 days', NOW() + INTERVAL '30 days'),
('c22ebc99-9c0b-4ef8-bb6d-6bb9bd380b02', 'SUPERDEAL', 25.00, 200.00, NOW() - INTERVAL '1 day', NOW() + INTERVAL '5 days');

INSERT INTO products (product_id, category_id, name, sku, description, price, compare_at_price, stock_quantity, is_published, weight_kg)
SELECT 
    'd33ebc99-9c0b-4ef8-bb6d-6bb9bd380c01'::UUID,
    category_id,
    'Flagship Smartphone 128GB',
    'SKU-PHONE-128',
    'Latest generation flagship smartphone with high-end camera system',
    999.99,
    1099.99,
    150,
    TRUE,
    0.189
FROM categories WHERE slug = 'smartphones'
UNION ALL
SELECT 
    'd33ebc99-9c0b-4ef8-bb6d-6bb9bd380c02'::UUID,
    category_id,
    'Classic Leather Jacket',
    'SKU-JACK-LEATH-M',
    'Premium quality genuine leather jacket for men',
    249.50,
    299.00,
    45,
    TRUE,
    1.450
FROM categories WHERE slug = 'menswear'
UNION ALL
SELECT 
    'd33ebc99-9c0b-4ef8-bb6d-6bb9bd380c03'::UUID,
    category_id,
    'Non-Stick Frying Pan 12-Inch',
    'SKU-PAN-12NS',
    'Heavy-duty aluminum frying pan with ultra-durable coating',
    49.99,
    59.99,
    300,
    TRUE,
    1.100
FROM categories WHERE slug = 'cookware';

INSERT INTO orders (order_id, customer_id, coupon_id, order_number, status, subtotal_amount, discount_amount, tax_amount, shipping_fee, total_amount, shipping_address, billing_address)
VALUES 
(
    'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d01',
    'b11ebc99-9c0b-4ef8-bb6d-6bb9bd380a01',
    'c22ebc99-9c0b-4ef8-bb6d-6bb9bd380b01',
    'ORD-2023-0001',
    'Completed',
    999.99,
    50.00,
    76.00,
    0.00,
    1025.99,
    '123 Tech Lane, Silicon Valley, CA 94025',
    '123 Tech Lane, Silicon Valley, CA 94025'
),
(
    'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d02',
    'b11ebc99-9c0b-4ef8-bb6d-6bb9bd380a02',
    NULL,
    'ORD-2023-0002',
    'Processing',
    299.49,
    0.00,
    23.96,
    15.00,
    338.45,
    '456 Fashion Ave, New York, NY 10018',
    '456 Fashion Ave, New York, NY 10018'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
VALUES 
(
    'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d01',
    'd33ebc99-9c0b-4ef8-bb6d-6bb9bd380c01',
    1,
    999.99,
    50.00,
    949.99
),
(
    'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d02',
    'd33ebc99-9c0b-4ef8-bb6d-6bb9bd380c02',
    1,
    249.50,
    0.00,
    249.50
),
(
    'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d02',
    'd33ebc99-9c0b-4ef8-bb6d-6bb9bd380c03',
    1,
    49.99,
    0.00,
    49.99
);

INSERT INTO inventory_log (product_id, quantity_change, reason, reference_order_id)
VALUES 
('d33ebc99-9c0b-4ef8-bb6d-6bb9bd380c01', -1, 'Order fulfillment', 'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d01'),
('d33ebc99-9c0b-4ef8-bb6d-6bb9bd380c02', -1, 'Order fulfillment', 'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d02'),
('d33ebc99-9c0b-4ef8-bb6d-6bb9bd380c03', -1, 'Order fulfillment', 'e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d02'),
('d33ebc99-9c0b-4ef8-bb6d-6bb9bd380c01', 50, 'Restock from supplier', NULL);

INSERT INTO customer_reviews (product_id, customer_id, rating, title, comment, is_verified_purchase)
VALUES 
('d33ebc99-9c0b-4ef8-bb6d-6bb9bd380c01', 'b11ebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 5, 'Amazing Device', 'Fast processing and gorgeous screen. Absolutely love it.', TRUE),
('d33ebc99-9c0b-4ef8-bb6d-6bb9bd380c02', 'b11ebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 4, 'Great Fit', 'The leather is premium. Fits perfectly but took a few days to break in.', FALSE);

INSERT INTO shipping_details (order_id, carrier, tracking_number, estimated_delivery, actual_delivery, shipping_status)
VALUES 
('e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d01', 'FedEx', '123456789012', NOW() + INTERVAL '2 days', NOW() + INTERVAL '1 day', 'Delivered'),
('e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d02', 'DHL', '987654321098', NOW() + INTERVAL '4 days', NULL, 'In Transit');

INSERT INTO payments (order_id, payment_method, transaction_id, amount, payment_status, gateway_response)
VALUES 
('e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d01', 'Credit Card', 'TXN-9988776655', 1025.99, 'Captured', 'Success: Authorization code 482910'),
('e44ebc99-9c0b-4ef8-bb6d-6bb9bd380d02', 'PayPal', 'TXN-1122334455', 338.45, 'Pending', 'Success: Transaction initialized');