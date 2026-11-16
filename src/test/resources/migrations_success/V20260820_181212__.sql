DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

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
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    tier_level VARCHAR(20) DEFAULT 'BRONZE',
    notes TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    last_login TIMESTAMP,
    credit_score INTEGER DEFAULT 500,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_info TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_paid BOOLEAN DEFAULT FALSE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    client_ip VARCHAR(45)
);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO data_analyst;
GRANT CONNECT ON DATABASE postgres TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON products TO app_user;
GRANT SELECT ON categories TO app_user;
GRANT INSERT ON audit_logs TO app_user;

GRANT SELECT ON customers TO data_analyst;
GRANT SELECT ON categories TO data_analyst;
GRANT SELECT ON products TO data_analyst;
GRANT SELECT ON orders TO data_analyst;
GRANT SELECT ON order_items TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

INSERT INTO categories (category_name, description, display_order) VALUES 
('Electronics', 'Devices, gadgets, and electronic accessories.', 1),
('Books', 'Physical books, e-books, and educational literature.', 2),
('Home & Kitchen', 'Appliances, decor, and tools for domestic use.', 3),
('Apparel', 'Clothing, footwear, and fashion accessories.', 4),
('Sports & Outdoors', 'Equipment for athletic training and outdoor recreation.', 5);

INSERT INTO categories (category_name, parent_category_id, description, display_order) VALUES 
('Smartphones', 1, 'Mobile phones and communication devices.', 1),
('Laptops', 1, 'Portable computers and workstations.', 2),
('Fiction', 2, 'Novels, short stories, and imaginative literature.', 1),
('Cookware', 3, 'Pots, pans, and culinary preparation items.', 1);

INSERT INTO products (product_name, category_id, sku, unit_price, cost_price, stock_quantity, reorder_level, weight_kg, dimensions) VALUES 
('Quantum X1 Smartphone', 6, 'ELEC-SMART-QX1', 799.99, 500.00, 150, 20, 0.180, '15x7x0.8 cm'),
('Nebula Pro Laptop 15', 7, 'ELEC-LAPT-NP15', 1299.99, 950.00, 75, 10, 1.850, '35x24x1.8 cm'),
('Chronicles of the Void', 8, 'BOOK-FICT-CV01', 24.99, 10.00, 300, 50, 0.450, '21x14x3 cm'),
('Titanium Chef Skillet', 9, 'HOME-COOK-TCS9', 89.99, 35.00, 120, 15, 1.200, '28x28x5 cm'),
('AeroFlow Running Shoes', 4, 'APPA-FOOT-AFR4', 119.99, 45.00, 200, 30, 0.700, '30x20x12 cm');

INSERT INTO customers (first_name, last_name, email, phone_number, tier_level, loyalty_points, credit_score, metadata) VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 'GOLD', 1250, 780, '{"preferred_shipping": "express", "newsletter": true}'::json),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 'SILVER', 640, 710, '{"preferred_shipping": "standard", "newsletter": false}'::json),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 'BRONZE', 150, 650, '{"preferred_shipping": "standard", "newsletter": true}'::json),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', 'PLATINUM', 4500, 820, '{"preferred_shipping": "express", "newsletter": true}'::json),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '555-0505', 'GOLD', 2100, 750, '{"preferred_shipping": "express", "newsletter": false}'::json);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_cost, discount_amount, total_amount, tracking_number, payment_method, is_paid) VALUES 
(1, 'COMPLETED', '123 Main St, Cityville', '123 Main St, Cityville', 824.98, 66.00, 15.00, 0.00, 905.98, 'TRK987654321', 'CREDIT_CARD', TRUE),
(2, 'PROCESSING', '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 1299.99, 104.00, 0.00, 50.00, 1353.99, 'TRK123456789', 'PAYPAL', TRUE),
(3, 'PENDING', '789 Pine Ave, Villagetown', '789 Pine Ave, Villagetown', 114.98, 9.20, 10.00, 0.00, 134.18, NULL, 'CREDIT_CARD', FALSE),
(4, 'SHIPPED', '321 Elm St, Metropolis', '321 Elm St, Metropolis', 98.98, 7.92, 5.00, 10.00, 101.90, 'TRK555666777', 'BANK_TRANSFER', TRUE),
(5, 'COMPLETED', '654 Maple Dr, Capital City', '654 Maple Dr, Capital City', 799.99, 64.00, 15.00, 25.00, 853.99, 'TRK111222333', 'CREDIT_CARD', TRUE);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_line_amount, fulfillment_status) VALUES 
(1, 1, 1, 799.99, 0.00, 799.99, 'FULFILLED'),
(1, 3, 1, 24.99, 0.00, 24.99, 'FULFILLED'),
(2, 2, 1, 1299.99, 50.00, 1249.99, 'UNFULFILLED'),
(3, 4, 1, 89.99, 0.00, 89.99, 'UNFULFILLED'),
(3, 3, 1, 24.99, 0.00, 24.99, 'UNFULFILLED'),
(4, 5, 1, 119.99, 10.00, 109.99, 'FULFILLED'),
(5, 1, 1, 799.99, 25.00, 774.99, 'FULFILLED');

INSERT INTO audit_logs (table_name, record_id, action_type, new_values, client_ip) VALUES 
('customers', 1, 'INSERT', '{"first_name": "Alice", "last_name": "Smith"}'::json, '192.168.1.10'),
('customers', 2, 'INSERT', '{"first_name": "Bob", "last_name": "Johnson"}'::json, '192.168.1.11'),
('orders', 1, 'INSERT', '{"order_id": 1, "total_amount": 905.98}'::json, '192.168.1.10'),
('orders', 2, 'INSERT', '{"order_id": 2, "total_amount": 1353.99}'::json, '192.168.1.12'),
('products', 1, 'UPDATE', '{"stock_quantity": 150}'::json, '192.168.1.50');

SELECT c.first_name, c.last_name, COUNT(o.order_id) AS total_orders, SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC NULLS LAST;

SELECT p.product_name, cat.category_name, p.unit_price, p.stock_quantity
FROM products p
INNER JOIN categories cat ON p.category_id = cat.category_id
WHERE p.stock_quantity <= p.reorder_level
ORDER BY p.stock_quantity ASC;