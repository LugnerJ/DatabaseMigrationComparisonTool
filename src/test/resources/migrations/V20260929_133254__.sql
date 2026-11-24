DROP VIEW IF EXISTS order_details_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_first_name VARCHAR(100),
    contact_last_name VARCHAR(100),
    contact_email VARCHAR(255) UNIQUE,
    contact_phone VARCHAR(50),
    billing_address TEXT,
    shipping_address TEXT,
    credit_limit NUMERIC(12, 2) DEFAULT 50000.00,
    is_tax_exempt BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id),
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_point INT DEFAULT 10,
    last_stock_take TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(200),
    ship_address TEXT,
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_status VARCHAR(50) DEFAULT 'In Transit',
    notes TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(6, 2) DEFAULT 0.00;

INSERT INTO departments (department_name, budget) VALUES 
('Sales and Marketing', 250000.00 + (15 * 5000.00)),
('Research and Development', 500000.00 - (100 * 250.00)),
('Logistics and Shipping', 150000.00 * 1.15),
('Human Resources', 80000.00 + COALESCE(NULL, 5000.00));

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.com', '+1-555-0192', '2020-01-15'::DATE, 'VP of Sales', 125000.00, 1),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '+1-555-0193', '2020-03-01'::DATE, 'R&D Director', 140000.00, 2),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '+1-555-0194', '2021-06-01'::DATE, 'Logistics Manager', 85000.00, 3);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, manager_id, department_id) VALUES
('David', 'Miller', 'david.miller@enterprise.com', '+1-555-0195', '2021-08-15'::DATE, 'Sales Executive', 65000.00, 1, 1),
('Eva', 'Davis', 'eva.davis@enterprise.com', '+1-555-0196', '2022-01-10'::DATE, 'Software Engineer', 95000.00, 2, 2),
('Frank', 'Wilson', 'frank.wilson@enterprise.com', '+1-555-0197', '2022-05-18'::DATE, 'Logistics Coordinator', 55000.00, 3, 3);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, contact_email, contact_phone, billing_address, shipping_address, credit_limit, is_tax_exempt) VALUES
('Acme Corporation', 'John', 'Doe', 'john.doe@acme.com', '+1-800-555-0111', '123 Industrial Way, Corporate Town', '123 Industrial Way, Corporate Town', 100000.00, FALSE),
('Globex Corporation', 'Hank', 'Scorpio', 'hank@globex.com', '+1-800-555-0222', '1 Cypress Creek Road, Oregon', '1 Cypress Creek Road, Oregon', 250000.00, TRUE),
('Initech LLC', 'Peter', 'Gibbons', 'peter@initech.com', '+1-800-555-0333', '4120 Freemont Ave, Austin, TX', '4120 Freemont Ave, Austin, TX', 45000.00, FALSE);

INSERT INTO products (sku, product_name, description, category, unit_price, cost_price, weight_kg) VALUES
('SKU-WIDGET-01', 'Super Widget', 'A widget that does everything.', 'Gadgets', 49.99, 15.50, 1.25),
('SKU-GADGET-02', 'Mega Gadget', 'An advanced gadget for heavy tasks.', 'Gadgets', 149.99, 45.00, 5.50),
('SKU-SENS-003', 'Proximity Sensor X', 'High precision proximity sensor.', 'Electronics', 29.99, 9.10, 0.15),
('SKU-CABLE-04', 'Fiber Optic Cable 10m', 'High-speed data transfer cable.', 'Cables', 19.99, 4.50, 0.45);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, quantity_reserved, reorder_point) VALUES
(1, 'Aisle 3, Shelf A', 500, 25, 50),
(2, 'Aisle 3, Shelf B', 120, 10, 20),
(3, 'Aisle 5, Shelf C', 1000, 150, 100),
(4, 'Aisle 1, Shelf D', 300, 5, 40);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, status, freight_charge, ship_name, ship_address, ship_city, ship_postal_code, ship_country) VALUES
(1, 4, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '6 days', 'Shipped', 45.50, 'Acme Corp HQ', '123 Industrial Way', 'Corporate Town', '90210', 'USA'),
(2, 4, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '1 days', 'Shipped', 120.00, 'Globex Bunker', '1 Cypress Creek Road', 'Cypress Creek', '97401', 'USA'),
(3, 4, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 'Pending', 15.00, 'Initech HQ', '4120 Freemont Ave', 'Austin', '78701', 'USA');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage, tax_rate) VALUES
(1, 1, 10, 49.99, 5.00, 8.25),
(1, 3, 50, 29.99, 10.00, 8.25),
(2, 2, 5, 149.99, 0.00, 0.00),
(2, 4, 100, 19.99, 15.00, 0.00),
(3, 1, 2, 49.99, 0.00, 8.25);

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, estimated_delivery, actual_delivery, shipping_status, notes) VALUES
(1, 'FedEx', 'TRK1234567890', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '6 days', 'Delivered', 'Delivered ahead of schedule'),
(2, 'DHL Express', 'TRK9876543210', CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '1 days', 'Delivered', 'Delivered directly to Hank Scorpio');

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values)
SELECT 
    'products' AS table_name,
    'INSERT' AS operation,
    product_id,
    NULL AS old_values,
    'SKU: ' || sku || ' | Name: ' || product_name || ' | Price: ' || unit_price::TEXT || ' | Cost: ' || cost_price::TEXT AS new_values
FROM products;

UPDATE inventory
SET quantity_on_hand = quantity_on_hand - 5,
    last_stock_take = CURRENT_TIMESTAMP
WHERE product_id IN (
    SELECT product_id FROM products WHERE category = 'Gadgets'
);

CREATE VIEW order_details_summary AS
SELECT 
    o.order_id,
    o.order_date,
    c.company_name AS customer_name,
    c.credit_limit,
    e.first_name || ' ' || e.last_name AS sales_representative,
    d.department_name,
    COUNT(oi.order_item_id) AS total_distinct_items,
    SUM(oi.quantity) AS total_quantity_ordered,
    SUM(oi.quantity * oi.unit_price) AS gross_amount,
    SUM((oi.quantity * oi.unit_price) * (oi.discount_percentage / 100.00)) AS total_discount,
    SUM((oi.quantity * oi.unit_price) * (1.00 - (oi.discount_percentage / 100.00)) * (1.00 + (oi.tax_rate / 100.00))) + COALESCE(o.freight_charge, 0.00) AS net_amount_with_tax,
    COALESCE(
        CASE 
            WHEN o.shipped_date IS NULL THEN 'Not Shipped'
            WHEN o.shipped_date <= o.required_date THEN 'On Time'
            ELSE 'Delayed'
        END, 'Unknown'
    ) AS shipping_status_classification,
    EXTRACT(DAY FROM (o.shipped_date - o.order_date)) AS processing_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN employees e ON o.employee_id = e.employee_id
LEFT JOIN departments d ON e.department_id = d.department_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, c.company_name, c.credit_limit, e.first_name, e.last_name, d.department_name, o.shipped_date, o.required_date, o.freight_charge;

REVOKE ALL ON TABLE audit_logs FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE departments FROM PUBLIC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE orders TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory TO migration_analyst;
GRANT SELECT ON TABLE customers TO migration_analyst;
GRANT SELECT ON order_details_summary TO migration_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_analyst;

GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE inventory TO migration_readonly;
GRANT SELECT ON order_details_summary TO migration_readonly;