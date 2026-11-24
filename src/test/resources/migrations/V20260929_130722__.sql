DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS discount_applications;
DROP TABLE IF EXISTS discounts;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS warehouse_inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS api_gateway_user;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS inventory_manager;

CREATE USER api_gateway_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE,
    registration_ip VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_type VARCHAR(50) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(100),
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    supplier_id INTEGER REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    unit_price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse_inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(50) NOT NULL,
    aisle_number INTEGER,
    shelf_number INTEGER,
    bin_number INTEGER,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_point INTEGER NOT NULL DEFAULT 10,
    last_counted_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    billing_address_line1 VARCHAR(255),
    billing_address_line2 VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    payment_status VARCHAR(50) DEFAULT 'Unpaid',
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_item_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    shipment_method VARCHAR(100),
    tracking_number VARCHAR(100) UNIQUE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) NOT NULL DEFAULT 'Label Created',
    shipping_weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE discounts (
    discount_id SERIAL PRIMARY KEY,
    discount_code VARCHAR(50) NOT NULL UNIQUE,
    discount_type VARCHAR(50) NOT NULL,
    value_amount NUMERIC(12, 2) NOT NULL,
    max_uses INTEGER,
    uses_count INTEGER DEFAULT 0,
    active_from TIMESTAMP WITH TIME ZONE,
    active_to TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE discount_applications (
    discount_application_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    discount_id INTEGER REFERENCES discounts(discount_id) ON DELETE CASCADE,
    applied_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values TEXT,
    new_values TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO suppliers (company_name, contact_name, contact_email, phone_number, address_line1, city, country)
VALUES
('Global Tech Corp', 'Alice Smith', 'alice@globaltech.com', '+1-555-0192', '123 Tech Way', 'San Jose', 'USA'),
('Euro Logistics & Mfg', 'Dieter Müller', 'dieter@eurologistics.de', '+49-89-123456', 'Industriestrasse 4', 'Munich', 'Germany'),
('Pacific Assembly Ltd', 'Kenji Sato', 'sato@pacificassembly.jp', '+81-3-5555-0143', '5-2-1 Chiyoda', 'Tokyo', 'Japan');

INSERT INTO categories (category_name, description)
VALUES
('Electronics', 'Gadgets, devices, and computing hardware'),
('Home & Kitchen', 'Appliances, furniture, and kitchenware'),
('Apparel', 'Clothing, shoes, and fashion accessories');

INSERT INTO products (sku, product_name, description, category_id, supplier_id, unit_price, weight_kg, dimensions_cm)
VALUES
('ELE-PHN-001', 'SmartPhone X1', 'High-end smartphone with OLED screen',
  (SELECT category_id FROM categories WHERE category_name = 'Electronics'),
  (SELECT supplier_id FROM suppliers WHERE company_name = 'Global Tech Corp'),
  899.99, 0.200, '15x7x0.8'),
('ELE-LAP-002', 'ProBook 15', '15-inch powerful professional laptop',
  (SELECT category_id FROM categories WHERE category_name = 'Electronics'),
  (SELECT supplier_id FROM suppliers WHERE company_name = 'Global Tech Corp'),
  1499.50, 1.800, '35x24x1.8'),
('HOM-BLN-001', 'NutriBlend 500', 'High-speed kitchen blender with 3 attachments',
  (SELECT category_id FROM categories WHERE category_name = 'Home & Kitchen'),
  (SELECT supplier_id FROM suppliers WHERE company_name = 'Euro Logistics & Mfg'),
  89.99, 2.500, '20x20x40'),
('APP-TSH-001', 'Classic Cotton Tee', '100% organic cotton crew neck t-shirt',
  (SELECT category_id FROM categories WHERE category_name = 'Apparel'),
  (SELECT supplier_id FROM suppliers WHERE company_name = 'Pacific Assembly Ltd'),
  19.99, 0.150, '30x25x1');

INSERT INTO warehouse_inventory (product_id, warehouse_code, aisle_number, shelf_number, bin_number, quantity_on_hand, quantity_reserved)
SELECT product_id, 'WH-EAST-01', 10, 5, 12, 150, 5 FROM products WHERE sku LIKE 'ELE%';

INSERT INTO warehouse_inventory (product_id, warehouse_code, aisle_number, shelf_number, bin_number, quantity_on_hand, quantity_reserved)
SELECT product_id, 'WH-WEST-02', 20, 5, 12, 300, 0 FROM products WHERE sku NOT LIKE 'ELE%';

INSERT INTO customers (first_name, last_name, email, password_hash, phone_number, is_active)
VALUES
('John', 'Doe', 'john.doe@example.com', '$2b$12$eImiTXuWVxfM37uY4bDfVex8V973uH.I1yBH7vUunq0v999.u999.', '+1-555-0101', TRUE),
('Jane', 'Smith', 'jane.smith@example.com', '$2b$12$eImiTXuWVxfM37uY4bDfVex8V973uH.I1yBH7vUunq0v999.u999.', '+1-555-0102', TRUE),
('Robert', 'Johnson', 'robert.j@example.com', '$2b$12$eImiTXuWVxfM37uY4bDfVex8V973uH.I1yBH7vUunq0v999.u999.', '+1-555-0103', FALSE);

INSERT INTO customer_addresses (customer_id, address_type, address_line1, city, state_province, postal_code, country, is_default)
VALUES
((SELECT customer_id FROM customers WHERE email = 'john.doe@example.com'), 'Shipping', '456 Elm St', 'Denver', 'CO', '80202', 'USA', TRUE),
((SELECT customer_id FROM customers WHERE email = 'jane.smith@example.com'), 'Shipping', '789 Oak Ave', 'Seattle', 'WA', '98101', 'USA', TRUE);

INSERT INTO discounts (discount_code, discount_type, value_amount, max_uses, active_from, active_to)
VALUES
('WELCOME10', 'Percentage', 10.00, 100, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '30 days'),
('FREESHIP', 'Flat Rate', 15.00, 500, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '60 days');

INSERT INTO orders (customer_id, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country, subtotal_amount, tax_amount, shipping_cost, total_amount, order_status, payment_method, payment_status)
VALUES
(
    (SELECT customer_id FROM customers WHERE email = 'john.doe@example.com'),
    '456 Elm St', 'Denver', 'CO', '80202', 'USA',
    919.98, 73.60, 15.00, 1008.58, 'Processing', 'Credit Card', 'Paid'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_item_price)
VALUES
(
    (SELECT order_id FROM orders LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'ELE-PHN-001'),
    1, 899.99, 0.00, 899.99
),
(
    (SELECT order_id FROM orders LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'APP-TSH-001'),
    1, 19.99, 0.00, 19.99
);

INSERT INTO shipments (order_id, carrier_name, shipment_method, tracking_number, estimated_delivery, shipment_status, shipping_weight_kg)
VALUES
(
    (SELECT order_id FROM orders LIMIT 1),
    'FedEx', 'Standard Overnight', 'FX-88192039-US', CURRENT_TIMESTAMP + INTERVAL '1 day', 'In Transit', 0.350
);

WITH order_reservations AS (
    SELECT
        oi.product_id,
        SUM(oi.quantity) AS total_reserved
    FROM order_items oi
    JOIN orders o ON o.order_id = oi.order_id
    WHERE o.order_status = 'Processing'
    GROUP BY oi.product_id
)
UPDATE warehouse_inventory wi
SET
    quantity_reserved = wi.quantity_reserved + orr.total_reserved,
    quantity_on_hand = wi.quantity_on_hand - orr.total_reserved,
    updated_at = CURRENT_TIMESTAMP
FROM order_reservations orr
WHERE wi.product_id = orr.product_id;

GRANT USAGE ON SCHEMA public TO api_gateway_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO inventory_manager;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO api_gateway_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO api_gateway_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_addresses TO api_gateway_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO api_gateway_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO api_gateway_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE discount_applications TO api_gateway_user;
GRANT SELECT ON TABLE products TO api_gateway_user;
GRANT SELECT ON TABLE categories TO api_gateway_user;
GRANT SELECT ON TABLE discounts TO api_gateway_user;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE customer_addresses TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE suppliers TO reporting_user;
GRANT SELECT ON TABLE warehouse_inventory TO reporting_user;
GRANT SELECT ON TABLE shipments TO reporting_user;
GRANT SELECT ON TABLE discounts TO reporting_user;
GRANT SELECT ON TABLE discount_applications TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE warehouse_inventory TO inventory_manager;
GRANT SELECT ON TABLE products TO inventory_manager;
GRANT SELECT ON TABLE suppliers TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO inventory_manager;