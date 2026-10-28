DROP VIEW IF EXISTS view_product_performance;
DROP VIEW IF EXISTS view_order_details;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS erp_analyst;
DROP USER IF EXISTS erp_manager;
DROP USER IF EXISTS erp_application;

CREATE USER erp_application WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) DEFAULT 100000.00 NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE DEFAULT CURRENT_DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    postal_code VARCHAR(15),
    country VARCHAR(50) DEFAULT 'United States' NOT NULL,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    is_vip BOOLEAN DEFAULT FALSE NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    category_id INTEGER REFERENCES categories(category_id),
    price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipping_address TEXT NOT NULL,
    order_status VARCHAR(30) DEFAULT 'Pending' NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    sales_rep_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    change_quantity INTEGER NOT NULL,
    log_reason VARCHAR(100) NOT NULL,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    logged_by_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery DATE,
    actual_delivery DATE,
    shipping_status VARCHAR(50) DEFAULT 'Shipped' NOT NULL
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    review_text TEXT,
    review_date DATE DEFAULT CURRENT_DATE NOT NULL
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN internal_remarks VARCHAR(255) DEFAULT 'None';

INSERT INTO departments (department_name, budget, is_active) VALUES
('Executive Management', 1500000.00, TRUE),
('Sales & Marketing', 800000.00, TRUE),
('Inventory & Procurement', 500000.00, TRUE),
('Customer Support', 300000.00, TRUE);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, manager_id) VALUES
('Alice', 'Smith', 'alice.smith@corporate.com', '555-0100', '2020-01-15', 120000.00, 1, NULL);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, manager_id) VALUES
('Bob', 'Johnson', 'bob.johnson@corporate.com', '555-0101', '2021-03-22', 85000.00, 2, 1),
('Charlie', 'Brown', 'charlie.brown@corporate.com', '555-0102', '2022-06-01', 60000.00, 3, 1);

INSERT INTO customers (first_name, last_name, email, phone, postal_code, country, loyalty_points, is_vip) VALUES
('John', 'Doe', 'john.doe@gmail.com', '555-1234', '90210', 'United States', 150, TRUE),
('Jane', 'Miller', 'jane.miller@yahoo.com', '555-5678', 'SW1A', 'United Kingdom', 50, FALSE),
('Aris', 'Papadopoulos', 'aris.pap@outlook.com', '555-9012', '10551', 'Greece', 320, TRUE);

INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Electronics', 'Devices, gadgets, and hardware accessories', NULL);

INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Smartphones', 'Mobile cellular devices', 1),
('Laptops', 'Portable personal computers', 1);

INSERT INTO products (sku, product_name, description, category_id, price, cost_price, quantity_in_stock, reorder_level) VALUES
('SKU-PHN-X10', 'Apex Phone X10', 'Flagship smartphone with advanced triple-lens camera system', 2, 999.99, 450.00, 120, 15),
('SKU-LAP-P15', 'Quantum Book Pro 15', 'High-performance workstation for software development and design', 3, 1499.99, 800.00, 45, 10);

INSERT INTO orders (customer_id, order_date, shipping_address, order_status, total_amount, sales_rep_id) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '10 days', '123 Luxury Ave, Beverly Hills, CA 90210', 'Delivered', 2499.98, 2),
(2, CURRENT_TIMESTAMP - INTERVAL '5 days', '456 High St, London, SW1A', 'Shipped', 999.99, 2);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 999.99, 0.00),
(1, 2, 1, 1499.99, 0.00),
(2, 1, 1, 999.99, 0.00);

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, estimated_delivery, actual_delivery, shipping_status) VALUES
(1, 'GlobalExpress', 'GE123456789US', CURRENT_DATE - INTERVAL '6 days', CURRENT_DATE - INTERVAL '7 days', 'Delivered'),
(2, 'SwiftPost', 'SP987654321UK', CURRENT_DATE + INTERVAL '2 days', NULL, 'In Transit');

INSERT INTO customer_reviews (customer_id, product_id, rating, review_text) VALUES
(1, 1, 5, 'Absolutely spectacular screen brightness and incredible camera resolution!'),
(2, 1, 4, 'Solid build quality but the battery life could be slightly improved for this price range.');

CREATE VIEW view_order_details AS
SELECT 
    o.order_id,
    o.order_date,
    o.order_status,
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email AS customer_email,
    c.is_vip,
    SUM(oi.quantity) AS total_items_count,
    o.total_amount,
    COALESCE(CONCAT(e.first_name, ' ', e.last_name), 'Unassigned') AS sales_representative,
    sd.carrier_name,
    sd.tracking_number,
    sd.shipping_status,
    (o.total_amount * 0.08) AS calculated_tax_amount,
    (o.total_amount + (o.total_amount * 0.08)) AS grand_total_with_tax
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN employees e ON o.sales_rep_id = e.employee_id
LEFT JOIN shipping_details sd ON o.order_id = sd.order_id
GROUP BY 
    o.order_id, 
    o.order_date, 
    o.order_status, 
    c.customer_id, 
    c.first_name, 
    c.last_name, 
    c.email, 
    c.is_vip, 
    o.total_amount, 
    e.first_name, 
    e.last_name, 
    sd.carrier_name, 
    sd.tracking_number, 
    sd.shipping_status;

CREATE VIEW view_product_performance AS
SELECT 
    p.product_id,
    p.sku,
    p.product_name,
    cat.category_name,
    p.price,
    p.cost_price,
    (p.price - p.cost_price) AS unit_margin,
    CASE 
        WHEN p.cost_price > 0 THEN ROUND(((p.price - p.cost_price) / p.cost_price) * 100, 2)
        ELSE 0.00
    END AS margin_percentage,
    p.quantity_in_stock,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 0.00) AS net_profit,
    (COALESCE(SUM(oi.quantity * (oi.unit_price - p.cost_price)), 0.00) - COALESCE((SELECT SUM(cr.rating * 10.0) FROM customer_reviews cr WHERE cr.product_id = p.product_id), 0.00)) AS feedback_adjusted_index
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY 
    p.product_id, 
    p.sku, 
    p.product_name, 
    cat.category_name, 
    p.price, 
    p.cost_price, 
    p.quantity_in_stock;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO erp_manager;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_manager;

GRANT SELECT, INSERT, UPDATE ON orders TO erp_application;
GRANT SELECT, INSERT, UPDATE ON order_items TO erp_application;
GRANT SELECT, INSERT, UPDATE ON customers TO erp_application;
GRANT SELECT, INSERT, UPDATE ON shipping_details TO erp_application;
GRANT SELECT, INSERT, UPDATE ON customer_reviews TO erp_application;
GRANT SELECT, UPDATE ON products TO erp_application;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_application;