DROP ROLE IF EXISTS migration_admin_user;
DROP ROLE IF EXISTS migration_app_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS tenants CASCADE;

CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    tenant_name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    settings JSON DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    metadata JSON DEFAULT '{}',
    loyalty_points INTEGER DEFAULT 0,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_customer_tenant FOREIGN KEY (tenant_id) REFERENCES tenants(tenant_id)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    summary TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    weight_grams NUMERIC(10, 2) DEFAULT 0.00,
    attributes JSON DEFAULT '{}',
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    actor_user VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INTEGER,
    payload JSON DEFAULT '{}',
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT CONNECT ON DATABASE postgres TO migration_admin_user;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON DATABASE postgres FROM PUBLIC;

INSERT INTO tenants (tenant_name, subdomain, settings) 
VALUES ('Global Enterprise Alpha', 'alpha', '{"theme": "dark", "features": ["analytics", "shipping"]}');

INSERT INTO tenants (tenant_name, subdomain, settings) 
VALUES ('Global Enterprise Beta', 'beta', '{"theme": "light", "features": ["basic"]}');

INSERT INTO customers (tenant_id, first_name, last_name, email, phone_number, loyalty_points, is_verified) 
VALUES (1, 'John', 'Doe', 'john.doe@alpha-example.com', '+1555019283', 150, TRUE);

INSERT INTO customers (tenant_id, first_name, last_name, email, phone_number, loyalty_points, is_verified) 
VALUES (2, 'Jane', 'Smith', 'jane.smith@beta-example.com', '+1555018392', 45, FALSE);

INSERT INTO categories (tenant_id, category_name, description, display_order) 
VALUES (1, 'Electronics', 'Gadgets and electronic devices', 1);

INSERT INTO categories (tenant_id, category_name, description, display_order) 
VALUES (1, 'Computers', 'Laptops, desktops and accessories', 2);

INSERT INTO products (tenant_id, category_id, sku, product_name, summary, unit_price, cost_price, stock_quantity, weight_grams, attributes) 
VALUES (1, 1, 'ELEC-PHONE-001', 'Smart Phone X', 'Latest generation smartphone with OLED display', 799.99, 450.00, 120, 185.50, '{"color": "midnight", "storage": "128gb"}');

INSERT INTO products (tenant_id, category_id, sku, product_name, summary, unit_price, cost_price, stock_quantity, weight_grams, attributes) 
VALUES (1, 2, 'COMP-LAP-002', 'Pro Laptop 15', 'High performance workstation laptop', 1499.50, 950.00, 45, 1950.00, '{"ram": "32gb", "cpu": "m-series"}');

INSERT INTO orders (tenant_id, customer_id, order_status, total_amount, tax_amount, shipping_amount, discount_amount, shipping_address, billing_address, notes) 
VALUES (1, 1, 'COMPLETED', 1579.49, 129.50, 25.00, 25.00, '123 Alpha St, Tech City, TC 90210', '123 Alpha St, Tech City, TC 90210', 'Please leave package by the front door.');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price) 
VALUES (1, 1, 1, 799.99, 0.00, 799.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price) 
VALUES (1, 2, 1, 1499.50, 25.00, 1474.50);

INSERT INTO audit_logs (tenant_id, actor_user, action_type, target_table, record_id, payload) 
VALUES (1, 'migration_admin_user', 'SEED_DATA', 'tenants', 1, '{"status": "initialized"}');

INSERT INTO audit_logs (tenant_id, actor_user, action_type, target_table, record_id, payload) 
VALUES (1, 'migration_admin_user', 'SEED_DATA', 'products', 1, '{"status": "created"}');