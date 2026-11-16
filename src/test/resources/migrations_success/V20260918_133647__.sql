DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) CHECK (credit_limit >= 0.00),
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_info JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    shipping_fee NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    tracking_number VARCHAR(100),
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON
);

GRANT CONNECT ON DATABASE postgres TO migration_user;
GRANT USAGE ON SCHEMA public TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, loyalty_points, metadata) 
VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 5000.00, 150, '{"tier": "gold", "preferences": {"newsletter": true}}'::json),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 7500.50, 320, '{"tier": "platinum", "preferences": {"newsletter": false}}'::json),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0300', 1200.00, 45, '{"tier": "silver", "preferences": {"newsletter": true}}'::json);

INSERT INTO categories (category_name, description) 
VALUES 
('Electronics', 'Devices, gadgets and electronic components'),
('Books', 'Physical and electronic books'),
('Home & Kitchen', 'Appliances and tools for home and kitchen');

INSERT INTO products (product_name, category_id, sku, unit_price, stock_quantity, weight_kg, supplier_info) 
VALUES 
('Smartphone X', 1, 'ELEC-SMX-001', 799.99, 150, 0.180, '{"name": "TechCorp", "country": "USA"}'),
('Wireless Mouse', 1, 'ELEC-WMS-002', 29.99, 500, 0.095, '{"name": "GadgetInc", "country": "CN"}'),
('SQL Programming Guide', 2, 'BOOK-SQL-001', 49.99, 80, 0.850, '{"name": "PublishingHouse", "country": "UK"}'),
('Coffee Maker Deluxe', 3, 'HOME-CMD-001', 129.50, 45, 3.200, '{"name": "HomeGoods", "country": "DE"}');

INSERT INTO orders (customer_id, status, shipping_address, billing_address, total_amount, tax_amount, shipping_fee, tracking_number, internal_notes) 
VALUES 
(1, 'COMPLETED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 829.98, 64.00, 15.00, 'TRK123456789', 'Customer requested express delivery.'),
(2, 'PROCESSING', '456 Market Rd, Townsville, ST 67890', '456 Market Rd, Townsville, ST 67890', 49.99, 4.00, 5.00, 'TRK987654321', 'Gift wrapping requested.'),
(3, 'PENDING', '789 Park Ave, Village, ST 11122', '789 Park Ave, Village, ST 11122', 159.49, 12.00, 10.00, NULL, 'Standard processing.');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price) 
VALUES 
(1, 1, 1, 799.99, 0.00, 799.99),
(1, 2, 1, 29.99, 0.00, 29.99),
(2, 3, 1, 49.99, 0.00, 49.99),
(3, 4, 1, 129.50, 0.00, 129.50),
(3, 2, 1, 29.99, 0.00, 29.99);

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values) 
VALUES 
('customers', 1, 'INSERT', NULL, '{"customer_id": 1, "email": "john.doe@example.com"}'::json),
('orders', 1, 'INSERT', NULL, '{"order_id": 1, "status": "COMPLETED"}'::json),
('products', 4, 'UPDATE', '{"stock_quantity": 50}'::json, '{"stock_quantity": 45}'::json);

UPDATE customers 
SET loyalty_points = loyalty_points + 50, 
    credit_limit = credit_limit + 500.00 
WHERE customer_id = 1;

UPDATE products 
SET stock_quantity = stock_quantity - 1 
WHERE product_id IN (1, 2, 3, 4);

DELETE FROM audit_logs 
WHERE log_id NOT IN (
    SELECT MIN(log_id) 
    FROM audit_logs 
    GROUP BY table_name
);

SELECT c.first_name, c.last_name, COUNT(o.order_id) AS total_orders, SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

SELECT p.product_name, cat.category_name, p.unit_price, p.stock_quantity
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
WHERE p.stock_quantity < 100 AND p.is_discontinued = FALSE;