DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50),
    metadata_info TEXT
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_kg DECIMAL(10, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    supplier_notes TEXT
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    account_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    loyalty_points INT DEFAULT 0,
    is_verified BOOLEAN DEFAULT FALSE,
    preferences_settings TEXT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount DECIMAL(15, 2),
    tax_amount DECIMAL(15, 2),
    shipping_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    is_shipped BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2),
    discount_amount DECIMAL(12, 2) DEFAULT 0.00,
    line_total DECIMAL(15, 2)
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    user_identifier VARCHAR(100),
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    request_id UUID
);

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

ALTER TABLE categories ADD COLUMN legacy_id INT;
ALTER TABLE categories ADD COLUMN migration_batch_id INT;
ALTER TABLE products ADD COLUMN brand_category VARCHAR(100);
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE products ADD COLUMN reorder_level INT;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE orders ADD COLUMN fulfillment_center VARCHAR(100);
ALTER TABLE order_items ADD COLUMN tax_rate DECIMAL(5, 4);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id UUID;
ALTER TABLE audit_logs ADD COLUMN system_component VARCHAR(100);

INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Gadgets and hardware');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Books', 'Physical and digital books');
INSERT INTO categories (category_id, name, description) VALUES (3, 'Home Office', 'Furniture and stationary');
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (1, 1, 'Laptop', 'LAP-001', 1200.00);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (2, 1, 'Mouse', 'MOU-002', 25.50);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (3, 2, 'History Book', 'BOK-003', 15.99);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (4, 3, 'Office Chair', 'CHR-004', 150.00);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (5, 3, 'Desk Lamp', 'LMP-005', 45.00);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (3, 'Alice', 'Brown', 'alice.b@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (4, 'Bob', 'Wilson', 'bob.w@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (5, 'Charlie', 'Davis', 'charlie.d@example.com');
INSERT INTO orders (order_id, customer_id, status, total_amount) VALUES (1, 1, 'PENDING', 1225.50);
INSERT INTO orders (order_id, customer_id, status, total_amount) VALUES (2, 2, 'SHIPPED', 150.00);
INSERT INTO orders (order_id, customer_id, status, total_amount) VALUES (3, 3, 'DELIVERED', 15.99);
INSERT INTO orders (order_id, customer_id, status, total_amount) VALUES (4, 4, 'CANCELLED', 45.00);
INSERT INTO orders (order_id, customer_id, status, total_amount) VALUES (5, 5, 'PENDING', 25.50);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1, 1200.00);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (2, 1, 2, 1, 25.50);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (3, 2, 4, 1, 150.00);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (4, 3, 3, 1, 15.99);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (5, 4, 5, 1, 45.00);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (6, 5, 2, 1, 25.50)