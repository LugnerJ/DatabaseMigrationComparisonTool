DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES categories(id),
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    summary TEXT,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_grams NUMERIC(10, 2),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'UNPAID',
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    actor_name VARCHAR(150) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INTEGER,
    old_values JSON,
    new_values JSON,
    executed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, is_active, loyalty_points, metadata)
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', TRUE, 150, '{"tier": "gold", "preferences": {"newsletter": true}}');

INSERT INTO customers (first_name, last_name, email, phone_number, is_active, loyalty_points, metadata)
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', TRUE, 230, '{"tier": "platinum", "preferences": {"newsletter": false}}');

INSERT INTO categories (name, slug, description, display_order, is_visible)
VALUES ('Electronics', 'electronics', 'Devices, gadgets, and electronic components', 1, TRUE);

INSERT INTO categories (parent_id, name, slug, description, display_order, is_visible)
VALUES (1, 'Smartphones', 'smartphones', 'Mobile phones and communication devices', 1, TRUE);

INSERT INTO products (category_id, sku, name, summary, description, unit_price, cost_price, weight_grams, stock_quantity, attributes)
VALUES (2, 'PHONE-X99-BLK', 'X99 Smartphone', 'Flagship device with high-end camera', 'Detailed description of the X99 smartphone featuring an OLED display and fast processor.', 899.99, 500.00, 175.50, 45, '{"color": "black", "storage": "256GB"}');

INSERT INTO products (category_id, sku, name, summary, description, unit_price, cost_price, weight_grams, stock_quantity, attributes)
VALUES (2, 'PHONE-X99-WHT', 'X99 Smartphone White', 'Flagship device in white edition', 'Detailed description of the X99 smartphone in white featuring an OLED display and fast processor.', 899.99, 500.00, 175.50, 30, '{"color": "white", "storage": "256GB"}');

INSERT INTO orders (customer_id, order_status, payment_status, shipping_address_line1, shipping_city, shipping_postal_code, shipping_country, subtotal_amount, tax_amount, shipping_amount, total_amount)
VALUES (1, 'COMPLETED', 'PAID', '123 Main Street', 'Metropolis', '10001', 'United States', 899.99, 72.00, 15.00, 986.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, discount_applied)
VALUES (1, 1, 1, 899.99, 899.99, 0.00);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_values, new_values)
VALUES ('system_admin', 'INSERT', 'customers', 1, NULL, '{"email": "john.doe@example.com"}');

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_values, new_values)
VALUES ('system_admin', 'INSERT', 'customers', 2, NULL, '{"email": "jane.smith@example.com"}')