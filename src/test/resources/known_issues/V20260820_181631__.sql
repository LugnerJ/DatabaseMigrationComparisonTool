DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS tenants CASCADE;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    tenant_name VARCHAR(255) NOT NULL,
    subdomain VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    metadata JSON DEFAULT '{}'::json NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE' NOT NULL,
    account_balance NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    preferences JSON DEFAULT '{}'::json NOT NULL,
    CONSTRAINT unique_tenant_email UNIQUE (tenant_id, email)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE NOT NULL,
    display_order INTEGER DEFAULT 0 NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    attributes JSON DEFAULT '{}'::json NOT NULL,
    CONSTRAINT unique_tenant_sku UNIQUE (tenant_id, sku)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL REFERENCES tenants(tenant_id),
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    delivered_date TIMESTAMP WITH TIME ZONE,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'UNPAID' NOT NULL,
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED' NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    tenant_id INTEGER REFERENCES tenants(tenant_id),
    actor_username VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INTEGER,
    old_values JSON,
    new_values JSON,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    client_ip VARCHAR(50)
);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO report_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON tenants TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON tenants TO report_user;
GRANT SELECT ON customers TO report_user;
GRANT SELECT ON categories TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT ON audit_logs TO report_user;

INSERT INTO tenants (tenant_name, subdomain, is_active, metadata)
VALUES ('Acme Corp', 'acme', true, '{"region": "NA", "tier": "enterprise"}'::json);

INSERT INTO tenants (tenant_name, subdomain, is_active, metadata)
VALUES ('Globex Corporation', 'globex', true, '{"region": "EU", "tier": "enterprise"}'::json);

INSERT INTO customers (tenant_id, first_name, last_name, email, phone_number, date_of_birth, loyalty_tier, account_balance, preferences)
VALUES (1, 'John', 'Doe', 'john.doe@example.com', '555-0100', '1985-06-15', 'GOLD', 150.50, '{"newsletter": true, "theme": "dark"}'::json);

INSERT INTO customers (tenant_id, first_name, last_name, email, phone_number, date_of_birth, loyalty_tier, account_balance, preferences)
VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '555-0200', '1990-11-22', 'SILVER', 45.00, '{"newsletter": false, "theme": "light"}'::json);

INSERT INTO customers (tenant_id, first_name, last_name, email, phone_number, date_of_birth, loyalty_tier, account_balance, preferences)
VALUES (2, 'Hans', 'Gruber', 'hans.gruber@globex.test', '555-9999', '1975-01-01', 'PLATINUM', 1250.00, '{"newsletter": true, "theme": "dark"}'::json);

INSERT INTO categories (tenant_id, parent_category_id, category_name, description, is_featured, display_order)
VALUES (1, NULL, 'Electronics', 'Devices, gadgets, and electronic components', true, 1);

INSERT INTO categories (tenant_id, parent_category_id, category_name, description, is_featured, display_order)
VALUES (1, 1, 'Computers', 'Laptops, desktops, and accessories', true, 2);

INSERT INTO categories (tenant_id, parent_category_id, category_name, description, is_featured, display_order)
VALUES (2, NULL, 'Industrial Equipment', 'Heavy machinery and tools', true, 1);

INSERT INTO products (tenant_id, category_id, sku, product_name, description, unit_price, cost_price, stock_quantity, weight_kg, dimensions, attributes)
VALUES (1, 2, 'LAPTOP-PRO-15', 'Pro Laptop 15 inch', 'High performance laptop for professionals', 1299.99, 850.00, 45, 1.85, '35x24x2 cm', '{"processor": "i7", "ram": "16GB"}'::json);

INSERT INTO products (tenant_id, category_id, sku, product_name, description, unit_price, cost_price, stock_quantity, weight_kg, dimensions, attributes)
VALUES (1, 2, 'MOUSE-WL-01', 'Wireless Mouse', 'Ergonomic wireless optical mouse', 29.99, 10.00, 200, 0.12, '10x6x4 cm', '{"dpi": "4000", "battery": "AA"}'::json);

INSERT INTO products (tenant_id, category_id, sku, product_name, description, unit_price, cost_price, stock_quantity, weight_kg, dimensions, attributes)
VALUES (2, 3, 'HYDRAULIC-PUMP-X', 'Hydraulic Pump X', 'Heavy duty industrial pump', 4500.00, 3100.00, 5, 45.50, '80x50x50 cm', '{"pressure": "300bar"}'::json);

INSERT INTO orders (tenant_id, customer_id, order_status, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, shipping_address, billing_address, payment_method, payment_status, internal_notes)
VALUES (1, 1, 'COMPLETED', 1329.98, 106.40, 15.00, 0.00, 1451.38, '123 Main St, Cityville, NA', '123 Main St, Cityville, NA', 'CREDIT_CARD', 'PAID', 'Priority shipping requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price, fulfillment_status)
VALUES (1, 1, 1, 1299.99, 0.00, 1299.99, 'FULFILLED');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price, fulfillment_status)
VALUES (1, 2, 1, 29.99, 0.00, 29.99, 'FULFILLED');

INSERT INTO audit_logs (tenant_id, actor_username, action_type, target_table, target_record_id, old_values, new_values, client_ip)
VALUES (1, 'migration_admin', 'INSERT', 'tenants', 1, NULL, '{"tenant_name": "Acme Corp"}'::json, '127.0.0.1');

INSERT INTO audit_logs (tenant_id, actor_username, action_type, target_table, target_record_id, old_values, new_values, client_ip)
VALUES (1, 'migration_admin', 'INSERT', 'products', 1, NULL, '{"sku": "LAPTOP-PRO-15"}'::json, '127.0.0.1')