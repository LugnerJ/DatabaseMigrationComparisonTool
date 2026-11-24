DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS app_user;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE ROLE migration_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    is_active BOOLEAN DEFAULT TRUE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INT DEFAULT 0
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    specs JSON
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSON
);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and electronic accessories'),
('Books', 'Paperbacks, hardcovers, and e-books'),
('Home & Kitchen', 'Appliances, cookware, and home decor'),
('Sports', 'Outdoor gear, fitness equipment, and sportswear'),
('Clothing', 'Apparel for men, women, and children');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 150),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 200),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 45),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', 1200),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '555-0505', 850);

INSERT INTO products (category_id, name, sku, unit_price, units_in_stock, specs) VALUES
(1, 'Smartphone X', 'ELEC-SMP-001', 799.99, 50, '{"brand": "TechCorp", "warranty_years": 2, "color": "Black"}'),
(1, 'Wireless Earbuds', 'ELEC-AUD-002', 129.99, 150, '{"brand": "SoundMax", "battery_life_hrs": 24, "color": "White"}'),
(2, 'PostgreSQL 16 internals', 'BOOK-TECH-001', 59.99, 80, '{"pages": 450, "publisher": "OpenSource Press", "author": "DB Expert"}'),
(2, 'Advanced SQL Querying', 'BOOK-TECH-002', 49.99, 65, '{"pages": 320, "publisher": "DataHouse", "author": "Query Master"}'),
(3, 'Coffee Maker Pro', 'HOME-KITCH-001', 149.99, 30, '{"cups": 12, "programmable": true, "color": "Silver"}'),
(3, 'Blender Supreme', 'HOME-KITCH-002', 89.99, 40, '{"power_watts": 1200, "speeds": 5, "color": "Red"}'),
(4, 'Yoga Mat Eco', 'SPRT-FIT-001', 29.99, 200, '{"thickness_mm": 6, "material": "Cork"}'),
(4, 'Adjustable Dumbbells', 'SPRT-FIT-002', 299.99, 15, '{"weight_range_lbs": "5-52.5"}'),
(5, 'Classic Denim Jeans', 'CLTH-M-001', 59.99, 100, '{"size": "32x32", "material": "Cotton", "color": "Blue"}'),
(5, 'Merino Wool Sweater', 'CLTH-U-002', 89.99, 75, '{"size": "L", "material": "Wool", "color": "Charcoal"}');

INSERT INTO orders (customer_id, status, shipping_address, total_amount) VALUES
(1, 'COMPLETED', '123 Maple Street, Springfield, IL', 929.98),
(2, 'PROCESSING', '456 Oak Avenue, Metropolis, NY', 109.98),
(3, 'SHIPPED', '789 Pine Road, Gotham, NJ', 149.99),
(4, 'COMPLETED', '321 Central Park, Star City, WA', 449.98),
(5, 'PENDING', '654 Industrial Pkwy, Central City, CA', 89.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 799.99, 0.00),
(1, 2, 1, 129.99, 0.00),
(2, 3, 1, 59.99, 0.00),
(2, 4, 1, 49.99, 0.00),
(3, 5, 1, 149.99, 0.00),
(4, 8, 1, 299.99, 0.00),
(4, 6, 1, 89.99, 0.00),
(5, 6, 1, 89.99, 0.00);

INSERT INTO audit_logs (table_name, operation, payload) VALUES
('categories', 'INSERT', '{"count": 5}'),
('customers', 'INSERT', '{"count": 5}'),
('products', 'INSERT', '{"count": 10}'),
('orders', 'INSERT', '{"count": 5}'),
('order_items', 'INSERT', '{"count": 8}');

ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

SELECT c.first_name, c.last_name, COUNT(o.order_id) AS total_orders, SUM(o.total_amount) AS money_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE c.is_active = TRUE
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(o.total_amount) > 0 OR COUNT(o.order_id) >= 0;

SELECT p.name, cat.name AS category_name, p.unit_price, p.units_in_stock
FROM products p
INNER JOIN categories cat ON p.category_id = cat.category_id
WHERE p.discontinued = FALSE AND p.units_in_stock > 10
ORDER BY p.unit_price DESC;

SELECT o.order_id, c.first_name, c.last_name, o.order_date, o.status, o.total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
WHERE o.status IN ('COMPLETED', 'PROCESSING', 'SHIPPED')
ORDER BY o.order_date DESC;

SELECT oi.order_id, p.name, oi.quantity, oi.unit_price, (oi.quantity * oi.unit_price - oi.discount) AS final_item_cost
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
ORDER BY oi.order_id ASC;

SELECT table_name, operation, performed_by, log_timestamp
FROM audit_logs
WHERE table_name IN ('categories', 'customers', 'products', 'orders', 'order_items')
ORDER BY log_timestamp DESC;

SELECT c.category_id, c.name, COUNT(p.product_id) AS product_count, AVG(p.unit_price) AS average_price
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.name
ORDER BY product_count DESC;

SELECT customer_id, first_name, last_name, email, loyalty_points,
    CASE 
        WHEN loyalty_points > 500 THEN 'Gold'
        WHEN loyalty_points > 100 THEN 'Silver'
        ELSE 'Bronze'
    END AS membership_tier
FROM customers
ORDER BY loyalty_points DESC;

SELECT p.product_id, p.name, p.sku, p.units_in_stock
FROM products p
WHERE p.units_in_stock < (
    SELECT AVG(units_in_stock) FROM products
);

UPDATE customers 
SET loyalty_points = loyalty_points + 50 
WHERE email = 'alice.smith@example.com';

UPDATE products 
SET unit_price = unit_price * 1.05 
WHERE category_id = (SELECT category_id FROM categories WHERE name = 'Electronics');

SELECT order_id, customer_id, total_amount, shipping_address
FROM orders
WHERE total_amount > 100.00
  AND status != 'CANCELLED'
  AND customer_id IN (SELECT customer_id FROM customers WHERE is_active = TRUE)
ORDER BY total_amount DESC;

SELECT current_database(), current_user, version();