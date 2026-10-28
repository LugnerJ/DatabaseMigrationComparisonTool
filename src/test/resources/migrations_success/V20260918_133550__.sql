DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    department_name VARCHAR(150) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score INT DEFAULT 3,
    metadata JSON DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_name VARCHAR(150) NOT NULL,
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(30) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT NOT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_code, department_name, is_active) 
VALUES 
('EXEC', 'Executive Management', TRUE),
('SALES', 'Global Sales and Business Development', TRUE),
('IT', 'Information Technology and Infrastructure', TRUE),
('HR', 'Human Resources and Talent Acquisition', TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score)
VALUES 
(1, 'Eleanor', 'Vance', 'eleanor.vance@company.internal', '2015-03-12', 145000.00, 5),
(2, 'Marcus', 'Brooke', 'marcus.brooke@company.internal', '2018-07-22', 95000.00, 4),
(3, 'Siddharth', 'Mehta', 'siddharth.mehta@company.internal', '2019-11-05', 110000.00, 4),
(4, 'Rachel', 'Greenwood', 'rachel.greenwood@company.internal', '2021-01-15', 85000.00, 3);

INSERT INTO customers (company_name, contact_name, contact_email, phone_number, credit_limit, address_line1, city, postal_code, country, is_preferred)
VALUES 
('Acme Corporation', 'Wile Coyote', 'wile@acmeco.com', '555-0192', 25000.00, '123 Desert Bloom Way', 'Phoenix', '85001', 'USA', TRUE),
('Stark Industries', 'Pepper Potts', 'pepper@stark.com', '555-0188', 50000.00, '10884 Malibu Point', 'Malibu', '90265', 'USA', TRUE),
('Wayne Enterprises', 'Lucius Fox', 'lfox@wayne.com', '555-0177', 40000.00, '1007 Mountain Drive', 'Gotham', '10001', 'USA', TRUE);

INSERT INTO categories (parent_category_id, category_name, category_description, is_featured)
VALUES 
(NULL, 'Electronics', 'Gadgets, devices, and electronic components', TRUE),
(NULL, 'Office Supplies', 'Paper, pens, desks, and organizational tools', FALSE),
(1, 'Computers', 'Laptops, desktops, servers, and accessories', TRUE),
(2, 'Writing Instruments', 'Pens, pencils, markers, and highlighters', FALSE);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, reorder_level, is_discontinued)
VALUES 
(3, 'ELEC-COMP-001', 'Enterprise Server Blade X100', 2499.99, 15, 3, FALSE),
(3, 'ELEC-COMP-002', 'Ultra-Slim Developer Laptop 15', 1299.50, 40, 10, FALSE),
(4, 'OFF-WRIT-001', 'Ergonomic Fountain Pen', 45.00, 200, 25, FALSE),
(4, 'OFF-WRIT-002', 'Permanent Marker Black (12-pack)', 14.99, 500, 50, FALSE);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, freight_charge, order_status, shipping_address, shipping_city, shipping_country)
VALUES 
(1, 2, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '3 days', 45.50, 'SHIPPED', '123 Desert Bloom Way', 'Phoenix', 'USA'),
(2, 2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 120.00, 'PROCESSING', '10884 Malibu Point', 'Malibu', 'USA'),
(3, 2, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '7 days', NULL, 15.00, 'PENDING', '1007 Mountain Drive', 'Gotham', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
VALUES 
(1, 1, 2499.99, 1, 0.05),
(1, 3, 45.00, 2, 0.00),
(2, 2, 1299.50, 3, 0.10),
(3, 4, 14.99, 10, 0.00);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_app_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user