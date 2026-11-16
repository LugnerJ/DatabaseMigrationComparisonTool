-- ============================================================
-- MIGRATION: E-Commerce Platform Schema, Roles and Permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- 1. DROP EXISTING TABLES (IN DEPENDENCY ORDER, NO CASCADE)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

-- ------------------------------------------------------------
-- 2. DROP EXISTING ROLES (IF THEY ALREADY EXIST)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_readonly_role;

-- ------------------------------------------------------------
-- 3. CREATE ROLES / USERS WITH LOGIN
-- ------------------------------------------------------------
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE INHERIT;

-- ------------------------------------------------------------
-- 4. CREATE TABLE: app_users
-- ------------------------------------------------------------
CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(30),
    is_active BOOLEAN NOT NULL DEFAULT true,
    date_of_birth DATE,
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    updated_at TIMESTAMP NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- 5. CREATE TABLE: categories (self-referencing hierarchy)
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- 6. CREATE TABLE: products
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    price NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    description TEXT,
    weight_kg NUMERIC(8,3),
    is_available BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    updated_at TIMESTAMP NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- 7. CREATE TABLE: customer_addresses
-- ------------------------------------------------------------
CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id) ON DELETE CASCADE,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- 8. CREATE TABLE: orders
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id) ON DELETE CASCADE,
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    currency_code VARCHAR(10) NOT NULL DEFAULT 'USD',
    order_date TIMESTAMP NOT NULL DEFAULT now(),
    updated_at TIMESTAMP NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- 9. CREATE TABLE: order_items
-- ------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total NUMERIC(14,2) NOT NULL CHECK (line_total >= 0)
);

-- ------------------------------------------------------------
-- 10. CREATE TABLE: payments
-- ------------------------------------------------------------
CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    amount NUMERIC(14,2) NOT NULL CHECK (amount >= 0),
    transaction_reference VARCHAR(255),
    paid_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- 11. CREATE TABLE: product_reviews
-- ------------------------------------------------------------
CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id) ON DELETE CASCADE,
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    is_verified_purchase BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- 12. INDEXES (DROP IF EXISTS THEN CREATE)
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_products_category;
CREATE INDEX idx_products_category ON products(category_id);

DROP INDEX IF EXISTS idx_categories_parent;
CREATE INDEX idx_categories_parent ON categories(parent_category_id);

DROP INDEX IF EXISTS idx_addresses_user;
CREATE INDEX idx_addresses_user ON customer_addresses(user_id);

DROP INDEX IF EXISTS idx_orders_user;
CREATE INDEX idx_orders_user ON orders(user_id);

DROP INDEX IF EXISTS idx_orders_status;
CREATE INDEX idx_orders_status ON orders(order_status);

DROP INDEX IF EXISTS idx_order_items_order;
CREATE INDEX idx_order_items_order ON order_items(order_id);

DROP INDEX IF EXISTS idx_order_items_product;
CREATE INDEX idx_order_items_product ON order_items(product_id);

DROP INDEX IF EXISTS idx_payments_order;
CREATE INDEX idx_payments_order ON payments(order_id);

DROP INDEX IF EXISTS idx_reviews_product;
CREATE INDEX idx_reviews_product ON product_reviews(product_id);

DROP INDEX IF EXISTS idx_reviews_user;
CREATE INDEX idx_reviews_user ON product_reviews(user_id);

-- ------------------------------------------------------------
-- 13. SCHEMA USAGE GRANTS FOR ALL ROLES
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;

-- ------------------------------------------------------------
-- 14. FULL PRIVILEGES FOR ADMIN ROLE
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON app_users TO app_admin_role;
GRANT ALL PRIVILEGES ON categories TO app_admin_role;
GRANT ALL PRIVILEGES ON products TO app_admin_role;
GRANT ALL PRIVILEGES ON customer_addresses TO app_admin_role;
GRANT ALL PRIVILEGES ON orders TO app_admin_role;
GRANT ALL PRIVILEGES ON order_items TO app_admin_role;
GRANT ALL PRIVILEGES ON payments TO app_admin_role;
GRANT ALL PRIVILEGES ON product_reviews TO app_admin_role;

-- ------------------------------------------------------------
-- 15. READ/WRITE PRIVILEGES FOR READWRITE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON payments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_reviews TO app_readwrite_role;

-- ------------------------------------------------------------
-- 16. READ-ONLY PRIVILEGES FOR READONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON app_users TO app_readonly_role;
GRANT SELECT ON categories TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON customer_addresses TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;
GRANT SELECT ON payments TO app_readonly_role;
GRANT SELECT ON product_reviews TO app_readonly_role;

-- ------------------------------------------------------------
-- 17. SEQUENCE PRIVILEGES FOR ROLES USING SERIAL COLUMNS
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly_role;