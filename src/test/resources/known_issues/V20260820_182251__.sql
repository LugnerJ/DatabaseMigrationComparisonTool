DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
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
    budget NUMERIC(12, 2) CHECK (budget >= 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0.00),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 VARCHAR(150) NOT NULL,
    address_line2 VARCHAR(150),
    city VARCHAR(50) NOT NULL,
    state_province VARCHAR(50),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(50) NOT NULL,
    credit_limit NUMERIC(10, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INT NOT NULL CHECK (units_in_stock >= 0),
    units_on_order INT NOT NULL CHECK (units_on_order >= 0),
    reorder_level INT NOT NULL CHECK (reorder_level >= 0),
    discontinued BOOLEAN DEFAULT FALSE,
    sku VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    freight NUMERIC(8, 2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(150),
    ship_city VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    order_status VARCHAR(30) DEFAULT 'Pending',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    shipping_company VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery DATE,
    shipping_cost NUMERIC(8, 2) NOT NULL CHECK (shipping_cost >= 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_details TEXT
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES
('Executive Management', 'New York', 1500000.00),
('Research and Development', 'Boston', 2500000.00),
('Sales and Marketing', 'Chicago', 1800000.00),
('Customer Support', 'Austin', 800000.00),
('Information Technology', 'San Francisco', 3000000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, manager_id, is_active) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', '2015-03-15', 120000.00, 1, NULL, TRUE),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '555-0102', '2017-06-20', 95000.00, 2, 1, TRUE),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', '2018-01-10', 85000.00, 3, 1, TRUE),
('Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', '2019-11-05', 75000.00, 4, 3, TRUE),
('Ethan', 'Hunt', 'ethan.hunt@enterprise.com', '555-0105', '2020-08-12', 110000.00, 5, 1, TRUE);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, city, postal_code, country, credit_limit) VALUES
('Acme Corporation', 'John', 'Doe', 'jdoe@acme.com', '555-1001', '123 Main St', 'Metropolis', '10001', 'USA', 50000.00),
('Globex Corporation', 'Jane', 'Roe', 'jroe@globex.com', '555-1002', '456 High St', 'Gotham', '10002', 'USA', 75000.00),
('Initech', 'Peter', 'Gibbons', 'pgibbons@initech.com', '555-1003', '789 Office Park', 'Austin', '78701', 'USA', 30000.00),
('Umbrella Corp', 'Albert', 'Wesker', 'awesker@umbrella.com', '555-1004', '321 Raccoon St', 'Raccoon City', '60601', 'USA', 100000.00),
('Stark Industries', 'Tony', 'Stark', 'tstark@stark.com', '555-1005', '10880 Malibu Point', 'Malibu', '90265', 'USA', 250000.00);

INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Electronics', 'Electronic devices and components', NULL),
('Hardware', 'Computer hardware and accessories', 1),
('Software', 'Operating systems and applications', 1),
('Office Supplies', 'Paper, pens, and desk organization', NULL),
('Furniture', 'Desks, chairs, and filing cabinets', NULL);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, units_on_order, reorder_level, sku) VALUES
('Enterprise Server X1', 2, 2500.00, 15, 5, 3, 'HW-SRV-X1'),
('Ultra-Wide Monitor 34', 2, 450.00, 40, 10, 10, 'HW-MON-34'),
('Database Suite Pro', 3, 1200.00, 100, 0, 20, 'SW-DB-PRO'),
('Ergonomic Office Chair', 5, 350.00, 25, 5, 8, 'FUR-CHR-ERG'),
('Standing Desk Electric', 5, 650.00, 12, 3, 4, 'FUR-DSK-STD');

INSERT INTO orders (customer_id, employee_id, required_date, shipped_date, freight, ship_name, ship_address, ship_city, ship_postal_code, ship_country, order_status) VALUES
(1, 3, '2023-11-01', '2023-10-28', 45.50, 'Acme Corporation', '123 Main St', 'Metropolis', '10001', 'USA', 'Completed'),
(2, 3, '2023-11-05', '2023-11-02', 120.00, 'Globex Corporation', '456 High St', 'Gotham', '10002', 'USA', 'Completed'),
(3, 4, '2023-11-10', NULL, 15.00, 'Initech', '789 Office Park', 'Austin', '78701', 'USA', 'Processing'),
(4, 5, '2023-11-15', '2023-11-12', 350.00, 'Umbrella Corp', '321 Raccoon St', 'Raccoon City', '60601', 'USA', 'Shipped'),
(5, 2, '2023-11-20', NULL, 250.00, 'Stark Industries', '10880 Malibu Point', 'Malibu', '90265', 'USA', 'Pending');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(1, 1, 2500.00, 1, 0.05),
(1, 2, 450.00, 2, 0.00),
(2, 3, 1200.00, 3, 0.10),
(3, 4, 350.00, 4, 0.00),
(4, 1, 2500.00, 2, 0.15),
(5, 5, 650.00, 5, 0.08);

INSERT INTO shipments (order_id, shipping_company, tracking_number, shipped_date, estimated_delivery, shipping_cost) VALUES
(1, 'FedEx', 'FX-987654321', '2023-10-28', '2023-11-01', 45.50),
(2, 'UPS', 'UPS-123456789', '2023-11-02', '2023-11-05', 120.00),
(4, 'DHL', 'DHL-555666777', '2023-11-12', '2023-11-15', 350.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, log_details) VALUES
('departments', 'INSERT', 1, 'Initial seeding of departments'),
('employees', 'INSERT', 1, 'Initial seeding of executive management'),
('products', 'INSERT', 1, 'Added Enterprise Server X1 to inventory')