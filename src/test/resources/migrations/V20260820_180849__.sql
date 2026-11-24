DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2),
    job_title VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address_line1 VARCHAR(150) NOT NULL,
    address_line2 VARCHAR(150),
    city VARCHAR(50) NOT NULL,
    state_province VARCHAR(50),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(50) NOT NULL,
    credit_limit NUMERIC(10, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL,
    reorder_level INTEGER NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) NOT NULL,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    shipping_address VARCHAR(150) NOT NULL,
    shipping_city VARCHAR(50) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    carrier VARCHAR(50) NOT NULL,
    shipping_cost NUMERIC(10, 2) NOT NULL,
    estimated_delivery DATE,
    actual_delivery DATE,
    status VARCHAR(30) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    additional_metadata TEXT
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, location, budget) 
VALUES ('Executive', 'New York', 1000000.00),
       ('Sales', 'Chicago', 500000.00),
       ('Engineering', 'San Francisco', 1500000.00),
       ('Human Resources', 'New York', 300000.00),
       ('Logistics', 'Chicago', 450000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) 
VALUES (1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2015-06-01', 120000.00, 'Chief Executive Officer'),
       (2, 'Bob', 'Johnson', 'bob.johnson@enterprise.com', '2017-03-15', 85000.00, 'Sales Manager'),
       (3, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2018-09-10', 110000.00, 'Lead Software Engineer'),
       (4, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2019-01-20', 75000.00, 'HR Specialist'),
       (5, 'Ethan', 'Hunt', 'ethan.hunt@enterprise.com', '2020-05-11', 80000.00, 'Logistics Coordinator');

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, city, postal_code, country, credit_limit) 
VALUES ('Acme Corp', 'John', 'Doe', 'jdoe@acmecorp.com', '555-0100', '123 Main St', 'Metropolis', '10001', 'USA', 50000.00),
       ('Globex Corporation', 'Jane', 'Smith', 'jsmith@globex.com', '555-0200', '456 Industrial Pkwy', 'Shelbyville', '20002', 'USA', 75000.00),
       ('Initech', 'Peter', 'Gibbons', 'pgibbons@initech.com', '555-0300', '789 Office Park', 'Austin', '78701', 'USA', 30000.00),
       ('Umbrella Corp', 'Albert', 'Wesker', 'awesker@umbrella.com', '555-0400', '1 Raccoon City', 'Raccoon', '65432', 'USA', 100000.00),
       ('Stark Industries', 'Pepper', 'Potts', 'ppotts@stark.com', '555-0500', '10884 Malibu Point', 'Malibu', '90265', 'USA', 200000.00);

INSERT INTO categories (category_name, description, parent_category_id) 
VALUES ('Electronics', 'Devices, gadgets, and components', NULL),
       ('Computers', 'Laptops, desktops, and servers', 1),
       ('Mobile Phones', 'Smartphones and accessories', 1),
       ('Office Supplies', 'Paper, pens, and desk organization', NULL),
       ('Furniture', 'Desks, chairs, and storage', NULL);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, reorder_level) 
VALUES (2, 'Enterprise Server Pro', 'SRV-001-PRO', 2500.00, 15, 5),
       (2, 'Developer Laptop 15', 'LPT-015-DEV', 1200.00, 40, 10),
       (3, 'Smart Phone X', 'PHN-001-XYZ', 899.99, 100, 20),
       (4, 'A4 Copy Paper Ream', 'SUP-001-PAP', 6.50, 500, 100),
       (5, 'Ergonomic Office Chair', 'FUR-001-CHR', 350.00, 25, 8);

INSERT INTO orders (customer_id, employee_id, status, freight, shipping_address, shipping_city, shipping_postal_code, shipping_country) 
VALUES (1, 2, 'Completed', 45.50, '123 Main St', 'Metropolis', '10001', 'USA'),
       (2, 2, 'Processing', 120.00, '456 Industrial Pkwy', 'Shelbyville', '20002', 'USA'),
       (3, 2, 'Shipped', 15.00, '789 Office Park', 'Austin', '78701', 'USA'),
       (4, 5, 'Pending', 250.00, '1 Raccoon City', 'Raccoon', '65432', 'USA'),
       (5, 5, 'Completed', 500.00, '10884 Malibu Point', 'Malibu', '90265', 'USA');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) 
VALUES (1, 1, 2500.00, 1, 0.05),
       (1, 2, 1200.00, 2, 0.00),
       (2, 3, 899.99, 5, 0.10),
       (3, 4, 6.50, 50, 0.00),
       (4, 1, 2500.00, 2, 0.15),
       (5, 5, 350.00, 10, 0.05);

INSERT INTO shipments (order_id, tracking_number, carrier, shipping_cost, estimated_delivery, actual_delivery, status) 
VALUES (1, 'TRK-99881122', 'FedEx', 45.50, '2023-10-10', '2023-10-09', 'Delivered'),
       (3, 'TRK-44332211', 'UPS', 15.00, '2023-10-15', NULL, 'In Transit'),
       (5, 'TRK-11223344', 'DHL', 500.00, '2023-10-02', '2023-10-01', 'Delivered');

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by, old_values, new_values, additional_metadata) 
VALUES ('departments', 1, 'INSERT', 'migration_admin', NULL, '{"department_id": 1, "department_name": "Executive"}', 'Initial setup'),
       ('employees', 1, 'INSERT', 'migration_admin', NULL, '{"employee_id": 1, "first_name": "Alice"}', 'Initial setup'),
       ('products', 1, 'INSERT', 'migration_admin', NULL, '{"product_id": 1, "sku": "SRV-001-PRO"}', 'Initial setup')