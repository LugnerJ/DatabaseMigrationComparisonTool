DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    region_id INTEGER REFERENCES regions(region_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    sku VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50),
    region_id INTEGER REFERENCES regions(region_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_country VARCHAR(100),
    status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSON,
    new_data JSON
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO read_only_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO regions (region_name, country_code) VALUES 
('North America', 'USA'),
('Western Europe', 'DEU'),
('Asia Pacific', 'JPN'),
('Latin America', 'BRA'),
('Middle East', 'ARE');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, region_id, metadata) VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '2020-01-15', 85000.00, 1, '{"department": "Sales", "level": "Senior"}'),
('Bob', 'Jones', 'bob.jones@example.com', '2019-03-22', 92000.00, 2, '{"department": "Engineering", "level": "Lead"}'),
('Charlie', 'Brown', 'charlie.brown@example.com', '2021-07-01', 64000.00, 3, '{"department": "Support", "level": "Junior"}'),
('Diana', 'Prince', 'diana.prince@example.com', '2018-11-05', 110000.00, 1, '{"department": "Management", "level": "Director"}'),
('Evan', 'Wright', 'evan.wright@example.com', '2022-02-10', 75000.00, 4, '{"department": "Marketing", "level": "Mid"}');

INSERT INTO categories (category_name, description, parent_category_id) VALUES 
('Electronics', 'Devices, gadgets and components', NULL),
('Computers', 'Laptops, desktops, and peripherals', 1),
('Audio', 'Headphones, speakers, and amplifiers', 1),
('Furniture', 'Office and home furniture', NULL),
('Apparel', 'Clothing and accessories', NULL);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, sku) VALUES 
('Ultra HD Monitor 27"', 2, 349.99, 45, 'ELEC-MON-27-001'),
('Mechanical Keyboard', 2, 89.99, 120, 'ELEC-KEY-MECH-02'),
('Wireless Noise-Canceling Headphones', 3, 199.99, 85, 'ELEC-AUD-NC-03'),
('Ergonomic Office Chair', 4, 249.99, 30, 'FURN-CHR-ERG-01'),
('Standing Desk Electric', 4, 499.99, 15, 'FURN-DSK-STD-02');

INSERT INTO customers (company_name, contact_name, contact_title, address, city, postal_code, country, phone, region_id) VALUES 
('Acme Corporation', 'John Doe', 'Procurement Manager', '123 Main St', 'New York', '10001', 'USA', '555-0100', 1),
('Globex Corporation', 'Jane Roe', 'Operations Director', '456 Market St', 'San Francisco', '94105', 'USA', '555-0200', 1),
('Initech LLC', 'Peter Gibbons', 'Software Engineer', '789 Industrial Pkwy', 'Austin', '73301', 'USA', '555-0300', 1),
('Umbrella Corp', 'Albert Wesker', 'Security Chief', '100 Raccoon Ave', 'London', 'SW1A 1AA', 'UK', '555-0400', 2),
('Stark Industries', 'Pepper Potts', 'CEO', '10880 Malibu Point', 'Malibu', '90265', 'USA', '555-0500', 1);

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_country, status) VALUES 
(1, 1, 25.50, 'Acme Corporation', '123 Main St', 'New York', 'USA', 'COMPLETED'),
(2, 1, 12.00, 'Globex Corporation', '456 Market St', 'San Francisco', 'USA', 'PROCESSING'),
(3, 2, 45.00, 'Initech LLC', '789 Industrial Pkwy', 'Austin', 'USA', 'SHIPPED'),
(4, 3, 110.25, 'Umbrella Corp', '100 Raccoon Ave', 'London', 'UK', 'PENDING'),
(5, 4, 5.00, 'Stark Industries', '10880 Malibu Point', 'Malibu', 'USA', 'COMPLETED');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 349.99, 1, 0.00),
(1, 2, 89.99, 2, 0.05),
(2, 3, 199.99, 1, 0.00),
(3, 4, 249.99, 4, 0.10),
(4, 5, 499.99, 2, 0.15),
(5, 1, 349.99, 5, 0.20);

INSERT INTO audit_logs (table_name, operation, record_id, old_data, new_data) VALUES 
('products', 'INSERT', 1, NULL, '{"product_name": "Ultra HD Monitor 27\""}'::json),
('products', 'INSERT', 2, NULL, '{"product_name": "Mechanical Keyboard"}'::json),
('orders', 'INSERT', 1, NULL, '{"status": "COMPLETED"}'::json),
('orders', 'INSERT', 2, NULL, '{"status": "PROCESSING"}'::json),
('employees', 'INSERT', 1, NULL, '{"email": "alice.smith@example.com"}'::json);

SELECT COUNT(*) FROM regions;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_logs