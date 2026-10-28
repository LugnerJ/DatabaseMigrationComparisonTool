DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_readonly_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(150) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%' AND length(email) >= 5),
    CONSTRAINT chk_username_length CHECK (length(username) >= 3)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_slug_format CHECK (slug ~ '^[a-z0-9-]+$')
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_prices CHECK (price > 0.00 AND (discount_price IS NULL OR (discount_price > 0.00 AND discount_price <= price))),
    CONSTRAINT chk_stock_non_negative CHECK (quantity_in_stock >= 0)
);

CREATE TABLE customer_profiles (
    profile_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES app_users(user_id) UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES app_users(user_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_order_amounts CHECK (total_amount >= 0.00 AND tax_amount >= 0.00 AND shipping_amount >= 0.00),
    CONSTRAINT chk_order_status CHECK (order_status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled'))
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id),
    product_id UUID REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_item_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_quantity_positive CHECK (quantity > 0),
    CONSTRAINT chk_unit_price_positive CHECK (unit_price >= 0.00),
    CONSTRAINT chk_total_item_price CHECK (total_item_price = (quantity * unit_price))
);

CREATE TABLE shipping_details (
    shipping_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id) UNIQUE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(255),
    shipping_address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    CONSTRAINT chk_postal_code_not_empty CHECK (length(postal_code) > 0)
);

CREATE TABLE payments (
    payment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id),
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) NOT NULL DEFAULT 'pending',
    transaction_id VARCHAR(255) UNIQUE,
    amount_paid NUMERIC(12, 2) NOT NULL,
    payment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_amount_paid_positive CHECK (amount_paid > 0.00),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded'))
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id UUID REFERENCES products(product_id),
    change_amount INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_change_amount_nonzero CHECK (change_amount <> 0)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(150),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_categories_parent_id ON categories(parent_category_id);
CREATE INDEX idx_payments_order_id ON payments(order_id);
CREATE INDEX idx_shipping_details_order_id ON shipping_details(order_id);

GRANT USAGE ON SCHEMA public TO migration_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

INSERT INTO categories (name, description, slug, metadata)
VALUES 
('Electronics', 'Electronic gadgets and devices', 'electronics', CAST('{"department": "tech", "tax_category": "standard"}' AS JSONB)),
('Laptops', 'Portable computers and workstations', 'laptops', CAST('{"department": "tech", "sub_category": "computers"}' AS JSONB)),
('Smartphones', 'Mobile telecommunication and smart devices', 'smartphones', CAST('{"department": "tech", "sub_category": "mobile"}' AS JSONB)),
('Home Appliances', 'Domestic utilities and appliances', 'home-appliances', CAST('{"department": "home", "tax_category": "reduced"}' AS JSONB));

UPDATE categories SET parent_category_id = (SELECT category_id FROM categories WHERE slug = 'electronics') 
WHERE slug IN ('laptops', 'smartphones');

INSERT INTO app_users (username, email, password_hash, is_active)
SELECT 
    'user_' || i AS username,
    'user_' || i || '@testmigrationdb.internal' AS email,
    'pbkdf2_sha256$260000$' || md5(random()::text) AS password_hash,
    CASE WHEN i % 10 = 0 THEN FALSE ELSE TRUE END AS is_active
FROM generate_series(1, 25) s(i);

INSERT INTO products (sku, name, description, price, discount_price, quantity_in_stock, is_published, category_id)
SELECT 
    'PROD-SKU-' || lpad(i::text, 5, '0') AS sku,
    'Product Variant ' || i AS name,
    'Detailed documentation and specifications for Product Variant ' || i || ' developed as a standard dataset item.',
    CAST(50.00 + (i * 12.50) AS NUMERIC(12, 2)) AS price,
    CAST((50.00 + (i * 12.50)) * 0.90 AS NUMERIC(12, 2)) AS discount_price,
    CAST(10 + (i * 3) AS INTEGER) AS quantity_in_stock,
    TRUE AS is_published,
    CASE 
        WHEN i % 3 = 0 THEN (SELECT category_id FROM categories WHERE slug = 'laptops')
        WHEN i % 3 = 1 THEN (SELECT category_id FROM categories WHERE slug = 'smartphones')
        ELSE (SELECT category_id FROM categories WHERE slug = 'home-appliances')
    END AS category_id
FROM generate_series(1, 30) s(i);

INSERT INTO customer_profiles (user_id, first_name, last_name, phone_number, date_of_birth, loyalty_points)
SELECT 
    user_id,
    'FirstName' || row_number() OVER (ORDER BY user_id) AS first_name,
    'LastName' || row_number() OVER (ORDER BY user_id) AS last_name,
    '+1555010' || lpad(row_number() OVER (ORDER BY user_id)::text, 4, '0') AS phone_number,
    CAST('1980-01-01'::date + (random() * 12000)::integer * INTERVAL '1 day' AS DATE) AS date_of_birth,
    CAST(floor(random() * 500) AS INTEGER) AS loyalty_points
FROM app_users;

INSERT INTO orders (user_id, order_status, total_amount, tax_amount, shipping_amount)
SELECT 
    user_id,
    'processing' AS order_status,
    CAST(150.00 + (random() * 300.00) AS NUMERIC(12,2)) AS total_amount,
    CAST(15.00 + (random() * 30.00) AS NUMERIC(12,2)) AS tax_amount,
    CAST(9.99 AS NUMERIC(12,2)) AS shipping_amount
FROM app_users
LIMIT 15;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_item_price)
SELECT 
    o.order_id,
    p.product_id,
    2 AS quantity,
    p.price AS unit_price,
    CAST(2 * p.price AS NUMERIC(12,2)) AS total_item_price
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price FROM products ORDER BY random() LIMIT 1
) p;

INSERT INTO shipping_details (order_id, carrier, tracking_number, shipping_address, city, state, postal_code, country)
SELECT 
    order_id,
    'Global物流Express' AS carrier,
    'TRK-' || upper(substring(md5(random()::text) from 1 for 12)) AS tracking_number,
    '1000 System Admin Parkway Suite ' || row_number() OVER () AS shipping_address,
    'Enterprise City' AS city,
    'Database Province' AS state,
    '999-0123' AS postal_code,
    'SQL Land' AS country
FROM orders;

INSERT INTO payments (order_id, payment_method, payment_status, transaction_id, amount_paid)
SELECT 
    order_id,
    'Credit Card' AS payment_method,
    'captured' AS payment_status,
    'TXN-' || upper(substring(md5(random()::text) from 1 for 16)) AS transaction_id,
    total_amount AS amount_paid
FROM orders;

INSERT INTO inventory_logs (product_id, change_amount, reason)
SELECT 
    product_id,
    -2 AS change_amount,
    'Order fulfillment for order item association' AS reason
FROM order_items;

INSERT INTO audit_logs (table_name, action, old_values, new_values, performed_by)
SELECT 
    'products' AS table_name,
    'INSERT' AS action,
    NULL AS old_values,
    CAST('{"sku": "' || sku || '", "price": ' || price || '}' AS JSONB) AS new_values,
    'migration_worker' AS performed_by
FROM products;