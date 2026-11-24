DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS admin_operator;

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_operator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_rating INTEGER,
    meta_data JSONB,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(30),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_state VARCHAR(100),
    address_zip VARCHAR(20),
    address_country VARCHAR(100) DEFAULT 'USA',
    is_preferred BOOLEAN NOT NULL DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(id),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(id),
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    employee_id INTEGER REFERENCES employees(id),
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_method VARCHAR(50),
    freight_charge NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    billing_address_street VARCHAR(255),
    billing_address_city VARCHAR(100),
    billing_address_state VARCHAR(100),
    billing_address_zip VARCHAR(20),
    billing_address_country VARCHAR(100) DEFAULT 'USA',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

INSERT INTO departments (name, code, budget, description) VALUES
('Executive', 'EXEC', 1250000.00, 'Executive leadership and company-wide strategic decision making'),
('Human Resources', 'HR', 350000.00, 'Employee onboarding, relations, recruitment, and organizational development'),
('Research and Development', 'RD', 2500000.00, 'Core product development, innovation, and technological research engineering'),
('Sales and Marketing', 'SALES', 1800000.00, 'Customer acquisition, brand management, lead generation, and outbound marketing'),
('Customer Support', 'SUPP', 600000.00, 'Post-sale customer assistance, technical troubleshooting, and retention operations');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, performance_rating, meta_data)
VALUES
((SELECT id FROM departments WHERE code = 'EXEC'), 'Alice', 'Smith', 'alice.smith@company.com', '555-0101', '2020-01-15', 'CEO', 250000.00, 5, '{"office": "Suite A", "parking_space": 1}'::jsonb),
((SELECT id FROM departments WHERE code = 'EXEC'), 'Bob', 'Jones', 'bob.jones@company.com', '555-0102', '2020-02-01', 'CFO', 180000.00, 4, '{"office": "Suite B", "parking_space": 2}'::jsonb),
((SELECT id FROM departments WHERE code = 'RD'), 'Charlie', 'Brown', 'charlie.brown@company.com', '555-0201', '2021-06-10', 'Principal Engineer', 150000.00, 5, '{"github": "cbrown", "languages": ["Go", "Rust", "SQL"]}'::jsonb),
((SELECT id FROM departments WHERE code = 'RD'), 'Diana', 'Prince', 'diana.prince@company.com', '555-0202', '2022-03-15', 'Senior Developer', 120000.00, 4, '{"github": "diana_p", "languages": ["TypeScript", "Python"]}'::jsonb),
((SELECT id FROM departments WHERE code = 'SALES'), 'Evan', 'Wright', 'evan.wright@company.com', '555-0301', '2021-11-01', 'Sales Director', 110000.00, 3, '{"region": "North America"}'::jsonb),
((SELECT id FROM departments WHERE code = 'SUPP'), 'Fiona', 'Gallagher', 'fiona.g@company.com', '555-0401', '2023-01-10', 'Support Lead', 75000.00, 4, '{"shift": "day"}'::jsonb);

INSERT INTO customers (first_name, last_name, email, phone, address_street, address_city, address_state, address_zip, is_preferred) VALUES
('John', 'Doe', 'john.doe@gmail.com', '555-1001', '123 Elm St', 'Springfield', 'IL', '62701', true),
('Jane', 'Miller', 'jane.miller@yahoo.com', '555-1002', '456 Oak Ave', 'Metropolis', 'IL', '62960', true),
('Robert', 'Taylor', 'robert.t@outlook.com', '555-1003', '789 Pine Rd', 'Gotham', 'NY', '10001', false),
('Emily', 'Davis', 'emily.davis@icloud.com', '555-1004', '321 Maple Dr', 'Star City', 'CA', '90210', false);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Sophisticated electronics devices, high-end gadgets, and general accessories'),
('Software', 'Enterprise and consumer application licenses, cloud subscriptions, and software packs'),
('Office Supplies', 'Standard stationary, high-end ergonomic desks, mesh chairs, and utility storage units');

INSERT INTO products (category_id, sku, name, description, price, cost, stock_quantity, reorder_level) VALUES
((SELECT id FROM categories WHERE name = 'Electronics'), 'ELEC-LTP-01', 'Quantum Laptop Pro', 'High-performance processing laptop with 32GB RAM and 1TB SSD storage', 1499.99, 950.00, 50, 10),
((SELECT id FROM categories WHERE name = 'Electronics'), 'ELEC-MNT-02', 'UltraWide 34 Inch Monitor', '34-inch curved workspace monitor featuring 144Hz refresh rate capability', 449.99, 280.00, 30, 5),
((SELECT id FROM categories WHERE name = 'Software'), 'SOFT-OS-11', 'SysOS 11 Enterprise', 'Full features operating system license built for mid to large enterprise deployment', 199.99, 50.00, 100, 20),
((SELECT id FROM categories WHERE name = 'Office Supplies'), 'OFF-CH-88', 'Ergonomic Mesh Chair', 'Full ergonomic adjustable office chair with dynamic lumbar support mechanisms', 299.99, 150.00, 4, 5);

INSERT INTO orders (customer_id, employee_id, status, freight_charge, billing_address_street, billing_address_city, billing_address_state, billing_address_zip) VALUES
(
    (SELECT id FROM customers WHERE email = 'john.doe@gmail.com'),
    (SELECT id FROM employees WHERE email = 'evan.wright@company.com'),
    'Completed',
    25.00,
    '123 Elm St', 'Springfield', 'IL', '62701'
),
(
    (SELECT id FROM customers WHERE email = 'jane.miller@yahoo.com'),
    (SELECT id FROM employees WHERE email = 'evan.wright@company.com'),
    'Processing',
    15.50,
    '456 Oak Ave', 'Metropolis', 'IL', '62960'
),
(
    (SELECT id FROM customers WHERE email = 'robert.t@outlook.com'),
    NULL,
    'Pending',
    0.00,
    '789 Pine Rd', 'Gotham', 'NY', '10001'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage, tax_rate) VALUES
(1, (SELECT id FROM products WHERE sku = 'ELEC-LTP-01'), 1, 1499.99, 5.00, 8.00),
(1, (SELECT id FROM products WHERE sku = 'ELEC-MNT-02'), 2, 449.99, 0.00, 8.00),
(2, (SELECT id FROM products WHERE sku = 'SOFT-OS-11'), 5, 199.99, 10.00, 5.00),
(3, (SELECT id FROM products WHERE sku = 'OFF-CH-88'), 1, 299.99, 0.00, 6.00);

WITH order_totals AS (
    SELECT
        oi.order_id,
        SUM(
            (oi.quantity * oi.unit_price) * (1.00 - (oi.discount_percentage / 100.00)) * (1.00 + (oi.tax_rate / 100.00))
        ) AS calculated_total
    FROM order_items oi
    GROUP BY oi.order_id
)
UPDATE orders o
SET total_amount = ot.calculated_total + o.freight_charge
FROM order_totals ot
WHERE o.id = ot.order_id;

INSERT INTO audit_logs (table_name, operation_type, record_id, details)
SELECT
    'orders' AS table_name,
    'MIGRATION_INITIAL_CALC' AS operation_type,
    o.id AS record_id,
    'Calculated total amount updated to ' || o.total_amount || ' including freight of ' || o.freight_charge AS details
FROM orders o;

WITH stock_updates AS (
    SELECT
        p.id AS product_id,
        CASE
            WHEN p.stock_quantity < p.reorder_level THEN p.reorder_level * 3
            ELSE 0
        END AS ordered_quantity
    FROM products p
)
UPDATE products p
SET stock_quantity = p.stock_quantity + su.ordered_quantity
FROM stock_updates su
WHERE p.id = su.product_id AND su.ordered_quantity > 0;

INSERT INTO audit_logs (table_name, operation_type, record_id, details)
SELECT
    'products' AS table_name,
    'AUTO_REPLENISHMENT' AS operation_type,
    p.id AS record_id,
    'Triggered automatic reorder sequence. New physical stock levels verified at ' || p.stock_quantity AS details
FROM products p
WHERE p.sku = 'OFF-CH-88';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_operator;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_operator;