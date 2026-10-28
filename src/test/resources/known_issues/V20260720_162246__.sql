DROP VIEW IF EXISTS customer_value_segmentation;
DROP VIEW IF EXISTS order_financial_summary;
DROP VIEW IF EXISTS employee_performance_report;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) DEFAULT (150000.00 * (1.10 - 0.02) + (5000.00 / 2.0)),
    cost_center_code VARCHAR(50) DEFAULT (UPPER(SUBSTRING('DEPT-' || MD5(RANDOM()::TEXT) FROM 1 FOR 10))),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE CHECK (email ~ '^[^@]+@[^@]+\.[^@]+$'),
    department_id INT REFERENCES departments(id) ON DELETE RESTRICT,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0.00),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_score INT DEFAULT (FLOOR(RANDOM() * 10) + 1),
    security_token VARCHAR(64) DEFAULT (MD5(RANDOM()::TEXT || CURRENT_TIMESTAMP::TEXT))
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(id) ON DELETE RESTRICT,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    cost NUMERIC(12, 2) NOT NULL CHECK (cost >= 0.00),
    profit_margin NUMERIC(5, 2) DEFAULT ((((100.00 - 50.00) / 100.00) * 100.00)),
    weight_kg NUMERIC(8, 3) DEFAULT (0.5 * 2.2 + 0.1),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventories (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    low_stock_threshold INT DEFAULT (5 * 2 + 10 / 2),
    warehouse_location VARCHAR(100) NOT NULL,
    last_restocked TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL CHECK (email ~ '^[^@]+@[^@]+\.[^@]+$'),
    phone VARCHAR(30),
    loyalty_points INT DEFAULT (0 + 10 - 10),
    metadata JSON DEFAULT '{}'::json,
    registration_ip VARCHAR(45) DEFAULT '127.0.0.1',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id) ON DELETE RESTRICT,
    employee_id INT REFERENCES employees(id) ON DELETE RESTRICT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending' CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT (0.00 * 1.0)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount BETWEEN 0.00 AND 100.00),
    item_total NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON,
    log_hash VARCHAR(32) DEFAULT (MD5(CURRENT_USER || CURRENT_TIMESTAMP::TEXT || RANDOM()::TEXT))
);

CREATE VIEW employee_performance_report AS
SELECT 
    e.id AS employee_id,
    UPPER(e.last_name || ', ' || e.first_name) AS full_name,
    d.name AS department_name,
    e.salary,
    e.performance_score,
    CASE 
        WHEN e.performance_score >= 8 THEN 'Outstanding'
        WHEN e.performance_score >= 5 THEN 'Satisfactory'
        ELSE 'Needs Improvement'
    END AS performance_grade,
    (e.salary / d.budget) * 100.0 AS percent_of_department_budget,
    COALESCE(
        (SELECT COUNT(o.id) FROM orders o WHERE o.employee_id = e.id), 
        0
    ) AS total_orders_handled,
    COALESCE(
        (SELECT SUM(o.total_amount) FROM orders o WHERE o.employee_id = e.id), 
        0.00
    ) AS total_revenue_generated,
    (
        SELECT AVG(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00))
        FROM order_items oi
        JOIN orders o ON o.id = oi.order_id
        WHERE o.employee_id = e.id
    ) AS average_order_item_value
FROM employees e
JOIN departments d ON e.department_id = d.id;

CREATE VIEW order_financial_summary AS
SELECT 
    o.id AS order_id,
    o.order_date,
    UPPER(c.last_name || ', ' || c.first_name) AS customer_name,
    o.status AS order_status,
    COUNT(oi.id) AS total_distinct_items,
    SUM(oi.quantity) AS total_items_quantity,
    SUM(oi.quantity * oi.unit_price) AS subtotal_before_discount,
    SUM(oi.quantity * oi.unit_price * (oi.discount / 100.00)) AS total_discount_applied,
    SUM(oi.quantity * oi.unit_price * (1.00 - (oi.discount / 100.00))) AS calculated_total,
    COALESCE(
        MAX(oi.unit_price * oi.quantity) - MIN(oi.unit_price * oi.quantity),
        0.00
    ) AS max_min_item_difference,
    CASE 
        WHEN SUM(oi.quantity * oi.unit_price * (1.00 - (oi.discount / 100.00))) >= 1000.00 THEN 'Premium Order'
        WHEN SUM(oi.quantity * oi.unit_price * (1.00 - (oi.discount / 100.00))) >= 250.00 THEN 'Standard Order'
        ELSE 'Value Order'
    END AS order_tier,
    COUNT(CASE WHEN p.price > 100.00 THEN 1 END) AS count_expensive_items
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY o.id, o.order_date, c.last_name, c.first_name, o.status;

CREATE VIEW customer_value_segmentation AS
SELECT 
    c.id AS customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.loyalty_points,
    (
        SELECT SUM(((oi.quantity * oi.unit_price) * (1.00 - oi.discount / 100.00)) / (1.00 + (0.05 * CASE WHEN c.loyalty_points > 100 THEN 1 ELSE 0 END)))
        FROM orders o
        JOIN order_items oi ON o.id = oi.order_id
        WHERE o.customer_id = c.id
    ) AS adjusted_lifetime_value,
    CASE
        WHEN c.loyalty_points >= 300 AND (SELECT SUM(total_amount) FROM orders WHERE customer_id = c.id) >= 1000.00 THEN 'VIP Diamond Tier'
        WHEN c.loyalty_points >= 150 OR (SELECT SUM(total_amount) FROM orders WHERE customer_id = c.id) >= 500.00  THEN 'Preferred Gold Tier'
        ELSE 'Standard Blue Tier'
    END AS loyalty_segment,
    CASE 
        WHEN length(c.phone) >= 10 THEN REGEXP_REPLACE(c.phone, '(\d{3})(\d{3})(\d{4})', '(\1) \2-\3')
        ELSE 'No Valid Phone Number Provided'
    END AS formatted_phone_number,
    (
        SELECT UPPER(SUBSTRING(MD5(c.email || c.last_name) FROM 1 FOR 16))
    ) AS referral_tracking_hash
FROM customers c;

INSERT INTO departments (name, budget, cost_center_code)
VALUES 
('Sales and Marketing', 250000.00 * (1.15 + 0.05), 'CC-SALES-MKT'),
('Human Resources', 80000.00 * 1.02, 'CC-HR-CORP'),
('Product Engineering', 500000.00 * (1.25 - 0.05), 'CC-ENG-PROD'),
('Customer Success', 120000.00, 'CC-CS-SUPPORT');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date, performance_score)
VALUES 
('Alice', 'Smith', 'alice.smith@corporate.com', (SELECT id FROM departments WHERE name = 'Sales and Marketing'), 65000.00, '2021-03-15', 8),
('Bob', 'Johnson', 'bob.johnson@corporate.com', (SELECT id FROM departments WHERE name = 'Product Engineering'), 95000.00, '2020-06-20', 9),
('Charlie', 'Brown', 'charlie.brown@corporate.com', (SELECT id FROM departments WHERE name = 'Human Resources'), 55000.00, '2022-01-10', 6),
('Diana', 'Prince', 'diana.prince@corporate.com', (SELECT id FROM departments WHERE name = 'Product Engineering'), 115000.00, '2019-11-01', 10),
('Ethan', 'Hunt', 'ethan.hunt@corporate.com', (SELECT id FROM departments WHERE name = 'Customer Success'), 60000.00, '2023-05-18', 7);

INSERT INTO categories (name, description, slug)
VALUES 
('Electronics', 'High-end consumer electronic devices', 'cat-electronics-99'),
('Apparel and Fashion', 'Trendy clothes and accessories', 'cat-apparel-fashion-10'),
('Home and Living', 'Furniture and home improvement materials', 'cat-home-living-55'),
('Office Supplies', 'Essential commodities for workplaces', 'cat-office-supplies-12');

INSERT INTO products (category_id, sku, name, description, price, cost, weight_kg, is_active)
VALUES 
((SELECT id FROM categories WHERE name = 'Electronics'), 'SKU-ELEC-SMART-01', 'Smart Watch Pro', 'Wearable activity and notification monitor', 249.99, 110.00, 0.150, TRUE),
((SELECT id FROM categories WHERE name = 'Electronics'), 'SKU-ELEC-HEAD-02', 'Wireless Noise Canceling Headphones', 'Over-ear ultimate acoustics audio system', 349.99, 150.00, 0.350, TRUE),
((SELECT id FROM categories WHERE name = 'Apparel and Fashion'), 'SKU-AP-HOOD-01', 'Heavyweight Organic Cotton Hoodie', 'Eco-friendly comfortable unisex casual wear', 79.99, 25.00, 0.700, TRUE),
((SELECT id FROM categories WHERE name = 'Home and Living'), 'SKU-HOME-DESK-01', 'Ergonomic Wooden Standing Desk', 'Dual-motor heights-adjustable standing work table', 599.99, 280.00, 32.500, TRUE),
((SELECT id FROM categories WHERE name = 'Office Supplies'), 'SKU-OFF-NOTE-01', 'Classic Lined Bullet Journal', 'Premium fountain-pen friendly leather notebook', 19.99, 4.50, 0.400, TRUE);

INSERT INTO inventories (product_id, quantity, low_stock_threshold, warehouse_location)
VALUES 
((SELECT id FROM products WHERE sku = 'SKU-ELEC-SMART-01'), 250, 20, 'Warehouse A - Row 12 - Shelf C'),
((SELECT id FROM products WHERE sku = 'SKU-ELEC-HEAD-02'), 120, 15, 'Warehouse A - Row 12 - Shelf D'),
((SELECT id FROM products WHERE sku = 'SKU-AP-HOOD-01'), 450, 40, 'Warehouse B - Row 04 - Shelf A'),
((SELECT id FROM products WHERE sku = 'SKU-HOME-DESK-01'), 45, 5, 'Warehouse C - Row 01 - Shelf B'),
((SELECT id FROM products WHERE sku = 'SKU-OFF-NOTE-01'), 1000, 100, 'Warehouse B - Row 08 - Shelf F');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, metadata, registration_ip)
VALUES 
('John', 'Doe', 'john.doe@gmail.com', '1234567890', 150, '{"preferred_payment": "Credit Card", "subscriber": true}'::json, '192.168.1.101'),
('Jane', 'Smith', 'jane.smith@yahoo.com', '0987654321', 320, '{"preferred_payment": "PayPal", "subscriber": true}'::json, '192.168.1.102'),
('Robert', 'Johnson', 'robert.johnson@outlook.com', NULL, 45, '{"preferred_payment": "Apple Pay", "subscriber": false}'::json, '10.0.0.5'),
('Emily', 'Davis', 'emily.davis@icloud.com', '5554443333', 0, '{"preferred_payment": "Credit Card", "subscriber": false}'::json, '172.16.25.4');

INSERT INTO orders (customer_id, employee_id, status, shipping_address, total_amount)
VALUES 
(
    (SELECT id FROM customers WHERE email = 'john.doe@gmail.com'),
    (SELECT id FROM employees WHERE email = 'alice.smith@corporate.com'),
    'Delivered',
    '123 Elm St, Springfield, OR',
    0.00
),
(
    (SELECT id FROM customers WHERE email = 'jane.smith@yahoo.com'),
    (SELECT id FROM employees WHERE email = 'alice.smith@corporate.com'),
    'Shipped',
    '456 Pine Rd, Seattle, WA',
    0.00
),
(
    (SELECT id FROM customers WHERE email = 'robert.johnson@outlook.com'),
    (SELECT id FROM employees WHERE email = 'ethan.hunt@corporate.com'),
    'Processing',
    '789 Oak Ave, Austin, TX',
    0.00
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, item_total)
VALUES 
(
    (SELECT id FROM orders LIMIT 1 OFFSET 0), 
    (SELECT id FROM products WHERE sku = 'SKU-ELEC-SMART-01'), 
    1, 
    249.99, 
    10.00, 
    (1 * 249.99 * (1.00 - 10.00 / 100.00))
),
(
    (SELECT id FROM orders LIMIT 1 OFFSET 0), 
    (SELECT id FROM products WHERE sku = 'SKU-OFF-NOTE-01'), 
    5, 
    19.99, 
    0.00, 
    (5 * 19.99 * (1.00 - 0.00 / 100.00))
),
(
    (SELECT id FROM orders LIMIT 1 OFFSET 1), 
    (SELECT id FROM products WHERE sku = 'SKU-HOME-DESK-01'), 
    2, 
    599.99, 
    5.00, 
    (2 * 599.99 * (1.00 - 5.00 / 100.00))
),
(
    (SELECT id FROM orders LIMIT 1 OFFSET 2), 
    (SELECT id FROM products WHERE sku = 'SKU-ELEC-HEAD-02'), 
    1, 
    349.99, 
    15.00, 
    (1 * 349.99 * (1.00 - 15.00 / 100.00))
),
(
    (SELECT id FROM orders LIMIT 1 OFFSET 2), 
    (SELECT id FROM products WHERE sku = 'SKU-AP-HOOD-01'), 
    3, 
    79.99, 
    0.00, 
    (3 * 79.99 * (1.00 - 0.00 / 100.00))
);

UPDATE orders o
SET total_amount = COALESCE(
    (SELECT SUM(oi.item_total) FROM order_items oi WHERE oi.order_id = o.id), 
    0.00
);

INSERT INTO audit_logs (table_name, action, old_values, new_values)
VALUES 
('departments', 'INITIAL_MIGRATION_SEED', NULL, '{"status": "initialized", "tables_created": 9, "timestamp": "2024-01-01"}'::json),
('employees', 'INITIAL_MIGRATION_SEED', NULL, '{"status": "initialized", "records_count": 5}'::json);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

GRANT SELECT ON employee_performance_report TO migration_readonly_user, migration_readwrite_user;
GRANT SELECT ON order_financial_summary TO migration_readonly_user, migration_readwrite_user;
GRANT SELECT ON customer_value_segmentation TO migration_readonly_user, migration_readwrite_user;