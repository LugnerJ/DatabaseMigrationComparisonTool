DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP SEQUENCE IF EXISTS audit_logs_seq;
DROP SEQUENCE IF EXISTS order_items_seq;
DROP SEQUENCE IF EXISTS orders_seq;
DROP SEQUENCE IF EXISTS products_seq;
DROP SEQUENCE IF EXISTS categories_seq;
DROP SEQUENCE IF EXISTS customers_seq;

DROP ROLE IF EXISTS inventory_manager;
DROP ROLE IF EXISTS sales_clerk;
DROP ROLE IF EXISTS audit_reader;

CREATE ROLE inventory_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_clerk WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE audit_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE categories_seq START WITH 1000 INCREMENT BY 10;
CREATE SEQUENCE products_seq START WITH 1000 INCREMENT BY 5;
CREATE SEQUENCE customers_seq START WITH 5000 INCREMENT BY 1;
CREATE SEQUENCE orders_seq START WITH 10000 INCREMENT BY 1;
CREATE SEQUENCE order_items_seq START WITH 50000 INCREMENT BY 1;
CREATE SEQUENCE audit_logs_seq START WITH 1 INCREMENT BY 1;

CREATE TABLE categories (
    category_id INT PRIMARY KEY DEFAULT nextval('categories_seq'),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    system_code VARCHAR(50) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INT PRIMARY KEY DEFAULT nextval('products_seq'),
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    cost_price NUMERIC(15, 4) NOT NULL CHECK (cost_price >= 0),
    retail_price NUMERIC(15, 4) NOT NULL CHECK (retail_price >= cost_price),
    quantity_in_stock INT NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    reorder_level INT NOT NULL DEFAULT 10 CHECK (reorder_level >= 0),
    weight_lbs NUMERIC(8, 3) DEFAULT 1.000 CHECK (weight_lbs > 0.0),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY DEFAULT nextval('customers_seq'),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    loyalty_tier VARCHAR(20) DEFAULT 'BRONZE' CHECK (loyalty_tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM')),
    account_balance NUMERIC(12, 2) DEFAULT 0.00 CHECK (account_balance >= -1000.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY DEFAULT nextval('orders_seq'),
    customer_id INT REFERENCES customers(customer_id),
    order_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL CHECK (order_status IN ('DRAFT', 'PENDING', 'PAID', 'SHIPPED', 'COMPLETED', 'CANCELLED')),
    shipping_street VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(50) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0825 CHECK (tax_rate >= 0.0),
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 CHECK (shipping_cost >= 0.00),
    estimated_delivery_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY DEFAULT nextval('order_items_seq'),
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity_ordered INT NOT NULL CHECK (quantity_ordered > 0),
    unit_price_charged NUMERIC(15, 4) NOT NULL CHECK (unit_price_charged >= 0),
    discount_amount NUMERIC(15, 4) DEFAULT 0.0000 CHECK (discount_amount >= 0)
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY DEFAULT nextval('audit_logs_seq'),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    db_user VARCHAR(100) DEFAULT CURRENT_USER,
    target_table VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_identifier INT NOT NULL,
    old_state_summary TEXT,
    new_state_summary TEXT
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku_lookup ON products(sku);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(event_timestamp);

INSERT INTO categories (category_name, description, system_code) VALUES 
('Hardware Electronics', 'Microcontrollers, sensors, development boards, and active electronic components.', 'HW-ELEC-01'),
('Industrial Power Tools', 'Heavy-duty power equipment, safety gear, drilling machines, and storage accessories.', 'IND-TOOL-02'),
('Enterprise Server Gear', 'Network appliances, servers, rack-mount cabinets, and specialized optic cabling.', 'ENT-SRV-03');

INSERT INTO products (category_id, product_name, sku, cost_price, retail_price, quantity_in_stock, reorder_level, weight_lbs) VALUES 
(
    (SELECT category_id FROM categories WHERE system_code = 'HW-ELEC-01'), 
    'SupraController MCU-900', 
    'SKU-MCU-900-X', 
    14.5000, 
    29.9900, 
    450, 
    50, 
    0.150
),
(
    (SELECT category_id FROM categories WHERE system_code = 'HW-ELEC-01'), 
    'High Precision Thermistor Probe v2', 
    'SKU-THERM-V2-P', 
    2.1000, 
    5.4900, 
    1200, 
    200, 
    0.050
),
(
    (SELECT category_id FROM categories WHERE system_code = 'IND-TOOL-02'), 
    'Brushless Impact Driver 24V MAX', 
    'SKU-DRIV-24V-B', 
    89.0000, 
    149.9900, 
    85, 
    15, 
    4.200
),
(
    (SELECT category_id FROM categories WHERE system_code = 'ENT-SRV-03'), 
    '12U Desktop Server Rack Enclosure', 
    'SKU-RACK-12U-D', 
    120.0000, 
    249.9900, 
    12, 
    3, 
    34.500
);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance) VALUES 
('Alexander', 'Hamilton', 'ahamilton@treasury.gov', '202-555-0143', 'GOLD', 150.00),
('Grace', 'Hopper', 'ghopper@navy.mil', '703-555-0199', 'PLATINUM', 840.50),
('Ada', 'Lovelace', 'alovelace@analytical.org', '44-20-7946-0958', 'SILVER', 0.00);

INSERT INTO orders (customer_id, order_status, shipping_street, shipping_city, shipping_state, shipping_postal_code, shipping_country, tax_rate, shipping_cost, estimated_delivery_date) VALUES 
(
    (SELECT customer_id FROM customers WHERE email = 'ghopper@navy.mil'),
    'PAID',
    '8500 Arlington Blvd',
    'Fairfax',
    'VA',
    '22031',
    'USA',
    0.0600,
    15.00,
    CURRENT_TIMESTAMP + INTERVAL '5 days'
),
(
    (SELECT customer_id FROM customers WHERE email = 'alovelace@analytical.org'),
    'PENDING',
    '12 St James''s Square',
    'London',
    'Greater London',
    'SW1Y 4JH',
    'United Kingdom',
    0.2000,
    35.50,
    CURRENT_TIMESTAMP + INTERVAL '8 days'
);

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_charged, discount_amount) VALUES 
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'ghopper@navy.mil') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'SKU-MCU-900-X'),
    10,
    29.9900,
    15.0000
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'ghopper@navy.mil') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'SKU-THERM-V2-P'),
    50,
    5.4900,
    0.0000
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alovelace@analytical.org') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'SKU-RACK-12U-D'),
    1,
    249.9900,
    0.0000
);

INSERT INTO audit_logs (target_table, action_type, record_identifier, old_state_summary, new_state_summary) VALUES 
('categories', 'INSERT', (SELECT category_id FROM categories WHERE system_code = 'HW-ELEC-01'), NULL, 'Created category Hardware Electronics with system_code HW-ELEC-01'),
('products', 'INSERT', (SELECT product_id FROM products WHERE sku = 'SKU-MCU-900-X'), NULL, 'Created product SupraController MCU-900 with starting stock 450');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT CONNECT ON DATABASE postgres TO inventory_manager;
GRANT CONNECT ON DATABASE postgres TO sales_clerk;
GRANT CONNECT ON DATABASE postgres TO audit_reader;

GRANT USAGE ON SCHEMA public TO inventory_manager;
GRANT USAGE ON SCHEMA public TO sales_clerk;
GRANT USAGE ON SCHEMA public TO audit_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO inventory_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE categories_seq TO inventory_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_seq TO inventory_manager;

GRANT SELECT ON TABLE categories TO sales_clerk;
GRANT SELECT ON TABLE products TO sales_clerk;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO sales_clerk;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO sales_clerk;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO sales_clerk;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_seq TO sales_clerk;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_seq TO sales_clerk;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_seq TO sales_clerk;

GRANT SELECT, INSERT ON TABLE audit_logs TO inventory_manager;
GRANT SELECT, INSERT ON TABLE audit_logs TO sales_clerk;
GRANT SELECT ON TABLE audit_logs TO audit_reader;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_seq TO inventory_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_seq TO sales_clerk;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_seq TO audit_reader;