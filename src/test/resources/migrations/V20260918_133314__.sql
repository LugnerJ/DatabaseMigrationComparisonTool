DROP USER IF EXISTS migration_user_a;
DROP USER IF EXISTS migration_user_b;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS tenants CASCADE;

CREATE USER migration_user_a WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_b WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    id SERIAL PRIMARY KEY,
    tenant_uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    settings JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(id),
    customer_code VARCHAR(50) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    birth_date DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    metadata JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uk_tenant_customer UNIQUE (tenant_id, customer_code)
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(id),
    parent_id INTEGER REFERENCES categories(id),
    category_name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(id),
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    cost_price NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    stock_quantity NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(100),
    is_digital BOOLEAN NOT NULL DEFAULT FALSE,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uk_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(id),
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_reference VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'UNPAID',
    subtotal_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    shipping_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    total_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    customer_notes TEXT,
    internal_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uk_tenant_order_ref UNIQUE (tenant_id, order_reference)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(id),
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    item_sku VARCHAR(100) NOT NULL,
    item_name VARCHAR(255) NOT NULL,
    quantity NUMERIC(12, 2) NOT NULL DEFAULT 1.00,
    unit_price NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    line_total NUMERIC(14, 4) NOT NULL DEFAULT 0.0000,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(id),
    actor_username VARCHAR(150) NOT NULL,
    action_type VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id BIGINT,
    previous_state JSON,
    new_state JSON,
    client_ip VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_tenants_subdomain ON tenants(subdomain);
CREATE INDEX idx_customers_tenant_email ON customers(tenant_id, email);
CREATE INDEX idx_categories_tenant_slug ON categories(tenant_id, slug);
CREATE INDEX idx_products_tenant_category ON products(tenant_id, category_id);
CREATE INDEX idx_products_tenant_price ON products(tenant_id, unit_price);
CREATE INDEX idx_orders_tenant_customer ON orders(tenant_id, customer_id);
CREATE INDEX idx_orders_placed_at ON orders(placed_at);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_audit_logs_tenant_date ON audit_logs(tenant_id, created_at);

GRANT SELECT, INSERT, UPDATE, DELETE ON tenants TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_user_a;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_user_a;
GRANT SELECT, INSERT ON audit_logs TO migration_user_a;

GRANT SELECT ON tenants TO migration_user_b;
GRANT SELECT ON customers TO migration_user_b;
GRANT SELECT ON categories TO migration_user_b;
GRANT SELECT ON products TO migration_user_b;
GRANT SELECT ON orders TO migration_user_b;
GRANT SELECT ON order_items TO migration_user_b;
GRANT SELECT ON audit_logs TO migration_user_b;

GRANT USAGE, SELECT ON SEQUENCE tenants_id_seq TO migration_user_a;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO migration_user_a;
GRANT USAGE, SELECT ON SEQUENCE categories_id_seq TO migration_user_a;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO migration_user_a;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO migration_user_a;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO migration_user_a;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO migration_user_a;

INSERT INTO tenants (name, subdomain, settings) 
VALUES ('Enterprise Global Corp', 'enterprise', '{"theme": "dark", "currency": "USD", "notifications": true}'::json);

INSERT INTO customers (tenant_id, customer_code, first_name, last_name, email, phone_number, loyalty_points) 
VALUES (1, 'CUST-001', 'John', 'Doe', 'john.doe@enterprise.com', '+1-555-0199', 150);

INSERT INTO categories (tenant_id, category_name, slug, description, display_order) 
VALUES (1, 'Electronics', 'electronics', 'Consumer electronic devices and accessories', 1);

INSERT INTO products (tenant_id, category_id, sku, product_name, description, unit_price, cost_price, stock_quantity) 
VALUES (1, 1, 'ELEC-PHONE-01', 'Smartphone Pro X', 'Latest generation flagship smartphone with advanced camera setup', 999.9900, 650.0000, 50.00);

INSERT INTO orders (tenant_id, customer_id, order_reference, order_status, payment_status, subtotal_amount, tax_amount, total_amount, shipping_address, billing_address) 
VALUES (1, 1, 'ORD-2023-0001', 'PROCESSING', 'PAID', 999.9900, 80.0000, 1079.9900, '123 Tech Lane, Silicon Valley, CA', '123 Tech Lane, Silicon Valley, CA');

INSERT INTO order_items (tenant_id, order_id, product_id, item_sku, item_name, quantity, unit_price, tax_amount, line_total) 
VALUES (1, 1, 1, 'ELEC-PHONE-01', 'Smartphone Pro X', 1.00, 999.9900, 80.0000, 1079.9900);

INSERT INTO audit_logs (tenant_id, actor_username, action_type, target_table, target_record_id, new_state, client_ip) 
VALUES (1, 'migration_user_a', 'INSERT', 'orders', 1, '{"order_reference": "ORD-2023-0001", "total_amount": 1079.99}'::json, '127.0.0.1')