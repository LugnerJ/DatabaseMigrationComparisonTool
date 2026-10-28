DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30),
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INT,
    category_id INT REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via INT,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    order_status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    shipping_company VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipped_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_cost NUMERIC(10, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE shipment_items (
    shipment_id INT REFERENCES shipments(shipment_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    PRIMARY KEY (shipment_id, product_id)
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    changes TEXT
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO employees (first_name, last_name, email, salary, department) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', 75000.00, 'Management'),
('Bob', 'Jones', 'bob.jones@enterprise.com', 55000.00, 'Sales'),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', 60000.00, 'Logistics'),
('Diana', 'Prince', 'diana.prince@enterprise.com', 85000.00, 'IT'),
('Ethan', 'Hunt', 'ethan.hunt@enterprise.com', 90000.00, 'Operations');

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, phone, credit_limit) VALUES 
('Acme Corp', 'John Doe', 'Purchasing Agent', '123 Main St', 'Metropolis', 'USA', '555-0100', 50000.00),
('Globex Corporation', 'Jane Roe', 'Manager', '456 Sector 7', 'Gotham', 'USA', '555-0200', 75000.00),
('Initech', 'Peter Gibbons', 'Developer', '789 Office Park', 'Austin', 'USA', '555-0300', 25000.00),
('Umbrella Corp', 'Albert Wesker', 'Director', '1 Hive Plaza', 'Raccoon City', 'USA', '555-0400', 150000.00),
('Stark Industries', 'Pepper Potts', 'CEO', '10884 Malibu Point', 'Malibu', 'USA', '555-0500', 500000.00);

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic components'),
('Hardware', 'Tools, fasteners, and physical building materials'),
('Software', 'Licenses, applications, and digital services'),
('Logistics', 'Packaging materials, boxes, and shipping supplies'),
('Office Supplies', 'Paper, pens, desks, and general stationery');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, units_on_order, reorder_level) VALUES 
('Quantum Processor', 1, 1299.99, 150, 20, 10),
('Titanium Bolt Set', 2, 45.50, 1200, 300, 100),
('Enterprise OS License', 3, 299.99, 500, 50, 25),
('Heavy Duty Pallet', 4, 15.00, 800, 150, 50),
('Ergonomic Chair', 5, 250.00, 75, 10, 15);

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, order_status) VALUES 
(1, 2, 45.00, 'Acme Corp', '123 Main St', 'Metropolis', 'USA', 'Completed'),
(2, 2, 120.50, 'Globex Corporation', '456 Sector 7', 'Gotham', 'USA', 'Processing'),
(3, 3, 12.99, 'Initech', '789 Office Park', 'Austin', 'USA', 'Shipped'),
(4, 5, 500.00, 'Umbrella Corp', '1 Hive Plaza', 'Raccoon City', 'USA', 'Pending'),
(5, 4, 0.00, 'Stark Industries', '10884 Malibu Point', 'Malibu', 'USA', 'Completed');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 1299.99, 2, 0.05),
(1, 2, 45.50, 10, 0.00),
(2, 3, 299.99, 5, 0.10),
(3, 4, 15.00, 50, 0.00),
(4, 1, 1299.99, 10, 0.15),
(5, 5, 250.00, 4, 0.00);

INSERT INTO shipments (order_id, shipping_company, tracking_number, shipping_cost) VALUES 
(1, 'FastEx Logistics', 'TRK-99887766', 45.00),
(3, 'Global Freight', 'TRK-11223344', 12.99),
(5, 'Stark Air', 'TRK-55443322', 0.00);

INSERT INTO shipment_items (shipment_id, product_id, quantity) VALUES 
(1, 1, 2),
(1, 2, 10),
(2, 4, 50),
(3, 5, 4);

INSERT INTO audit_log (table_name, operation, record_id, changes) VALUES 
('employees', 'INSERT', 1, 'Initial seed of employee Alice Smith'),
('employees', 'INSERT', 2, 'Initial seed of employee Bob Jones'),
('customers', 'INSERT', 1, 'Initial seed of customer Acme Corp'),
('products', 'INSERT', 1, 'Initial seed of product Quantum Processor')