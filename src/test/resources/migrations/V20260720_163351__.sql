DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employee_territories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS shippers;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_app;

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE shippers (
    shipper_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    title VARCHAR(100),
    birth_date DATE,
    hire_date DATE,
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    home_phone VARCHAR(50),
    extension VARCHAR(10),
    reports_to INT REFERENCES employees(employee_id),
    notes TEXT
);

CREATE TABLE employee_territories (
    employee_id INT REFERENCES employees(employee_id),
    territory_description VARCHAR(100) NOT NULL,
    region_description VARCHAR(100) NOT NULL,
    PRIMARY KEY (employee_id, territory_description)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50),
    fax VARCHAR(50),
    homepage TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_code VARCHAR(10) UNIQUE NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    email VARCHAR(255),
    phone VARCHAR(50),
    fax VARCHAR(50),
    billing_address VARCHAR(255),
    shipping_address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    credit_limit NUMERIC(12, 2) DEFAULT 50000.00,
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    supplier_id INT REFERENCES suppliers(supplier_id),
    category_id INT REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(100),
    unit_price NUMERIC(10, 2) DEFAULT 0.00,
    units_in_stock INT DEFAULT 0,
    units_on_order INT DEFAULT 0,
    reorder_level INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    tax_rate NUMERIC(4, 2) DEFAULT 0.19,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via INT REFERENCES shippers(shipper_id),
    freight_costs NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(255),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    status VARCHAR(50) DEFAULT 'Pending',
    notes TEXT
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(5, 4) DEFAULT 0.0000,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    row_id INT,
    old_values JSONB,
    new_values JSONB,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

INSERT INTO shippers (company_name, phone)
VALUES 
('Speedy Express', '(503) 555-9831'),
('United Package', '(503) 555-3199'),
('Federal Shipping', '(503) 555-9931');

INSERT INTO employees (last_name, first_name, title, birth_date, hire_date, address, city, region, postal_code, country, home_phone, extension, notes)
VALUES 
('Davolio', 'Nancy', 'Sales Representative', '1980-12-08', '2015-05-01', '507 - 20th Ave. E. Apt. 2A', 'Seattle', 'WA', '98122', 'USA', '(206) 555-9857', '5467', 'Nancy has a BA degree in psychology.'),
('Fuller', 'Andrew', 'Vice President, Sales', '1972-02-19', '2012-08-14', '908 W. Capital Way', 'Tacoma', 'WA', '98401', 'USA', '(206) 555-9482', '3457', 'Andrew received his BTS commercial in 1994 and a Ph.D. in marketing.');

UPDATE employees 
SET reports_to = (SELECT employee_id FROM employees WHERE last_name = 'Fuller')
WHERE last_name = 'Davolio';

INSERT INTO employee_territories (employee_id, territory_description, region_description)
VALUES 
((SELECT employee_id FROM employees WHERE last_name = 'Davolio'), 'West Seattle', 'Western Region'),
((SELECT employee_id FROM employees WHERE last_name = 'Davolio'), 'Downtown Seattle', 'Western Region'),
((SELECT employee_id FROM employees WHERE last_name = 'Fuller'), 'Tacoma Metro', 'Western Region');

INSERT INTO suppliers (company_name, contact_name, contact_title, address, city, country, phone, homepage, is_active)
VALUES 
('Global Logistics Inc', 'John Doe', 'Director of Sales', '123 Harbor Way', 'Rotterdam', 'Netherlands', '+31-10-555-0199', 'http://' || LOWER(REPLACE('Global Logistics Inc', ' ', '')) || '.com', TRUE),
('Tech Components Corp', 'Alice Smith', 'Procurement Officer', '456 Tech Blvd', 'San Jose', 'USA', '+1-408-555-0122', 'http://' || LOWER(REPLACE('Tech Components Corp', ' ', '')) || '.com', TRUE),
('Eco Packaging Ltd', 'Bob Johnson', 'Sustainability Manager', '789 Green Rd', 'Freiburg', 'Germany', '+49-761-555-0344', 'http://' || LOWER(REPLACE('Eco Packaging Ltd', ' ', '')) || '.com', TRUE);

INSERT INTO customers (customer_code, company_name, contact_name, email, city, country, credit_limit, discount_rate)
VALUES
('CUST001', 'Alpha Corp', 'Jane Miller', 'contact@alpha.com', 'London', 'UK', 
 CASE 
   WHEN 10000.00 * 5 > 40000.00 THEN (50000.00 + (1250.50 * 4)) 
   ELSE 30000.00 
 END, 
 0.05 + 0.0125),
('CUST002', 'Beta Systems', 'Mark Davis', 'info@betasys.com', 'Berlin', 'Germany', 
 CASE 
   WHEN LENGTH('Beta Systems') > 10 THEN (80000.00 - (500.00 * 2)) 
   ELSE 40000.00 
 END, 
 0.10 - 0.005),
('CUST003', 'Gamma Solutions', 'Elena Rostova', 'support@gammasol.ru', 'Moscow', 'Russia', 
 CASE 
   WHEN POSITION('Solutions' IN 'Gamma Solutions') > 0 THEN 120000.00 
   ELSE 60000.00 
 END, 
 0.15);

INSERT INTO categories (category_name, description)
VALUES 
('Electronics', 'Devices, gadgets, and components operating on electrical current'),
('Packaging', 'Sustainable boxes, fillers, tape, and wrappers'),
('Logistics', 'Shipping containers, pallets, and tracking hardware');

INSERT INTO products (product_name, supplier_id, category_id, quantity_per_unit, unit_price, units_in_stock, reorder_level)
VALUES
('Microchip X1', 
  (SELECT supplier_id FROM suppliers WHERE company_name = 'Tech Components Corp'),
  (SELECT category_id FROM categories WHERE category_name = 'Electronics'),
  '100 per pack', 
  (12.50 * 1.19) + 0.50, 
  1500, 
  CASE WHEN 1500 > 1000 THEN 200 ELSE 500 END),
('Heavy Duty Pallet', 
  (SELECT supplier_id FROM suppliers WHERE company_name = 'Global Logistics Inc'),
  (SELECT category_id FROM categories WHERE category_name = 'Logistics'),
  'Single unit', 
  (45.00 * 0.95), 
  300, 
  CASE WHEN 300 < 500 THEN 100 ELSE 50 END),
('Recycled Box Medium', 
  (SELECT supplier_id FROM suppliers WHERE company_name = 'Eco Packaging Ltd'),
  (SELECT category_id FROM categories WHERE category_name = 'Packaging'),
  '50 boxes per pack', 
  (22.00 / 0.85), 
  2000, 
  400);

INSERT INTO orders (customer_id, employee_id, required_date, ship_via, freight_costs, ship_name, ship_address, ship_city, ship_country)
VALUES
((SELECT customer_id FROM customers WHERE customer_code = 'CUST001'),
 (SELECT employee_id FROM employees WHERE last_name = 'Davolio'),
 CURRENT_TIMESTAMP + INTERVAL '10 days',
 (SELECT shipper_id FROM shippers WHERE company_name = 'Speedy Express'),
 150.00 * (1 + 0.05),
 'Alpha Corp HQ',
 '12 Broad Street',
 'London',
 'UK'),
((SELECT customer_id FROM customers WHERE customer_code = 'CUST002'),
 (SELECT employee_id FROM employees WHERE last_name = 'Fuller'),
 CURRENT_TIMESTAMP + INTERVAL '7 days',
 (SELECT shipper_id FROM shippers WHERE company_name = 'United Package'),
 220.50 + 15.00,
 'Beta Systems Depot',
 'Industrial Zone 4',
 'Berlin',
 'Germany');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, tax_amount)
VALUES
(1, 1, 15.38, 50, 0.05, (15.38 * 50) * 0.19),
(1, 2, 42.75, 10, 0.00, (42.75 * 10) * 0.19),
(2, 3, 25.88, 100, 0.10, (25.88 * 100) * 0.19);

ALTER TABLE customers ADD COLUMN temp_notes VARCHAR(500);

UPDATE customers 
SET temp_notes = 'Account established with initial credit category: ' || 
                 CASE 
                   WHEN credit_limit >= 100000 THEN 'PLATINUM_CORE'
                   WHEN credit_limit >= 50000 THEN 'GOLD_PARTNER'
                   ELSE 'STANDARD'
                 END || ' in system timezone: ' || current_setting('TimeZone');

ALTER TABLE customers DROP COLUMN temp_notes;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_app;

GRANT SELECT ON shippers TO migration_readonly;
GRANT SELECT ON employees TO migration_readonly;
GRANT SELECT ON employee_territories TO migration_readonly;
GRANT SELECT ON suppliers TO migration_readonly;
GRANT SELECT ON customers TO migration_readonly;
GRANT SELECT ON categories TO migration_readonly;
GRANT SELECT ON products TO migration_readonly;
GRANT SELECT ON orders TO migration_readonly;
GRANT SELECT ON order_items TO migration_readonly;
GRANT SELECT ON audit_logs TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON shippers TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_territories TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app;
GRANT SELECT, INSERT ON audit_logs TO migration_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;