DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS tenants;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_audit_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(id),
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) DEFAULT 'customer' NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT unique_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(id),
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL,
    parent_id BIGINT REFERENCES categories(id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT unique_tenant_category_slug UNIQUE (tenant_id, slug)
);

CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(id),
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 4) NOT NULL,
    compare_at_price NUMERIC(12, 4),
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT unique_tenant_sku UNIQUE (tenant_id, sku),
    CONSTRAINT check_positive_price CHECK (price >= 0),
    CONSTRAINT check_positive_stock CHECK (quantity_in_stock >= 0)
);

CREATE TABLE product_categories (
    product_id BIGINT NOT NULL REFERENCES products(id),
    category_id BIGINT NOT NULL REFERENCES categories(id),
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(id),
    user_id BIGINT NOT NULL REFERENCES users(id),
    order_number VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    subtotal NUMERIC(12, 4) NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(12, 4) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT unique_tenant_order_number UNIQUE (tenant_id, order_number)
);

CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(id),
    product_id BIGINT NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    total_price NUMERIC(12, 4) NOT NULL,
    CONSTRAINT check_positive_qty CHECK (quantity > 0)
);

CREATE TABLE payments (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(id),
    order_id BIGINT NOT NULL REFERENCES orders(id),
    gateway VARCHAR(100) NOT NULL,
    transaction_reference VARCHAR(255) NOT NULL,
    amount NUMERIC(12, 4) NOT NULL,
    status VARCHAR(50) NOT NULL,
    payment_metadata TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE shipping_details (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL UNIQUE REFERENCES orders(id),
    carrier VARCHAR(100),
    tracking_number VARCHAR(255),
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    delivered_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE product_reviews (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(id),
    product_id BIGINT NOT NULL REFERENCES products(id),
    user_id BIGINT NOT NULL REFERENCES users(id),
    rating INTEGER NOT NULL,
    review_text TEXT,
    is_approved BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT check_rating_range CHECK (rating >= 1 AND rating <= 5)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT,
    actor_username VARCHAR(255) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id BIGINT,
    old_state TEXT,
    new_state TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE INDEX idx_tenants_subdomain ON tenants(subdomain);
CREATE INDEX idx_users_tenant_email ON users(tenant_id, email);
CREATE INDEX idx_categories_tenant_parent ON categories(tenant_id, parent_id);
CREATE INDEX idx_products_tenant_sku ON products(tenant_id, sku);
CREATE INDEX idx_products_tenant_price ON products(tenant_id, price);
CREATE INDEX idx_orders_tenant_user ON orders(tenant_id, user_id);
CREATE INDEX idx_orders_tenant_status ON orders(tenant_id, status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_payments_tenant_order ON payments(tenant_id, order_id);
CREATE INDEX idx_product_reviews_tenant_product ON product_reviews(tenant_id, product_id);
CREATE INDEX idx_audit_logs_tenant_action ON audit_logs(tenant_id, action_type);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tenants TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_reviews TO migration_app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE tenants_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE users_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE payments_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE shipping_details_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE product_reviews_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO migration_app_user;

GRANT SELECT ON TABLE tenants TO migration_readonly_user;
GRANT SELECT ON TABLE users TO migration_readonly_user;
GRANT SELECT ON TABLE categories TO migration_readonly_user;
GRANT SELECT ON TABLE products TO migration_readonly_user;
GRANT SELECT ON TABLE product_categories TO migration_readonly_user;
GRANT SELECT ON TABLE orders TO migration_readonly_user;
GRANT SELECT ON TABLE order_items TO migration_readonly_user;
GRANT SELECT ON TABLE payments TO migration_readonly_user;
GRANT SELECT ON TABLE shipping_details TO migration_readonly_user;
GRANT SELECT ON TABLE product_reviews TO migration_readonly_user;
GRANT SELECT ON TABLE audit_logs TO migration_readonly_user;

GRANT SELECT, INSERT ON TABLE audit_logs TO migration_audit_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO migration_audit_user;