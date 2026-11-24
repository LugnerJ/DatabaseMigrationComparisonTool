DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_sales_analytics;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    loyalty_points INT DEFAULT 0,
    metadata JSONB,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    change_details TEXT
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferred_contact_method VARCHAR(50) DEFAULT 'Email';
ALTER TABLE employees ADD COLUMN department VARCHAR(100) DEFAULT 'Sales';
ALTER TABLE orders ADD COLUMN order_notes VARCHAR(1000);
ALTER TABLE order_items ADD COLUMN tax_rate NUMERIC(4, 2) DEFAULT 0.00;

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, metadata, preferred_contact_method) VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890', 150, '{"tier": "Gold", "preferences": {"newsletter": true}}', 'Email'),
('Jane', 'Smith', 'jane.smith@example.com', '234-567-8901', 320, '{"tier": "Platinum", "preferences": {"newsletter": false}}', 'Phone'),
('Robert', 'Johnson', 'robert.j@example.com', '345-678-9012', 50, '{"tier": "Silver", "preferences": {"newsletter": true}}', 'Email'),
('Emily', 'Davis', 'emily.davis@example.com', '456-789-0123', 0, '{"tier": "Bronze", "preferences": {"newsletter": false}}', 'Email'),
('Michael', 'Wilson', 'michael.w@example.com', '567-890-1234', 500, '{"tier": "Platinum", "preferences": {"newsletter": true}}', 'Phone');

INSERT INTO employees (first_name, last_name, email, job_title, salary, hire_date, department) VALUES
('Alice', 'Green', 'alice.green@company.com', 'Sales Representative', 48000.00, '2021-03-15', 'Sales Outside'),
('Bob', 'White', 'bob.white@company.com', 'Senior Account Manager', 75000.00, '2019-06-01', 'Enterprise Sales'),
('Charlie', 'Brown', 'charlie.brown@company.com', 'Sales Support Specialist', 40000.00, '2022-01-10', 'Sales Support');

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and hardware components'),
('Apparel', 'Clothing, footwear, and wearable accessories'),
('Home & Kitchen', 'Furniture, appliances, and home decor'),
('Books', 'Physical books, guides, and informative e-books');

INSERT INTO products (category_id, product_name, sku, price, stock_quantity, is_active) VALUES
(1, 'Smartphone Alpha', 'ELEC-PH-001', 699.99, 50, TRUE),
(1, 'Wireless Headphones', 'ELEC-HP-002', 149.99, 120, TRUE),
(2, 'Leather Jacket', 'CLOTH-JK-001', 199.99, 15, TRUE),
(2, 'Running Shoes', 'CLOTH-SH-002', 89.99, 45, TRUE),
(3, 'Smart Coffee Maker', 'HOME-CM-001', 129.99, 8, TRUE),
(4, 'SQL Database Design Guide', 'BOOK-DB-001', 49.99, 200, TRUE);

INSERT INTO orders (customer_id, employee_id, order_date, status, shipping_address, total_amount, order_notes) VALUES
(1, 1, '2023-10-01 10:30:00', 'Shipped', '123 Elm St, Springfield', 849.98, 'Please deliver before 5 PM'),
(2, 2, '2023-10-02 11:15:00', 'Shipped', '456 Oak St, Metropolis', 239.98, 'Leave on front porch'),
(3, 1, '2023-10-03 14:00:00', 'Pending', '789 Pine St, Gotham', 49.99, 'Signature required'),
(4, 3, '2023-10-04 09:45:00', 'Cancelled', '101 Maple Ave, Star City', 0.00, 'Customer cancelled order prior to dispatch'),
(5, 2, '2023-10-05 16:30:00', 'Delivered', '202 Birch Rd, Central City', 1049.96, 'Gift wrap requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, tax_rate) VALUES
(1, 1, 1, 699.99, 0.00, 5.00),
(1, 2, 1, 149.99, 0.00, 5.00),
(2, 2, 1, 149.99, 10.00, 8.00),
(2, 4, 1, 89.99, 0.00, 8.00),
(3, 6, 1, 49.99, 0.00, 0.00),
(5, 1, 1, 699.99, 5.00, 10.00),
(5, 3, 1, 199.99, 0.00, 10.00),
(5, 5, 1, 129.99, 0.00, 10.00),
(5, 6, 1, 49.99, 0.00, 10.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, change_details) VALUES
('customers', 'INSERT_BULK', 0, 'Bulk initialization of customer base with tier classification.'),
('employees', 'INSERT_BULK', 0, 'Bulk initialization of staff members.'),
('categories', 'INSERT_BULK', 0, 'Default catalogs imported.'),
('products', 'INSERT_BULK', 0, 'Stock setup for current product catalogs.'),
('orders', 'INSERT_BULK', 0, 'Backlog order transactions processed.');

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.loyalty_points,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.loyalty_points;

CREATE VIEW product_sales_analytics AS
SELECT
    p.product_id,
    p.product_name,
    p.sku,
    cat.category_name,
    p.price AS current_price,
    p.stock_quantity,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)), 0.00) AS total_revenue,
    CASE
        WHEN p.stock_quantity = 0 THEN 'Out of Stock'
        WHEN p.stock_quantity < 10 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS stock_status
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.sku, cat.category_name, p.price, p.stock_quantity;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT ON TABLE customers TO app_read_user;
GRANT SELECT ON TABLE employees TO app_read_user;
GRANT SELECT ON TABLE categories TO app_read_user;
GRANT SELECT ON TABLE products TO app_read_user;
GRANT SELECT ON TABLE orders TO app_read_user;
GRANT SELECT ON TABLE order_items TO app_read_user;
GRANT SELECT ON TABLE audit_logs TO app_read_user;
GRANT SELECT ON TABLE customer_order_summary TO app_read_user;
GRANT SELECT ON TABLE product_sales_analytics TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_write_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_write_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_write_user;