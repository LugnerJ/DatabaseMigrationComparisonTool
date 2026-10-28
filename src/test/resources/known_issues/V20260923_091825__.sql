DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(24),
    homepage TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    picture BYTEA,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) DEFAULT 0.00,
    units_in_stock INT DEFAULT 0,
    units_on_order INT DEFAULT 0,
    reorder_level INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    additional_attributes JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(24),
    fax VARCHAR(24),
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id VARCHAR(10) REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INT,
    order_date TIMESTAMP WITHOUT TIME ZONE,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via INT,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(255),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100)
);

INSERT INTO suppliers (company_name, contact_name, contact_title, address, city, country, phone, homepage)
VALUES 
(UPPER('Acme Corp Supply'), COALESCE(NULL, 'John Doe'), 'Sales Manager', '123 Industrial Way', 'Gotham', 'USA', '555-0199', 'http://' || LOWER('ACME-CORP') || '.com/home'),
(UPPER('Global Logistics'), COALESCE('Jane Smith', 'N/A'), 'Director', '456 Parkway Blvd', 'Metropolis', 'USA', '555-0122', 'http://' || LOWER('GLOBAL-LOG') || '.org'),
(CONCAT('Euro', ' ', 'Goods'), 'Pierre Dubois', 'Export Administrator', '78 Rue de Paris', 'Paris', 'France', '+33 1 42 27 78', 'http://' || LOWER('eurogoods') || '.fr'),
(UPPER('Nippon Imports'), 'Kenji Sato', 'Purchasing Agent', '2-1-1 Nihonbashi', 'Tokyo', 'Japan', '+81 3 3244 0011', 'http://' || LOWER('nippon-imports') || '.co.jp');

INSERT INTO categories (category_name, description)
VALUES 
('Electronics', 'Devices, gadgets, and microchips with microprocessors'),
('Apparel', 'Clothing, footwear, and accessories for all seasons'),
('Industrial Parts', 'Heavy-duty mechanics, tools, fasteners, and processing gear'),
('Foodstuffs', 'Dry goods, canned meals, fresh ingredients, and spices');

INSERT INTO products (product_name, supplier_id, category_id, quantity_per_unit, unit_price, units_in_stock, units_on_order, reorder_level, additional_attributes)
VALUES 
(
    'Super micro controller v4', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'ACME CORP SUPPLY' LIMIT 1),
    (SELECT category_id FROM categories WHERE category_name = 'Electronics' LIMIT 1),
    '10 per box',
    ROUND(CAST(45.50 * 1.08 AS NUMERIC), 2),
    CAST(ABS(-120) AS INT),
    CAST(POWER(4, 2) AS INT),
    15,
    '{"chipset": "TX-90", "voltages": [3.3, 5.0], "rohs": true}'::jsonb
),
(
    'Thermal paste extreme', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'ACME CORP SUPPLY' LIMIT 1),
    (SELECT category_id FROM categories WHERE category_name = 'Electronics' LIMIT 1),
    '1 tube (5g)',
    ROUND(CAST((15.99 / 1.05) + 2.50 AS NUMERIC), 2),
    CAST(ABS(-340) AS INT),
    0,
    50,
    '{"conductivity": "12.5 W/mK", "color": "grey"}'::jsonb
),
(
    'Leather jacket signature', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'GLOBAL LOGISTICS' LIMIT 1),
    (SELECT category_id FROM categories WHERE category_name = 'Apparel' LIMIT 1),
    '1 piece',
    ROUND(CAST(189.99 - (189.99 * 0.15) AS NUMERIC), 2),
    45,
    10,
    5,
    '{"material": "cowhide", "sizes": ["M", "L", "XL"], "color": "black"}'::jsonb
),
(
    'Heavy Duty Bolt M12', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'EURO GOODS' LIMIT 1),
    (SELECT category_id FROM categories WHERE category_name = 'Industrial Parts' LIMIT 1),
    '100 units pack',
    ROUND(CAST(12.75 * 0.90 AS NUMERIC), 2),
    1500,
    500,
    200,
    '{"grade": "8.8", "coating": "zinc", "thread_pitch": "1.75mm"}'::jsonb
),
(
    'Organic Green Tea', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'NIPPON IMPORTS' LIMIT 1),
    (SELECT category_id FROM categories WHERE category_name = 'Foodstuffs' LIMIT 1),
    '50 bags box',
    ROUND(CAST((8.50 * 1.10) + 1.20 AS NUMERIC), 2),
    250,
    0,
    40,
    '{"origin": "Shizuoka", "organic": true}'::jsonb
);

INSERT INTO customers (customer_id, company_name, contact_name, contact_title, address, city, country, phone, loyalty_points)
VALUES 
('CUST001', 'Tech Solution Ltd', 'Alice Green', 'Lead Architect', '101 Tech Way', 'San Jose', 'USA', '408-555-0101', CAST(ROUND(150 * 1.5) AS INT)),
('CUST002', 'Global Wear Inc', 'Bob Miller', 'Inventory Manager', '88 Fashion Ave', 'New York', 'USA', '212-555-0145', CAST(ROUND(340 * 1.1) AS INT)),
('CUST003', 'Nordic Heavy Mach', 'Sven Larson', 'Procurement Specialist', 'Fjord Road 12', 'Oslo', 'Norway', '+47 22 55 99 11', CAST(ROUND(20 * 2.5) AS INT)),
('CUST004', 'Sato Wholesale', 'Yuka Sato', 'Owner', '3-5-2 Ginza', 'Tokyo', 'Japan', '+81 3 5566 7788', CAST(ROUND(1200 * 1.05) AS INT));

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, freight, ship_name, ship_address, ship_city, ship_country)
VALUES 
(
    'CUST001', 
    2, 
    CAST('2023-10-01 09:30:00' AS TIMESTAMP WITHOUT TIME ZONE),
    CAST('2023-10-01 09:30:00' AS TIMESTAMP WITHOUT TIME ZONE) + INTERVAL '7 days',
    CAST('2023-10-01 09:30:00' AS TIMESTAMP WITHOUT TIME ZONE) + INTERVAL '2 days',
    ROUND(CAST(15.50 * 1.05 AS NUMERIC), 2),
    'Tech Solution Ltd HQ', '101 Tech Way', 'San Jose', 'USA'
),
(
    'CUST002', 
    5, 
    CAST('2023-10-05 14:15:00' AS TIMESTAMP WITHOUT TIME ZONE),
    CAST('2023-10-05 14:15:00' AS TIMESTAMP WITHOUT TIME ZONE) + INTERVAL '14 days',
    CAST('2023-10-05 14:15:00' AS TIMESTAMP WITHOUT TIME ZONE) + INTERVAL '3 days',
    ROUND(CAST(45.00 + (12.50 * 0.5) AS NUMERIC), 2),
    'Global Wear Inc Warehouses', '88 Fashion Ave', 'New York', 'USA'
),
(
    'CUST003', 
    1, 
    CAST('2023-10-10 11:00:00' AS TIMESTAMP WITHOUT TIME ZONE),
    CAST('2023-10-10 11:00:00' AS TIMESTAMP WITHOUT TIME ZONE) + INTERVAL '30 days',
    CAST('2023-10-10 11:00:00' AS TIMESTAMP WITHOUT TIME ZONE) + INTERVAL '5 days',
    ROUND(CAST(150.00 * 0.95 AS NUMERIC), 2),
    'Nordic Heavy Mach Dock', 'Fjord Road 12', 'Oslo', 'Norway'
);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
VALUES 
(
    (SELECT order_id FROM orders WHERE customer_id = 'CUST001' LIMIT 1),
    (SELECT product_id FROM products WHERE product_name = 'Super micro controller v4' LIMIT 1),
    (SELECT unit_price FROM products WHERE product_name = 'Super micro controller v4' LIMIT 1),
    10,
    0.05
),
(
    (SELECT order_id FROM orders WHERE customer_id = 'CUST001' LIMIT 1),
    (SELECT product_id FROM products WHERE product_name = 'Thermal paste extreme' LIMIT 1),
    (SELECT unit_price FROM products WHERE product_name = 'Thermal paste extreme' LIMIT 1),
    15,
    0.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = 'CUST002' LIMIT 1),
    (SELECT product_id FROM products WHERE product_name = 'Leather jacket signature' LIMIT 1),
    (SELECT unit_price FROM products WHERE product_name = 'Leather jacket signature' LIMIT 1),
    5,
    0.10
),
(
    (SELECT order_id FROM orders WHERE customer_id = 'CUST003' LIMIT 1),
    (SELECT product_id FROM products WHERE product_name = 'Heavy Duty Bolt M12' LIMIT 1),
    (SELECT unit_price FROM products WHERE product_name = 'Heavy Duty Bolt M12' LIMIT 1),
    500,
    0.15
);

INSERT INTO audit_logs (table_name, action_type, old_values, new_values, performed_by)
VALUES 
(
    'suppliers', 
    'INSERT', 
    NULL, 
    (SELECT ROW_TO_JSON(t)::jsonb FROM (SELECT * FROM suppliers WHERE company_name = 'ACME CORP SUPPLY' LIMIT 1) t),
    'SYSTEM_MIGRATION'
),
(
    'products', 
    'INSERT', 
    NULL, 
    (SELECT ROW_TO_JSON(t)::jsonb FROM (SELECT * FROM products WHERE product_name = 'Super micro controller v4' LIMIT 1) t),
    'SYSTEM_MIGRATION'
),
(
    'customers', 
    'INSERT', 
    NULL, 
    (SELECT ROW_TO_JSON(t)::jsonb FROM (SELECT * FROM customers WHERE customer_id = 'CUST001' LIMIT 1) t),
    'SYSTEM_MIGRATION'
);

GRANT ALL PRIVILEGES ON TABLE suppliers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE suppliers_supplier_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE categories_category_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO migration_admin;

GRANT SELECT ON TABLE suppliers TO report_viewer;
GRANT SELECT ON TABLE categories TO report_viewer;
GRANT SELECT ON TABLE products TO report_viewer;
GRANT SELECT ON TABLE customers TO report_viewer;
GRANT SELECT ON TABLE orders TO report_viewer;
GRANT SELECT ON TABLE order_items TO report_viewer;

ALTER TABLE suppliers ADD COLUMN temp_notes VARCHAR(255);
ALTER TABLE suppliers DROP COLUMN temp_notes;