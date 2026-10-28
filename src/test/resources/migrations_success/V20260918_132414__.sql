DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    account_balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    loyalty_tier VARCHAR(30) NOT NULL DEFAULT 'BRONZE',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    preferences JSON,
    metadata BYTEA,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_code VARCHAR(50) UNIQUE NOT NULL,
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INT NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    short_description VARCHAR(500),
    long_description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    weight_grams NUMERIC(8, 2),
    dimensions_cm VARCHAR(50),
    is_digital BOOLEAN NOT NULL DEFAULT FALSE,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_reference VARCHAR(64) UNIQUE NOT NULL,
    order_status VARCHAR(40) NOT NULL DEFAULT 'PENDING',
    payment_status VARCHAR(40) NOT NULL DEFAULT 'UNPAID',
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    customer_notes TEXT,
    internal_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    fulfillment_status VARCHAR(40) NOT NULL DEFAULT 'UNFULFILLED',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_data JSON,
    new_data JSON,
    performed_by VARCHAR(100) NOT NULL DEFAULT current_user,
    client_address VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_uuid ON customers(uuid);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_reference ON orders(order_reference);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, preferences) 
VALUES ('John', 'Doe', 'john.doe@example.com', '+15550199', 'SILVER', 150.00, '{"theme": "dark", "notifications": true}');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, preferences) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '+15550188', 'GOLD', 350.50, '{"theme": "light", "notifications": false}');

INSERT INTO categories (category_code, category_name, description, display_order) 
VALUES ('ELEC', 'Electronics', 'Gadgets, devices and electronic components', 10);

INSERT INTO categories (category_code, category_name, description, display_order, parent_category_id) 
VALUES ('COMP', 'Computers', 'Laptops, desktops and accessories', 20, 1);

INSERT INTO products (category_id, sku, product_name, slug, short_description, unit_price, cost_price, stock_quantity, weight_grams) 
VALUES (2, 'SKU-LAP-001', 'High-Performance Laptop 15', 'high-performance-laptop-15', '15-inch display, 16GB RAM, 512GB SSD', 1200.00, 850.00, 45, 1800.00);

INSERT INTO products (category_id, sku, product_name, slug, short_description, unit_price, cost_price, stock_quantity, weight_grams) 
VALUES (2, 'SKU-MOU-002', 'Wireless Ergonomic Mouse', 'wireless-ergonomic-mouse', 'Comfortable wireless mouse with USB receiver', 45.99, 15.00, 150, 120.00);

INSERT INTO orders (customer_id, order_reference, order_status, payment_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address) 
VALUES (1, 'ORD-2023-10001', 'PROCESSING', 'PAID', 1245.99, 124.60, 15.00, 1385.59, '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price) 
VALUES (1, 1, 1, 1200.00, 1200.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price) 
VALUES (1, 2, 1, 45.99, 45.99);

INSERT INTO audit_logs (table_name, record_id, action_type, new_data) 
VALUES ('customers', 1, 'INSERT', '{"first_name": "John", "last_name": "Doe", "email": "john.doe@example.com"}');