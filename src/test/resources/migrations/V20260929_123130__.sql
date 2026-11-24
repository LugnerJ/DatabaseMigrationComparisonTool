DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    shipping_street VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_zip VARCHAR(20) NOT NULL,
    billing_street VARCHAR(255) NOT NULL,
    billing_city VARCHAR(100) NOT NULL,
    billing_state VARCHAR(100) NOT NULL,
    billing_zip VARCHAR(20) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    cost NUMERIC(12, 2) NOT NULL CHECK (cost >= 0.00),
    weight_lbs NUMERIC(8, 2) DEFAULT 0.00 CHECK (weight_lbs >= 0.00),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending' CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    subtotal_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (subtotal_amount >= 0.00),
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (tax_amount >= 0.00),
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (shipping_amount >= 0.00),
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0.00),
    tracking_number VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT,
    product_id BIGINT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_percent NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount_percent >= 0.00 AND discount_percent <= 100.00)
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT,
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    quantity_reserved INTEGER NOT NULL DEFAULT 0 CHECK (quantity_reserved >= 0),
    reorder_threshold INTEGER NOT NULL DEFAULT 10 CHECK (reorder_threshold >= 0),
    last_restocked_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0.00),
    office_location VARCHAR(255) NOT NULL
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER,
    job_title VARCHAR(100) NOT NULL,
    base_salary NUMERIC(12, 2) NOT NULL CHECK (base_salary > 0.00),
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE salaries (
    salary_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT,
    amount NUMERIC(12, 2) NOT NULL CHECK (amount > 0.00),
    effective_date DATE NOT NULL,
    payment_frequency VARCHAR(50) DEFAULT 'Monthly' NOT NULL CHECK (payment_frequency IN ('Weekly', 'Bi-Weekly', 'Monthly', 'Annually'))
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id BIGINT NOT NULL,
    old_values_text TEXT,
    new_values_text TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;
ALTER TABLE inventory ADD CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE;
ALTER TABLE salaries ADD CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE;

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_salaries_employee_id ON salaries(employee_id);

INSERT INTO customers (first_name, last_name, email, phone_number, shipping_street, shipping_city, shipping_state, shipping_zip, billing_street, billing_city, billing_state, billing_zip) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', '123 Pine St', 'Seattle', 'WA', '98101', '123 Pine St', 'Seattle', 'WA', '98101'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', '456 Oak Ave', 'Portland', 'OR', '97201', '456 Oak Ave', 'Portland', 'OR', '97201'),
('Robert', 'Johnson', 'robert.j@example.com', '555-0102', '789 Maple Rd', 'San Francisco', 'CA', '94102', '789 Maple Rd', 'San Francisco', 'CA', '94102'),
('Emily', 'Davis', 'emily.davis@example.com', '555-0103', '101 Cedar Ln', 'Austin', 'TX', '78701', '101 Cedar Ln', 'Austin', 'TX', '78701'),
('Michael', 'Wilson', 'michael.w@example.com', '555-0104', '202 Birch Dr', 'Denver', 'CO', '80201', '202 Birch Dr', 'Denver', 'CO', '80201');

INSERT INTO products (sku, product_name, description, price, cost, weight_lbs) VALUES
('PROD-001', 'SuperWidget', 'A high-performance widget for advanced industrial processing and manufacturing automation', 199.99, 85.50, 4.50),
('PROD-002', 'MegaGigaGadget', 'The ultimate consumer electronic companion with built-in neural processing capabilities', 599.99, 250.00, 1.20),
('PROD-003', 'HyperBolt-X', 'Ultra-durable titanium alloy bolts designed for deep aerospace structural Integrity requirements', 12.50, 3.10, 0.15),
('PROD-004', 'EcoPowerStation', 'Portable solar-powered generation unit delivering high efficiency backup electricity solutions', 1299.00, 580.00, 35.00),
('PROD-005', 'QuantumCable', 'Superconducting communication line optimal for zero-latency networking applications', 45.00, 15.00, 0.75);

INSERT INTO departments (department_name, budget, office_location) VALUES
('Engineering', 1500000.00, 'Building A, Floor 3'),
('Sales & Marketing', 850000.00, 'Building B, Floor 2'),
('Operations & Logistics', 600000.00, 'Warehouse West, Suite 100'),
('Human Resources', 300000.00, 'Building A, Floor 1');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title, base_salary) VALUES
('Alice', 'Thompson', 'alice.t@company.corp', '2021-03-15', 1, 'Senior Software Engineer', 135000.00),
('Bob', 'Miller', 'bob.m@company.corp', '2022-06-01', 1, 'QA Automation Architect', 115000.00),
('Charlie', 'Green', 'charlie.g@company.corp', '2020-01-10', 2, 'Director of Global Sales', 160000.00),
('Diana', 'Prince', 'diana.p@company.corp', '2023-01-15', 3, 'Logistics Operations Lead', 90000.00),
('Evan', 'Wright', 'evan.w@company.corp', '2021-11-01', 4, 'HR Business Partner', 85000.00);

INSERT INTO orders (customer_id, order_date, status, subtotal_amount, tax_amount, shipping_amount, total_amount, tracking_number, notes) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '10 days', 'Delivered', 199.99, 199.99 * 0.08, 15.00, (199.99 + (199.99 * 0.08) + 15.00), 'TRK-98374982', 'Customer requested contactless front door delivery'),
(2, CURRENT_TIMESTAMP - INTERVAL '5 days', 'Shipped', 1212.50, 1212.50 * 0.08, 45.00, (1212.50 + (1212.50 * 0.08) + 45.00), 'TRK-10928301', 'Expedited shipping handled by regional carrier partner'),
(3, CURRENT_TIMESTAMP - INTERVAL '2 days', 'Processing', 599.99, 599.99 * 0.08, 0.00, (599.99 + (599.99 * 0.08) + 0.00), NULL, 'Apply corporate discount code manually if verification passes'),
(4, CURRENT_TIMESTAMP, 'Pending', 1344.00, 1344.00 * 0.08, 50.00, (1344.00 + (1344.00 * 0.08) + 50.00), NULL, 'Fragile cargo require special packing materials during transit');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(1, 1, 1, 199.99, 0.00),
(2, 2, 2, 599.99, 5.00),
(2, 3, 1, 12.50, 0.00),
(3, 2, 1, 599.99, 0.00),
(4, 4, 1, 1299.00, 0.00),
(4, 5, 1, 45.00, 0.00);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, quantity_reserved, reorder_threshold, last_restocked_at) VALUES
(1, 'WH-A-ROW12-SEC3', 150, 5, 20, CURRENT_TIMESTAMP - INTERVAL '30 days'),
(2, 'WH-A-ROW15-SEC1', 45, 12, 10, CURRENT_TIMESTAMP - INTERVAL '15 days'),
(3, 'WH-B-ROW02-SEC4', 1200, 150, 200, CURRENT_TIMESTAMP - INTERVAL '45 days'),
(4, 'WH-C-ROW05-SEC2', 15, 2, 5, CURRENT_TIMESTAMP - INTERVAL '5 days'),
(5, 'WH-B-ROW09-SEC1', 300, 25, 50, CURRENT_TIMESTAMP - INTERVAL '60 days');

INSERT INTO salaries (employee_id, amount, effective_date, payment_frequency) VALUES
(1, 11250.00, '2021-03-15', 'Monthly'),
(2, 9583.33, '2022-06-01', 'Monthly'),
(3, 13333.33, '2020-01-10', 'Monthly'),
(4, 7500.00, '2023-01-15', 'Monthly'),
(5, 7083.33, '2021-11-01', 'Monthly');

INSERT INTO audit_logs (table_name, operation, record_id, old_values_text, new_values_text, performed_by) VALUES
('customers', 'INSERT', 1, NULL, '{"first_name":"John","last_name":"Doe","email":"john.doe@example.com"}', 'migration_system'),
('products', 'INSERT', 1, NULL, '{"sku":"PROD-001","product_name":"SuperWidget","price":199.99}', 'migration_system'),
('employees', 'INSERT', 1, NULL, '{"first_name":"Alice","last_name":"Thompson","email":"alice.t@company.corp"}', 'migration_system');

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_app;

GRANT ALL PRIVILEGES ON TABLE customers, products, orders, order_items, inventory, departments, employees, salaries, audit_logs TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE customers, products, orders, order_items, inventory, departments, employees, salaries, audit_logs TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers, products, orders, order_items, inventory, audit_logs TO migration_app;
GRANT SELECT ON TABLE departments, employees, salaries TO migration_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;