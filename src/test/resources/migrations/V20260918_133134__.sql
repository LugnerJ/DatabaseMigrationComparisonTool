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
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0 NOT NULL,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    unit_price NUMERIC(12, 2) CHECK (unit_price >= 0.00) NOT NULL,
    stock_quantity INTEGER CHECK (stock_quantity >= 0) DEFAULT 0 NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 2) CHECK (subtotal_amount >= 0.00) NOT NULL,
    tax_amount NUMERIC(12, 2) CHECK (tax_amount >= 0.00) NOT NULL,
    shipping_fee NUMERIC(10, 2) CHECK (shipping_fee >= 0.00) NOT NULL,
    discount_amount NUMERIC(10, 2) CHECK (discount_amount >= 0.00) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(14, 2) CHECK (total_amount >= 0.00) NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    product_id INTEGER REFERENCES products(product_id) NOT NULL,
    quantity INTEGER CHECK (quantity > 0) NOT NULL,
    unit_price NUMERIC(12, 2) CHECK (unit_price >= 0.00) NOT NULL,
    total_price NUMERIC(14, 2) CHECK (total_price >= 0.00) NOT NULL,
    discount_applied NUMERIC(10, 2) CHECK (discount_applied >= 0.00) DEFAULT 0.00 NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED' NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(150) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INTEGER,
    previous_state JSON,
    new_state JSON,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, metadata)
VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 150, '{"tier": "gold", "preferred_language": "en"}'::json),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 320, '{"tier": "platinum", "preferred_language": "en"}'::json),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', 45, '{"tier": "silver", "preferred_language": "fr"}'::json);

INSERT INTO categories (category_name, category_code, description, display_order)
VALUES 
('Electronics', 'ELEC', 'Electronic devices and accessories', 1),
('Computers', 'COMP', 'Laptops, desktops and computer parts', 2),
('Books', 'BOOK', 'Paperbacks, hardcovers and e-books', 3);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, attributes)
VALUES 
(1, 'ELEC-TV-4K-55', '55 Inch 4K UHD Smart Television', 499.99, 25, 14500.00, '{"brand": "VisionTech", "warranty_years": 2}'::json),
(2, 'COMP-LAP-15PRO', '15 inch Professional Laptop 16GB RAM', 1299.00, 10, 1800.50, '{"brand": "ComputeCorp", "cpu": "Octa-Core"}'::json),
(3, 'BOOK-SQL-PG16', 'Mastering PostgreSQL 16 Database Administration', 59.99, 100, 750.00, '{"author": "Database Expert", "pages": 650}'::json);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_fee, discount_amount, total_amount)
VALUES 
(1, 'COMPLETED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 559.98, 44.80, 15.00, 0.00, 619.78),
(2, 'PROCESSING', '456 High St, Townsville, ST 67890', '456 High St, Townsville, ST 67890', 1299.00, 103.92, 0.00, 50.00, 1352.92);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, discount_applied)
VALUES 
(1, 1, 1, 499.99, 499.99, 0.00),
(1, 3, 1, 59.99, 59.99, 0.00),
(2, 2, 1, 1299.00, 1299.00, 50.00);

INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, new_state)
VALUES 
('system_init', 'INSERT', 'customers', 1, '{"email": "john.doe@example.com"}'::json),
('system_init', 'INSERT', 'products', 1, '{"sku": "ELEC-TV-4K-55"}'::json);