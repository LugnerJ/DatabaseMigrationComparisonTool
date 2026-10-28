DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS readonly_analyst;
CREATE USER readonly_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(20) DEFAULT 'Standard',
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(employee_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    commission_pct NUMERIC(4, 2) DEFAULT 0.00,
    is_management BOOLEAN DEFAULT FALSE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(6, 2),
    dimensions VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    freight_charge NUMERIC(8, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    total_line_amount NUMERIC(12, 2)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    shipping_company VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    dispatch_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(30) DEFAULT 'Dispatched'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_details TEXT
);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, preferences) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0101', 'Gold', 150.50, 'Prefers email notifications for promotions and weekly newsletter.'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0202', 'Platinum', 1250.00, 'Prefers SMS alerts and fast shipping options on all electronics.'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0303', 'Silver', 45.00, 'Occasional buyer, interested in books and home decor items.'),
('Bob', 'Brown', 'bob.brown@example.com', '555-0404', 'Standard', 0.00, 'New customer, no specific preferences recorded yet in the system.');

INSERT INTO employees (manager_id, first_name, last_name, email, department, hire_date, salary, commission_pct, is_management) VALUES
(NULL, 'Michael', 'Scott', 'michael.scott@dunder.com', 'Management', '2015-03-15', 85000.00, 0.05, TRUE),
(1, 'Dwight', 'Schrute', 'dwight.schrute@dunder.com', 'Sales', '2017-06-01', 65000.00, 0.15, FALSE),
(1, 'Jim', 'Halpert', 'jim.halpert@dunder.com', 'Sales', '2018-04-12', 62000.00, 0.12, FALSE),
(1, 'Pam', 'Beesly', 'pam.beesly@dunder.com', 'Administration', '2018-09-01', 45000.00, 0.00, FALSE);

INSERT INTO categories (parent_category_id, category_name, description, is_active) VALUES
(NULL, 'Electronics', 'Devices, gadgets, and electronic components.', TRUE),
(1, 'Computers', 'Laptops, desktops, and computer accessories.', TRUE),
(1, 'Smartphones', 'Mobile phones and smartphone accessories.', TRUE),
(NULL, 'Books', 'Fiction, non-fiction, educational, and technical books.', TRUE);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, reorder_level, discontinued, weight_kg, dimensions) VALUES
(2, 'Pro Laptop 15', 'LAP-PRO-15-001', 1299.99, 45, 10, FALSE, 1.85, '35x24x2 cm'),
(2, 'Wireless Ergonomic Mouse', 'MOU-WIR-ERG-002', 49.99, 150, 25, FALSE, 0.12, '12x7x4 cm'),
(3, 'Ultra Phone 5G', 'PHN-ULT-5G-003', 899.00, 80, 15, FALSE, 0.20, '15x7x0.8 cm'),
(4, 'Advanced PostgreSQL Administration', 'BOK-PG-ADV-004', 59.99, 200, 30, FALSE, 0.85, '24x19x4 cm');

INSERT INTO orders (customer_id, employee_id, order_status, shipping_address, shipping_city, shipping_country, shipping_postal_code, freight_charge) VALUES
(1, 2, 'Processing', '123 Elm Street', 'Springfield', 'USA', '62701', 15.00),
(2, 3, 'Shipped', '456 Oak Avenue', 'Shelbyville', 'USA', '62702', 25.50),
(3, 2, 'Delivered', '789 Pine Road', 'Capital City', 'USA', '62703', 10.00);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_line_amount) VALUES
(1, 1, 1299.99, 1, 0.05, (1299.99 * 1) * (1.00 - 0.05)),
(1, 2, 49.99, 2, 0.00, (49.99 * 2) * (1.00 - 0.00)),
(2, 3, 899.00, 1, 0.10, (899.00 * 1) * (1.00 - 0.10)),
(3, 4, 59.99, 3, 0.00, (59.99 * 3) * (1.00 - 0.00));

INSERT INTO shipments (order_id, shipping_company, tracking_number, estimated_delivery, shipment_status) VALUES
(2, 'FedEx', 'TRK9876543210', CURRENT_TIMESTAMP + INTERVAL '3 days', 'In Transit');

INSERT INTO audit_logs (table_name, operation_type, record_id, log_details) VALUES
('customers', 'INSERT', 1, 'Initial seed data insertion for customer John Doe.'),
('orders', 'INSERT', 1, 'Order created successfully and assigned to employee Dwight Schrute.');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_analyst;

ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE shipments OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;

SELECT 1