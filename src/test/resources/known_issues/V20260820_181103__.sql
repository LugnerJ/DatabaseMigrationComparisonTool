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
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    is_full_time BOOLEAN DEFAULT TRUE,
    commission_pct NUMERIC(4, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    timezone VARCHAR(50) DEFAULT 'UTC',
    is_operational BOOLEAN DEFAULT TRUE
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INT REFERENCES regions(region_id),
    company_name VARCHAR(150),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address_line1 VARCHAR(150),
    address_line2 VARCHAR(150),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    loyalty_tier VARCHAR(20) DEFAULT 'Standard',
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(64) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    unit_cost NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    discontinued BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    warehouse_location VARCHAR(50),
    last_restocked_at TIMESTAMP WITH TIME ZONE,
    is_reserved BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'Pending',
    shipping_address VARCHAR(200),
    shipping_city VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(4, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);
INSERT INTO departments (department_name, budget, metadata) VALUES 
('Executive', 1500000.00, '{"floor": 10, "wing": "A"}'),
('Engineering', 4500000.00, '{"floor": 5, "wing": "B"}'),
('Sales & Marketing', 3000000.00, '{"floor": 3, "wing": "C"}'),
('Human Resources', 800000.00, '{"floor": 2, "wing": "A"}'),
('Finance', 2000000.00, '{"floor": 4, "wing": "C"}');
INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, manager_id, is_full_time, commission_pct) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', '2015-03-15', 150000.00, 'Chief Executive Officer', NULL, TRUE, NULL),
(2, 'Bob', 'Johnson', 'bob.johnson@enterprise.com', '555-0102', '2017-06-01', 120000.00, 'VP of Engineering', 1, TRUE, NULL),
(3, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', '2018-01-10', 110000.00, 'VP of Sales', 1, TRUE, 0.15),
(4, 'Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', '2019-09-20', 90000.00, 'HR Director', 1, TRUE, NULL),
(5, 'Ethan', 'Hunt', 'ethan.hunt@enterprise.com', '555-0105', '2020-04-12', 115000.00, 'Chief Financial Officer', 1, TRUE, NULL);
INSERT INTO regions (region_name, country_code, timezone, is_operational) VALUES 
('North America East', 'US', 'America/New_York', TRUE),
('North America West', 'US', 'America/Los_Angeles', TRUE),
('Western Europe', 'DE', 'Europe/Berlin', TRUE),
('Asia Pacific', 'JP', 'Asia/Tokyo', TRUE),
('Latin America', 'BR', 'America/Sao_Paulo', TRUE);
INSERT INTO customers (region_id, company_name, contact_first_name, contact_last_name, email, phone, address_line1, city, postal_code, credit_limit, loyalty_tier) VALUES 
(1, 'Acme Corporation', 'John', 'Doe', 'john.doe@acme.com', '555-1001', '123 Main St', 'New York', '10001', 25000.00, 'Gold'),
(2, 'Globex Corporation', 'Jane', 'Smith', 'jane.smith@globex.com', '555-1002', '456 Market St', 'San Francisco', '94105', 50000.00, 'Platinum'),
(3, 'Initech LLC', 'Peter', 'Gibbons', 'peter.gibbons@initech.com', '555-1003', '789 Industrial Pkwy', 'Berlin', '10115', 15000.00, 'Silver'),
(4, 'Umbrella Corp', 'Albert', 'Wesker', 'albert.wesker@umbrella.com', '555-1004', '321 Raccoon Ave', 'Tokyo', '100-0001', 100000.00, 'Platinum'),
(5, 'Stark Industries', 'Tony', 'Stark', 'tony@stark.com', '555-1005', '10884 Malibu Point', 'Malibu', '90265', 250000.00, 'Platinum');
INSERT INTO categories (parent_category_id, category_name, description, is_featured, display_order) VALUES 
(NULL, 'Electronics', 'Electronic devices and accessories', TRUE, 1),
(NULL, 'Software', 'Digital software licenses and tools', TRUE, 2),
(NULL, 'Office Supplies', 'General office furniture and stationery', FALSE, 3),
(1, 'Computers', 'Laptops, desktops, and servers', TRUE, 4),
(1, 'Peripherals', 'Keyboards, mice, and monitors', FALSE, 5);
INSERT INTO products (category_id, product_name, sku, unit_price, unit_cost, weight_kg, dimensions, discontinued, notes) VALUES 
(4, 'Enterprise Server X1', 'ELEC-SRV-001', 2500.00, 1500.00, 18.500, '40x60x10 cm', FALSE, 'High performance rack-mountable server'),
(4, 'Developer Laptop Pro', 'ELEC-LAP-002', 1800.00, 1100.00, 2.100, '35x25x2 cm', FALSE, '16GB RAM, 1TB SSD'),
(5, 'Ergonomic Mechanical Keyboard', 'PER-KEY-003', 150.00, 75.00, 1.200, '45x15x4 cm', FALSE, 'RGB backlit with brown switches'),
(2, 'Database Management Suite', 'SOFT-DBM-004', 5000.00, 500.00, 0.000, 'Digital', FALSE, 'Enterprise unlimited core license'),
(3, 'Standing Desk Electric', 'OFF-DSK-005', 600.00, 300.00, 35.000, '120x70x70 cm', FALSE, 'Height adjustable motorized desk');
INSERT INTO inventory (product_id, quantity_on_hand, reorder_level, warehouse_location, last_restocked_at, is_reserved) VALUES 
(1, 45, 10, 'WH-A1-01', CURRENT_TIMESTAMP, FALSE),
(2, 120, 25, 'WH-A1-02', CURRENT_TIMESTAMP, FALSE),
(3, 300, 50, 'WH-B2-01', CURRENT_TIMESTAMP, FALSE),
(4, 1000, 100, 'Digital Warehouse', CURRENT_TIMESTAMP, FALSE),
(5, 25, 5, 'WH-C3-01', CURRENT_TIMESTAMP, FALSE);
INSERT INTO orders (customer_id, employee_id, order_date, shipped_date, order_status, shipping_address, shipping_city, shipping_postal_code, shipping_country, freight_charge, tax_amount, total_amount) VALUES 
(1, 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Completed', '123 Main St', 'New York', '10001', 'USA', 50.00, 200.00, 2750.00),
(2, 3, CURRENT_TIMESTAMP, NULL, 'Processing', '456 Market St', 'San Francisco', '94105', 'USA', 100.00, 360.00, 3760.00),
(3, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Completed', '789 Industrial Pkwy', 'Berlin', '10115', 'Germany', 25.00, 12.00, 187.00),
(4, 2, CURRENT_TIMESTAMP, NULL, 'Shipped', '321 Raccoon Ave', 'Tokyo', '100-0001', 'Japan', 200.00, 1000.00, 6200.00),
(5, 3, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Completed', '10884 Malibu Point', 'Malibu', '90265', 'USA', 75.00, 500.00, 5575.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) VALUES 
(1, 1, 1, 2500.00, 0.00, 2500.00),
(2, 2, 2, 1800.00, 50.00, 3550.00),
(3, 3, 1, 150.00, 0.00, 150.00),
(4, 4, 1, 5000.00, 0.00, 5000.00),
(5, 5, 1, 500.00, 0.00, 500.00);
INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values) VALUES 
('products', 'INSERT', 1, NULL, '{"product_name": "Enterprise Server X1"}'),
('products', 'INSERT', 2, NULL, '{"product_name": "Developer Laptop Pro"}'),
('orders', 'INSERT', 1, NULL, '{"total_amount": 2750.00}'),
('orders', 'INSERT', 2, NULL, '{"total_amount": 3760.00}');
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE regions OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin