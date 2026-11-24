DROP VIEW IF EXISTS view_order_summaries;
DROP VIEW IF EXISTS view_tenant_revenue;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS tenants;

DROP USER IF EXISTS erp_admin_user;
DROP USER IF EXISTS erp_readonly_user;
DROP USER IF EXISTS erp_reporter_user;

CREATE USER erp_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'member' NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_users_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT uq_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    avatar_url VARCHAR(512),
    preferences JSONB DEFAULT '{}'::jsonb NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_profiles_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL,
    parent_category_id INTEGER,
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_categories_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE,
    CONSTRAINT uq_tenant_category_slug UNIQUE (tenant_id, slug)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL,
    category_id INTEGER NOT NULL,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_products_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT uq_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER UNIQUE NOT NULL,
    quantity INTEGER DEFAULT 0 NOT NULL,
    low_stock_threshold INTEGER DEFAULT 10 NOT NULL,
    warehouse_location VARCHAR(100),
    last_stocked_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_orders_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_orders_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    gateway VARCHAR(100) NOT NULL,
    reference VARCHAR(255) UNIQUE NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    payload JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_transactions_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    tenant_id INTEGER,
    user_id INTEGER,
    action VARCHAR(100) NOT NULL,
    entity_name VARCHAR(100) NOT NULL,
    entity_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_audit_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE VIEW view_order_summaries AS
SELECT 
    o.order_id,
    t.name AS tenant_name,
    u.email AS customer_email,
    o.status,
    o.total_amount,
    o.tax_amount,
    o.shipping_amount,
    o.currency,
    o.created_at,
    COUNT(oi.order_item_id) AS total_items,
    SUM(oi.quantity) AS total_quantity
FROM orders o
JOIN tenants t ON o.tenant_id = t.tenant_id
JOIN users u ON o.user_id = u.user_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, t.name, u.email, o.status, o.total_amount, o.tax_amount, o.shipping_amount, o.currency, o.created_at;

CREATE VIEW view_tenant_revenue AS
SELECT 
    t.tenant_id,
    t.name AS tenant_name,
    COALESCE(SUM(o.total_amount), 0.00) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT u.user_id) AS total_customers
FROM tenants t
LEFT JOIN orders o ON t.tenant_id = o.tenant_id AND o.status = 'completed'
LEFT JOIN users u ON t.tenant_id = u.tenant_id
GROUP BY t.tenant_id, t.name;

ALTER TABLE tenants ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL;

DROP INDEX IF EXISTS idx_users_tenant;
DROP INDEX IF EXISTS idx_products_tenant_category;
DROP INDEX IF EXISTS idx_orders_tenant_user;
DROP INDEX IF EXISTS idx_order_items_order;
DROP INDEX IF EXISTS idx_transactions_order;
DROP INDEX IF EXISTS idx_audit_logs_tenant;
DROP INDEX IF EXISTS idx_audit_logs_action;

CREATE INDEX idx_users_tenant ON users(tenant_id);
CREATE INDEX idx_products_tenant_category ON products(tenant_id, category_id);
CREATE INDEX idx_orders_tenant_user ON orders(tenant_id, user_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_transactions_order ON transactions(order_id);
CREATE INDEX idx_audit_logs_tenant ON audit_logs(tenant_id);
CREATE INDEX idx_audit_logs_action ON audit_logs(action);

INSERT INTO tenants (name, subdomain, is_active, description) VALUES 
('Acme Corp', 'acme', true, 'Primary enterprise customer'),
('Beta LLC', 'beta', true, 'Secondary mid-market customer'),
('Gamma Systems', 'gamma', false, 'Archived test tenant');

INSERT INTO users (tenant_id, email, password_hash, role, is_verified) VALUES 
(1, 'admin@acme.com', '$2b$12$V7r3A6oPhS8g89zU7xNye.f88UenwD6rE5uR0v1s5S/2u4w1lS7/q', 'admin', true),
(1, 'user1@acme.com', '$2b$12$V7r3A6oPhS8g89zU7xNye.f88UenwD6rE5uR0v1s5S/2u4w1lS7/q', 'member', true),
(2, 'admin@beta.com', '$2b$12$V7r3A6oPhS8g89zU7xNye.f88UenwD6rE5uR0v1s5S/2u4w1lS7/q', 'admin', true);

INSERT INTO user_profiles (user_id, first_name, last_name, phone_number, preferences) VALUES 
(1, 'Alice', 'Smith', '+15550100', '{"theme": "dark", "notifications": {"email": true, "sms": false}}'::jsonb),
(2, 'Bob', 'Jones', '+15550101', '{"theme": "light", "notifications": {"email": true, "sms": true}}'::jsonb),
(3, 'Charlie', 'Brown', '+15550102', '{"theme": "dark", "notifications": {"email": false, "sms": false}}'::jsonb);

INSERT INTO categories (tenant_id, name, slug, description) VALUES 
(1, 'Electronics', 'electronics', 'Devices and gadgets'),
(1, 'Books', 'books', 'Physical and electronic books'),
(2, 'Apparel', 'apparel', 'Clothing and accessories');

INSERT INTO products (tenant_id, category_id, sku, name, description, price, compare_at_price, is_published, metadata, weight_kg) VALUES 
(1, 1, 'ACME-LAPTOP-01', 'Acme Pro Laptop', 'High performance laptop', 1299.99, 1499.99, true, '{"specs": {"ram": "16GB", "storage": "512GB SSD"}}'::jsonb, 1.850),
(1, 1, 'ACME-PHONE-01', 'Acme Phone X', 'Latest generation smartphone', 799.99, NULL, true, '{"specs": {"color": "Space Gray", "storage": "128GB"}}'::jsonb, 0.190),
(1, 2, 'ACME-BOOK-01', 'Learning SQL', 'A comprehensive guide to database design', 49.99, 59.99, true, '{"details": {"pages": 450, "format": "Paperback"}}'::jsonb, 0.600),
(2, 3, 'BETA-SHIRT-01', 'Beta Classic Tee', '100% organic cotton t-shirt', 24.99, NULL, true, '{"details": {"size": "L", "color": "Blue"}}'::jsonb, 0.150);

INSERT INTO inventory (product_id, quantity, low_stock_threshold, warehouse_location) VALUES 
(1, 50, 5, 'WH-A-10'),
(2, 120, 15, 'WH-A-12'),
(3, 15, 3, 'WH-B-02'),
(4, 200, 20, 'WH-C-01');

INSERT INTO orders (tenant_id, user_id, status, total_amount, tax_amount, shipping_amount, currency, shipping_address, billing_address) VALUES 
(1, 2, 'completed', 1374.98, 65.00, 10.00, 'USD', '123 Main St, Anytown, USA', '123 Main St, Anytown, USA');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) VALUES 
(1, 1, 1, 1299.99, 0.00, 1299.99),
(1, 3, 1, 49.99, 0.00, 49.99);

INSERT INTO transactions (order_id, gateway, reference, amount, status, payload) VALUES 
(1, 'stripe', 'ch_1HhF8s2eZvKYlo2C8ZfDqW9e', 1374.98, 'succeeded', '{"card": "visa", "receipt_url": "https://stripe.com/receipt"}'::jsonb);

INSERT INTO audit_logs (tenant_id, user_id, action, entity_name, entity_id, new_values) VALUES 
(1, 1, 'create', 'product', 1, '{"name": "Acme Pro Laptop", "sku": "ACME-LAPTOP-01"}'::jsonb),
(1, 1, 'create', 'product', 2, '{"name": "Acme Phone X", "sku": "ACME-PHONE-01"}'::jsonb);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO erp_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_admin_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_admin_user;

GRANT USAGE ON SCHEMA public TO erp_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_readonly_user;

GRANT USAGE ON SCHEMA public TO erp_reporter_user;
GRANT SELECT ON view_order_summaries TO erp_reporter_user;
GRANT SELECT ON view_tenant_revenue TO erp_reporter_user;