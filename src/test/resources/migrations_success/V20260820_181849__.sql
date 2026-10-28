DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    sku VARCHAR(64) UNIQUE,
    specifications TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(200),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    status VARCHAR(30) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    last_audited TIMESTAMP,
    notes TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON orders, order_items, customers TO app_user;
GRANT SELECT ON products, categories, inventory TO app_user;

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_employee ON orders(employee_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_warehouse ON inventory(warehouse_code);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);

INSERT INTO employees (first_name, last_name, email, salary, department) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', 75000.00, 'Sales'),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', 82000.00, 'Engineering'),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', 65000.00, 'Support'),
('Diana', 'Prince', 'diana.prince@enterprise.com', 95000.00, 'Management');

INSERT INTO customers (company_name, contact_name, country, credit_limit) VALUES 
('Acme Corp', 'John Doe', 'USA', 50000.00),
('Globex Corporation', 'Jane Smith', 'Canada', 75000.00),
('Initech', 'Peter Gibbons', 'USA', 30000.00),
('Umbrella Corp', 'Albert Wesker', 'Raccoon City', 150000.00);

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and components'),
('Software', 'Desktop and enterprise applications'),
('Hardware', 'Tools, raw materials, and supplies');

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, sku) VALUES 
('Enterprise Server X1', 1, 2499.99, 15, 'EL-SRV-X1'),
('Cloud Router Pro', 1, 499.50, 40, 'EL-RTR-P'),
('Database Suite 2024', 2, 1200.00, 100, 'SW-DBS-24'),
('Titanium Hammer', 3, 45.00, 200, 'HW-TH-01');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand) VALUES 
(1, 'WH-EAST', 5),
(1, 'WH-WEST', 10),
(2, 'WH-EAST', 25),
(2, 'WH-WEST', 15),
(3, 'WH-EAST', 60),
(3, 'WH-WEST', 40),
(4, 'WH-EAST', 100),
(4, 'WH-WEST', 100);

INSERT INTO orders (customer_id, employee_id, ship_name, ship_country, status) VALUES 
(1, 1, 'Acme Corp', 'USA', 'Completed'),
(2, 2, 'Globex Corporation', 'Canada', 'Processing'),
(3, 1, 'Initech', 'USA', 'Pending');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_price) VALUES 
(1, 1, 2499.99, 1, 0.05, 2374.99),
(1, 2, 499.50, 2, 0.00, 999.00),
(2, 3, 1200.00, 5, 0.10, 5400.00),
(3, 4, 45.00, 10, 0.00, 450.00);

INSERT INTO audit_logs (table_name, operation, record_id, details) VALUES 
('employees', 'INSERT', 1, 'Initial seed data for employee Alice Smith'),
('employees', 'INSERT', 2, 'Initial seed data for employee Bob Johnson'),
('customers', 'INSERT', 1, 'Initial seed data for customer Acme Corp');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE customers ADD COLUMN website VARCHAR(150);
ALTER TABLE products ADD COLUMN weight NUMERIC(8, 2) DEFAULT 0.00;

UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 1;
UPDATE customers SET website = 'https://www.acme-example.com' WHERE customer_id = 1;
UPDATE products SET weight = 12.50 WHERE product_id = 1;

SELECT count(*) FROM employees;
SELECT count(*) FROM customers;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;
SELECT count(*) FROM order_items;
SELECT count(*) FROM inventory;
SELECT count(*) FROM audit_logs