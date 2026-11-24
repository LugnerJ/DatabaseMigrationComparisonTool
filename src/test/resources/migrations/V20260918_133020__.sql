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
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    is_promoted BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_code VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    weight_grams INT,
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_info JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    internal_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INT,
    old_values JSON,
    new_values JSON,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_names ON customers(last_name, first_name);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_code ON products(product_code);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_name);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, account_balance, metadata) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0100', '1985-06-15', 150.50, '{"tier": "gold", "preferred_language": "en"}');

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, account_balance, metadata) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', '1990-11-22', 45.00, '{"tier": "silver", "preferred_language": "en"}');

INSERT INTO categories (category_name, category_description, is_promoted, display_order) 
VALUES ('Electronics', 'Devices, gadgets, and electronic accessories', TRUE, 1);

INSERT INTO categories (category_name, parent_category_id, category_description, is_promoted, display_order) 
VALUES ('Smartphones', 1, 'Mobile phones and cellular devices', TRUE, 1);

INSERT INTO products (category_id, product_code, product_name, description, unit_price, stock_quantity, weight_grams, dimensions, supplier_info) 
VALUES (2, 'PHONE-X99-BLK', 'Smartphone X99 128GB Black', 'Latest generation flagship smartphone with OLED display', 799.99, 150, 185, '150x75x8 mm', '{"name": "Global Tech Corp", "lead_time_days": 14}');

INSERT INTO products (category_id, product_code, product_name, description, unit_price, stock_quantity, weight_grams, dimensions, supplier_info) 
VALUES (2, 'PHONE-X99-WHT', 'Smartphone X99 128GB White', 'Latest generation flagship smartphone with OLED display', 799.99, 120, 185, '150x75x8 mm', '{"name": "Global Tech Corp", "lead_time_days": 14}');

INSERT INTO orders (customer_id, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address, internal_notes) 
VALUES (1, 'PROCESSING', 799.99, 64.00, 15.00, 878.99, '123 Main St, Springfield, IL', '123 Main St, Springfield, IL', 'Priority shipping requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_line_amount, fulfillment_status) 
VALUES (1, 1, 1, 799.99, 0.00, 799.99, 'PROCESSING');

INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, old_values, new_values) 
VALUES ('system_init', 'INSERT', 'customers', 1, NULL, '{"customer_id": 1, "email": "john.doe@example.com"}')