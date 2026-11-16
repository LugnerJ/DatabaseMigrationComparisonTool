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
    account_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'CLOSED')),
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE' CHECK (loyalty_tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM')),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00 CHECK (credit_limit >= 0.00),
    metadata JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_status VARCHAR(50) DEFAULT 'PENDING' CHECK (order_status IN ('PENDING', 'PROCESSING', 'COMPLETED', 'CANCELLED', 'REFUNDED')),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL CHECK (subtotal_amount >= 0.00),
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (tax_amount >= 0.00),
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (shipping_amount >= 0.00),
    total_amount NUMERIC(12, 2) NOT NULL CHECK (total_amount >= 0.00),
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_amount >= 0.00),
    total_price NUMERIC(12, 2) NOT NULL CHECK (total_price >= 0.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    old_values JSON DEFAULT NULL,
    new_values JSON DEFAULT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_status ON customers(account_status);
CREATE INDEX idx_customers_names ON customers(last_name, first_name);

CREATE INDEX idx_categories_slug ON categories(category_slug);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_price ON products(unit_price);

CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_orders_placed_at ON orders(placed_at);

CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);

CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);
CREATE INDEX idx_audit_logs_performed_at ON audit_logs(performed_at);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, account_status, loyalty_tier, credit_limit, metadata)
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '1985-06-15', 'ACTIVE', 'GOLD', 2500.00, '{"source": "web", "newsletter": true}'::json),
('Bob', 'Jones', 'bob.jones@example.com', '555-0202', '1990-11-22', 'ACTIVE', 'SILVER', 1500.00, '{"source": "mobile", "newsletter": false}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', '1978-03-05', 'ACTIVE', 'PLATINUM', 5000.00, '{"source": "web", "newsletter": true}'::json);

INSERT INTO categories (parent_category_id, category_name, category_slug, description, is_active, display_order)
VALUES 
(NULL, 'Electronics', 'electronics', 'Devices, gadgets, and electronic accessories', TRUE, 10),
(NULL, 'Home and Kitchen', 'home-and-kitchen', 'All products for home improvement and kitchen utility', TRUE, 20),
(1, 'Computers', 'computers', 'Laptops, desktops, and computer components', TRUE, 11),
(2, 'Cookware', 'cookware', 'Pots, pans, and cooking utensils', TRUE, 21);

INSERT INTO products (category_id, sku, product_name, product_description, unit_price, weight_kg, stock_quantity, is_discontinued, attributes)
VALUES 
(3, 'COMP-LAP-001', 'High-Performance Laptop 15-inch', 'A fast laptop with 16GB RAM and 512GB SSD', 1299.99, 1.850, 45, FALSE, '{"brand": "TechCorp", "color": "Silver"}'::json),
(3, 'COMP-MOS-002', 'Wireless Ergonomic Mouse', 'Comfortable wireless mouse with adjustable DPI', 49.99, 0.120, 150, FALSE, '{"brand": "ErgoGear", "color": "Black"}'::json),
(4, 'HOME-PAN-001', 'Non-Stick Fry Pan 10-inch', 'Durable aluminum fry pan with non-stick coating', 29.99, 0.850, 80, FALSE, '{"brand": "KitchenPro", "material": "Aluminum"}'::json);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, total_amount, notes)
VALUES 
(1, 'COMPLETED', '123 Maple Street, Springfield, IL', '123 Maple Street, Springfield, IL', 1349.98, 107.99, 15.00, 1472.97, 'Please leave package on the front porch.'),
(2, 'PROCESSING', '456 Oak Avenue, Shelbyville, IL', '456 Oak Avenue, Shelbyville, IL', 29.99, 2.40, 5.00, 37.39, 'Gift wrapping requested.');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
VALUES 
(1, 1, 1, 1299.99, 0.00, 1299.99),
(1, 2, 1, 49.99, 0.00, 49.99),
(2, 3, 1, 29.99, 0.00, 29.99);

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values, performed_by)
VALUES 
('customers', 1, 'INSERT', NULL, '{"customer_id": 1, "email": "alice.smith@example.com"}'::json, 'migration_app_user'),
('products', 1, 'INSERT', NULL, '{"product_id": 1, "sku": "COMP-LAP-001"}'::json, 'migration_app_user')