DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_roles_mapping;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS backend_app;
DROP ROLE IF EXISTS reporting_tool;

CREATE ROLE backend_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_tool WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(150) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_categories_slug UNIQUE (slug)
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id UUID NOT NULL,
    sku VARCHAR(50) NOT NULL,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    stock_quantity INT DEFAULT 0 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    attributes JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE,
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT uq_products_slug UNIQUE (slug)
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_customers_email UNIQUE (email)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL,
    order_number VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    shipping_address JSONB NOT NULL,
    billing_address JSONB,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT uq_orders_number UNIQUE (order_number)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE
);

CREATE TABLE roles (
    role_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_roles_name UNIQUE (name)
);

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_app_users_username UNIQUE (username),
    CONSTRAINT uq_app_users_email UNIQUE (email)
);

CREATE TABLE user_roles_mapping (
    user_id UUID NOT NULL,
    role_id UUID NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY (user_id, role_id),
    CONSTRAINT fk_mapping_user FOREIGN KEY (user_id) REFERENCES app_users (user_id) ON DELETE CASCADE,
    CONSTRAINT fk_mapping_role FOREIGN KEY (role_id) REFERENCES roles (role_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_id VARCHAR(255) NOT NULL,
    action VARCHAR(100) NOT NULL,
    target_type VARCHAR(100) NOT NULL,
    target_id VARCHAR(255),
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_products_price ON products (price);
CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_status ON orders (status);
CREATE INDEX idx_orders_created_at ON orders (created_at);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_audit_logs_action ON audit_logs (action);
CREATE INDEX idx_audit_logs_created_at ON audit_logs (created_at);

INSERT INTO categories (category_id, name, slug, description) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Electronics', 'electronics', 'Electronic devices and gadgets'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Books', 'books', 'Physical and digital literature');

INSERT INTO products (product_id, category_id, sku, name, slug, price, stock_quantity, attributes) VALUES
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'ELEC-PHONE-01', 'Smartphone X', 'smartphone-x', 899.99, 150, '{"color": "space grey", "storage": "256GB"}'::jsonb),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'ELEC-LAP-02', 'Pro Laptop 15', 'pro-laptop-15', 1499.99, 45, '{"color": "silver", "ram": "16GB"}'::jsonb),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a23', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'BOOK-SQL-03', 'Mastering PostgreSQL 16', 'mastering-postgresql-16', 49.99, 200, '{"format": "paperback", "pages": 520}'::jsonb);

INSERT INTO customers (customer_id, first_name, last_name, email, phone, password_hash) VALUES
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'John', 'Doe', 'john.doe@example.com', '+15550199', 'argon2id$v=19$m=65536,t=3,p=4$abc$xyz123'),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'Jane', 'Smith', 'jane.smith@example.com', '+15550188', 'argon2id$v=19$m=65536,t=3,p=4$def$uvw456');

INSERT INTO orders (order_id, customer_id, order_number, status, total_amount, tax_amount, shipping_amount, shipping_address) VALUES
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'ORD-2023-001', 'completed', 949.98, 50.00, 0.00, '{"street": "123 Main St", "city": "Metropolis", "zip": "10001", "country": "USA"}'::jsonb),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'ORD-2023-002', 'pending', 49.99, 0.00, 5.00, '{"street": "456 Oak Rd", "city": "Gotham", "zip": "53001", "country": "USA"}'::jsonb);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount) VALUES
('f1eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 1, 899.99, 0.00),
('f1eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a23', 1, 49.99, 0.00),
('f1eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a23', 1, 49.99, 0.00);

INSERT INTO roles (role_id, name, description) VALUES
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a51', 'SuperAdministrator', 'Full system access and configurations'),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a52', 'DataAnalyst', 'Read-only access to system metrics and audits');

INSERT INTO app_users (user_id, username, email, password_hash) VALUES
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'sysadmin', 'admin@internal.system', 'pbkdf2_sha256$260000$securehash$xyz');

INSERT INTO user_roles_mapping (user_id, role_id) VALUES
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a51');

INSERT INTO audit_logs (actor_id, action, target_type, target_id, new_values, ip_address) VALUES
('SYSTEM', 'SCHEMA_MIGRATION', 'DATABASE', 'public', '{"version": "1.0.0", "status": "completed"}'::jsonb, '127.0.0.1'),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'USER_LOGIN', 'app_users', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', '{"status": "success"}'::jsonb, '192.168.1.100');

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE roles TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_roles_mapping TO backend_app;
GRANT SELECT, INSERT ON TABLE audit_logs TO backend_app;

GRANT SELECT ON TABLE categories TO reporting_tool;
GRANT SELECT ON TABLE products TO reporting_tool;
GRANT SELECT ON TABLE customers TO reporting_tool;
GRANT SELECT ON TABLE orders TO reporting_tool;
GRANT SELECT ON TABLE order_items TO reporting_tool;
GRANT SELECT ON TABLE audit_logs TO reporting_tool;