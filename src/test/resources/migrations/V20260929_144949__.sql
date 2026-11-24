DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_activity_logs;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSONB,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_activity_logs (
    log_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    activity_type VARCHAR(100) NOT NULL,
    activity_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    payload JSONB
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    stock_quantity INT NOT NULL DEFAULT 0,
    is_published BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    order_status VARCHAR(50) DEFAULT 'Pending',
    shipping_address_street TEXT,
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(6, 2);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_only;

INSERT INTO customers (first_name, last_name, email, phone, metadata, is_active) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550100', '{"tags": ["premium", "loyal"], "preferences": {"newsletter": true}}'::jsonb, TRUE),
('Jane', 'Smith', 'jane.smith@example.com', '+15550101', '{"tags": ["new"], "preferences": {"newsletter": false}}'::jsonb, TRUE),
('Robert', 'Johnson', 'robert.j@example.com', NULL, '{"tags": [], "preferences": {"newsletter": true}}'::jsonb, TRUE),
('Emily', 'Davis', 'emily.davis@example.com', '+15550102', '{"tags": ["b2b"], "preferences": {"newsletter": true}}'::jsonb, TRUE),
('Michael', 'Wilson', 'michael.w@example.com', '+15550103', '{"tags": ["premium"], "preferences": {"newsletter": false}}'::jsonb, FALSE);

INSERT INTO user_activity_logs (customer_id, activity_type, ip_address, user_agent, payload) VALUES
(1, 'LOGIN', '192.168.1.50', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', '{"status": "success"}'::jsonb),
(1, 'VIEW_PRODUCT', '192.168.1.50', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', '{"product_id": 12}'::jsonb),
(2, 'LOGIN', '172.16.254.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', '{"status": "success"}'::jsonb),
(3, 'PASSWORD_RESET_REQUEST', '10.0.0.15', 'Mozilla/5.0 (Linux; Android 11)', '{"method": "email"}'::jsonb),
(4, 'LOGIN', '192.168.1.80', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', '{"status": "success"}'::jsonb);

INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Electronics', 'Electronic devices and gadgets', NULL),
('Computers', 'Laptops, Desktops, and hardware components', 1),
('Smartphones', 'Mobile smartphones and accessories', 1),
('Home Appliances', 'Appliances and items for home usage', NULL),
('Kitchen Appliances', 'Appliances specifically tailored for kitchen utilities', 4);

INSERT INTO products (category_id, sku, product_name, description, price, compare_at_price, stock_quantity, is_published, weight_kg) VALUES
(2, 'LAP-DLX-01', 'Deluxe Laptop 15 Inch', 'High performance laptop with 16GB RAM and 512GB SSD', 1299.99, 1499.99, 50, TRUE, 1.85),
(2, 'MOU-WRL-02', 'Wireless Ergonomic Mouse', '2.4GHz wireless connection with optical tracking sensor', 49.99, 59.99, 150, TRUE, 0.12),
(3, 'PHN-PR1-03', 'ProPhone 128GB Black', 'Flagship smartphone with OLED display and triple camera setup', 999.00, NULL, 80, TRUE, 0.19),
(5, 'BLN-PRP-04', 'Professional Food Blender', '1200W motor with variable speeds and pulse mode capability', 89.95, 119.95, 35, TRUE, 3.40),
(5, 'TOA-2SL-05', 'Classic 2-Slice Toaster', 'Stainless steel exterior with adjustable browning control dial', 29.99, 39.99, 120, FALSE, 1.10);

INSERT INTO orders (customer_id, order_number, total_amount, tax_amount, shipping_amount, order_status, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country, discount_code) VALUES
(1, 'ORD-2023-0001', 1398.97, 98.98, 0.00, 'Shipped', '123 Main Street', 'Seattle', 'WA', '98101', 'USA', 'WELCOME10'),
(2, 'ORD-2023-0002', 1048.99, 74.00, 15.00, 'Processing', '456 Oak Avenue', 'San Francisco', 'CA', '94102', 'USA', NULL),
(4, 'ORD-2023-0003', 149.93, 10.00, 9.99, 'Pending', '789 Pine Road', 'Boston', 'MA', '02108', 'USA', 'SHIPFREE');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) VALUES
(1, 1, 1, 1299.99, 0.00, 1299.99),
(1, 2, 2, 49.99, 10.00, 89.98),
(2, 3, 1, 999.00, 0.00, 999.00),
(2, 2, 1, 49.99, 0.00, 49.99),
(3, 4, 1, 89.95, 0.00, 89.95),
(3, 5, 2, 29.99, 0.00, 59.98);

UPDATE customers
SET updated_at = NOW()
WHERE customer_id IN (
    SELECT DISTINCT customer_id 
    FROM orders 
    WHERE order_status = 'Shipped'
);

UPDATE products
SET stock_quantity = stock_quantity - sub.total_qty
FROM (
    SELECT product_id, SUM(quantity) AS total_qty
    FROM order_items
    GROUP BY product_id
) AS sub
WHERE products.product_id = sub.product_id;