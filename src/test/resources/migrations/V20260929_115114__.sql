DROP TABLE IF EXISTS payment_details;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS tenants;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_read_only;

CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_uuid UUID NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_name VARCHAR(50) DEFAULT 'customer' NOT NULL,
    preferences JSONB DEFAULT '{}'::jsonb NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_users_tenant FOREIGN KEY (tenant_id) REFERENCES tenants (tenant_id),
    CONSTRAINT uq_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE user_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    session_token VARCHAR(255) NOT NULL UNIQUE,
    ip_address VARCHAR(45),
    user_agent TEXT,
    expires_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_user_sessions_user FOREIGN KEY (user_id) REFERENCES users (user_id)
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    parent_category_id BIGINT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_categories_tenant FOREIGN KEY (tenant_id) REFERENCES tenants (tenant_id),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id),
    CONSTRAINT uq_tenant_category_slug UNIQUE (tenant_id, slug)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    attributes JSONB DEFAULT '{}'::jsonb NOT NULL,
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_products_tenant FOREIGN KEY (tenant_id) REFERENCES tenants (tenant_id),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT uq_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    order_number VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100) NOT NULL,
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_orders_tenant FOREIGN KEY (tenant_id) REFERENCES tenants (tenant_id),
    CONSTRAINT fk_orders_user FOREIGN KEY (user_id) REFERENCES users (user_id),
    CONSTRAINT uq_tenant_order_number UNIQUE (tenant_id, order_number)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE inventory_log (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    quantity_change INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_inventory_log_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE payment_details (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    payment_gateway VARCHAR(100) NOT NULL,
    transaction_id VARCHAR(255) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    status VARCHAR(50) NOT NULL,
    raw_response JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_payment_details_order FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

ALTER TABLE tenants ADD COLUMN description TEXT;
ALTER TABLE tenants ADD COLUMN logo_url VARCHAR(512);
ALTER TABLE users ADD COLUMN last_login_at TIMESTAMP WITHOUT TIME ZONE;

INSERT INTO tenants (tenant_uuid, name, subdomain, description, logo_url) VALUES 
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Default Enterprise', 'default', 'Primary commercial operational entity', 'https://cdn.default.com/logo.png'),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Secondary Organization', 'secondary', 'Strategic subsidiary unit', 'https://cdn.secondary.com/logo.png');

INSERT INTO users (tenant_id, email, password_hash, first_name, last_name, role_name, preferences, is_verified) VALUES
(1, 'admin@default.com', '$2b$12$V.K3BqJ/bLg4M5v/8L7Ere9UvLpC8hRkXp6b5S0I7zP7L9qZ1Y0Wy', 'Admin', 'User', 'administrator', '{"theme": "dark", "notifications": {"email": true, "push": false}}'::jsonb, true),
(1, 'customer1@default.com', '$2b$12$V.K3BqJ/bLg4M5v/8L7Ere9UvLpC8hRkXp6b5S0I7zP7L9qZ1Y0Wy', 'John', 'Doe', 'customer', '{"theme": "light", "notifications": {"email": true, "push": true}}'::jsonb, true),
(2, 'manager@secondary.com', '$2b$12$V.K3BqJ/bLg4M5v/8L7Ere9UvLpC8hRkXp6b5S0I7zP7L9qZ1Y0Wy', 'Jane', 'Smith', 'manager', '{"theme": "dark", "notifications": {"email": false, "push": false}}'::jsonb, true);

INSERT INTO categories (tenant_id, parent_category_id, name, description, slug) VALUES 
(1, NULL, 'Electronics', 'Electronic devices and accessories', 'electronics'),
(1, 1, 'Smartphones', 'Mobile telecommunication devices', 'smartphones'),
(2, NULL, 'Apparel', 'Clothing and garments', 'apparel');

INSERT INTO products (tenant_id, category_id, sku, name, description, price, compare_at_price, stock_quantity, attributes, is_published) VALUES
(1, 2, 'SM-G998B', 'Galaxy S21 Ultra', 'High-end smartphone with advanced camera setup', 1199.99, 1299.99, 50, '{"color": "Phantom Black", "storage": "256GB"}'::jsonb, true),
(1, 2, 'AP-IPH13P', 'iPhone 13 Pro', 'Apple flagship device with ProMotion display', 999.99, NULL, 75, '{"color": "Sierra Blue", "storage": "128GB"}'::jsonb, true),
(2, 3, 'AP-TEE-BLK-M', 'Classic Black Tee', '100% organic cotton basic t-shirt in black', 24.99, 29.99, 200, '{"size": "M", "material": "Cotton"}'::jsonb, true);

INSERT INTO orders (tenant_id, user_id, order_number, status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country) VALUES
(1, 2, 'ORD-2023-0001', 'completed', 1199.99, 96.00, 15.00, 1310.99, '123 Tech Lane', 'San Francisco', 'CA', '94107', 'USA');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price) VALUES
(1, 1, 1, 1199.99, 1199.99);

INSERT INTO inventory_log (product_id, quantity_change, reason) VALUES
(1, -1, 'Order fulfillment ORD-2023-0001');

INSERT INTO payment_details (order_id, payment_gateway, transaction_id, amount, currency, status, raw_response) VALUES
(1, 'stripe', 'ch_1J8c9B2eZvKYlo2C8qPl99zx', 1310.99, 'USD', 'succeeded', '{"id": "ch_1J8c9B2eZvKYlo2C8qPl99zx", "object": "charge", "amount": 131099, "currency": "usd", "status": "succeeded"}'::jsonb);

UPDATE products
SET stock_quantity = stock_quantity + (
    SELECT COALESCE(SUM(quantity_change), 0)
    FROM inventory_log
    WHERE inventory_log.product_id = products.product_id
    AND inventory_log.created_at > (CURRENT_TIMESTAMP - INTERVAL '1 hour')
)
WHERE product_id IN (SELECT DISTINCT product_id FROM inventory_log);

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_only;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_read_only;

SELECT name, stock_quantity, price, (price * stock_quantity) AS total_inventory_valuation
FROM products
WHERE is_published = TRUE
ORDER BY total_inventory_valuation DESC;