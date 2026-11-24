DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_warehouse_code UNIQUE (warehouse_code),
    CONSTRAINT chk_warehouse_code_length CHECK (char_length(warehouse_code) >= 3)
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(150),
    contact_phone VARCHAR(50),
    tax_identification_number VARCHAR(50),
    payment_terms VARCHAR(100) DEFAULT 'NET_30' NOT NULL,
    is_preferred BOOLEAN DEFAULT FALSE NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_tax_id UNIQUE (tax_identification_number),
    CONSTRAINT chk_email_format CHECK (contact_email LIKE '%@%.%')
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    is_vip BOOLEAN DEFAULT FALSE NOT NULL,
    metadata_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_customer_email UNIQUE (email),
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL,
    upc VARCHAR(12),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    supplier_id BIGINT REFERENCES suppliers(supplier_id) ON DELETE RESTRICT,
    warehouse_id BIGINT REFERENCES warehouses(warehouse_id) ON DELETE RESTRICT,
    price NUMERIC(12, 4) NOT NULL,
    compare_at_price NUMERIC(12, 4),
    cost_of_goods NUMERIC(12, 4) NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_sku UNIQUE (sku),
    CONSTRAINT uq_upc UNIQUE (upc),
    CONSTRAINT chk_prices CHECK (price >= 0.0000 AND cost_of_goods >= 0.0000),
    CONSTRAINT chk_stock CHECK (stock_quantity >= 0),
    CONSTRAINT chk_reorder CHECK (reorder_level >= 0)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_number VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    payment_method VARCHAR(50),
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_postal VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT uq_order_number UNIQUE (order_number),
    CONSTRAINT chk_total_amount CHECK (total_amount >= 0.00),
    CONSTRAINT chk_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED'))
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_applied NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0.0000)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE RESTRICT,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) NOT NULL,
    shipment_status VARCHAR(50) DEFAULT 'LABEL_CREATED' NOT NULL,
    weight_kg NUMERIC(8, 3),
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_shipment_status CHECK (shipment_status IN ('LABEL_CREATED', 'PICKED_UP', 'IN_TRANSIT', 'OUT_FOR_DELIVERY', 'DELIVERED', 'EXCEPTION', 'RETURNED'))
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

DROP USER IF EXISTS logistics_admin;
DROP USER IF EXISTS sales_analyst;

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO logistics_admin;
GRANT USAGE ON SCHEMA public TO sales_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO logistics_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO logistics_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO logistics_admin;
GRANT SELECT ON TABLE customers TO logistics_admin;
GRANT SELECT, INSERT ON TABLE audit_logs TO logistics_admin;

GRANT SELECT ON TABLE customers TO sales_analyst;
GRANT SELECT ON TABLE products TO sales_analyst;
GRANT SELECT ON TABLE orders TO sales_analyst;
GRANT SELECT ON TABLE order_items TO sales_analyst;
GRANT SELECT ON TABLE warehouses TO sales_analyst;
GRANT SELECT ON TABLE suppliers TO sales_analyst;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO logistics_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_analyst;

ALTER TABLE customers ADD COLUMN preferred_shipping_method VARCHAR(50) DEFAULT 'STANDARD';
ALTER TABLE products ADD COLUMN internal_sku_notes TEXT;

INSERT INTO warehouses (warehouse_code, name, address_line1, address_line2, city, state_province, postal_code, country, is_active)
VALUES 
('WH-EAST-01', 'Primary East Coast Distribution Center', '100 Logistics Blvd', 'Suite A', 'Newark', 'NJ', '07101', 'United States', TRUE),
('WH-WEST-02', 'Secondary West Coast Fulfillment', '500 Pacific Hwy', NULL, 'Seattle', 'WA', '98101', 'United States', TRUE),
('WH-EUR-03', 'European Union Hub', 'Route de Coppet 12', 'Zone Industrielle', 'Geneva', 'Geneva', '1200', 'Switzerland', TRUE);

INSERT INTO suppliers (company_name, contact_name, contact_email, contact_phone, tax_identification_number, payment_terms, is_preferred, notes)
VALUES 
('Global Electronics Corp', 'John Doe', 'john.doe@globalelectronics.com', '+1-555-0199', 'TX-8839201-A', 'NET_45', TRUE, 'Main supplier for high-end microcontrollers and boards'),
('Logistics Supply Co', 'Jane Smith', 'jane.smith@logisticsupply.com', '+1-555-0288', 'TX-1029485-B', 'NET_30', FALSE, 'Provides custom packaging materials and heavy-duty boxes'),
('Alpine Tech Import GmbH', 'Hans Müller', 'hans.mueller@alpinetech.de', '+49-89-123456', 'DE-998877665', 'NET_14', TRUE, 'Precision metal brackets and custom enclosures');

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, is_vip, metadata_text)
VALUES
('Alice', 'Smith', 'alice.smith@example.com', '+1-555-1000', '1990-05-15', 1250, TRUE, '{"referral_source": "google", "newsletter_subscribed": true}'),
('Bob', 'Jones', 'bob.jones@example.com', '+1-555-2000', '1985-11-23', 420, FALSE, '{"referral_source": "social_media", "newsletter_subscribed": false}'),
('Charlie', 'Brown', 'charlie.brown@example.com', NULL, '1995-02-02', 0, FALSE, NULL);

INSERT INTO products (sku, upc, name, description, supplier_id, warehouse_id, price, compare_at_price, cost_of_goods, stock_quantity, reorder_level, weight_kg, is_discontinued)
VALUES
(
    'PROD-MCU-001', 
    '012345678901', 
    'MegaController v4.2', 
    'Advanced IoT Microcontroller with built-in dual band transceiver.', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'Global Electronics Corp' LIMIT 1), 
    (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-EAST-01' LIMIT 1), 
    45.9900, 
    55.0000, 
    22.5000, 
    250, 
    50, 
    0.150, 
    FALSE
),
(
    'PROD-ENC-002', 
    '012345678902', 
    'Aluminum Enclosure Type-A', 
    'Weatherproof brushed aluminum case with laser cutout markings.', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'Alpine Tech Import GmbH' LIMIT 1), 
    (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-EUR-03' LIMIT 1), 
    18.5000, 
    22.0000, 
    8.2000, 
    100, 
    20, 
    0.450, 
    FALSE
),
(
    'PROD-BOX-003', 
    NULL, 
    'Heavy Duty Shipping Box - Medium', 
    'Double-walled corrugated cardboard box. Packs of 50.', 
    (SELECT supplier_id FROM suppliers WHERE company_name = 'Logistics Supply Co' LIMIT 1), 
    (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-WEST-02' LIMIT 1), 
    32.0000, 
    NULL, 
    15.0000, 
    45, 
    10, 
    12.500, 
    FALSE
);

INSERT INTO orders (customer_id, order_number, order_status, shipping_cost, tax_amount, discount_amount, total_amount, payment_method, shipping_address_street, shipping_address_city, shipping_address_postal, shipping_address_country)
VALUES
(
    (SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com' LIMIT 1),
    'ORD-2023-10001',
    'PROCESSING',
    12.50,
    18.62,
    5.00,
    118.11,
    'CREDIT_CARD',
    '742 Evergreen Terrace',
    'Springfield',
    '90210',
    'United States'
),
(
    (SELECT customer_id FROM customers WHERE email = 'bob.jones@example.com' LIMIT 1),
    'ORD-2023-10002',
    'PENDING',
    0.00,
    6.08,
    0.00,
    38.08,
    'PAYPAL',
    '123 Fake Street',
    'Shelbyville',
    '45678',
    'United States'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, tax_applied)
VALUES
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-10001' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-MCU-001' LIMIT 1),
    2,
    45.9900,
    5.0000,
    17.4800
),
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-10001' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-ENC-002' LIMIT 1),
    1,
    18.5000,
    0.0000,
    1.1400
),
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-10002' LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-BOX-003' LIMIT 1),
    1,
    32.0000,
    0.0000,
    6.0800
);

INSERT INTO shipments (order_id, carrier_name, tracking_number, shipment_status, weight_kg, estimated_delivery, actual_delivery)
VALUES
(
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-10001' LIMIT 1),
    'FedEx',
    'FX-9920194821',
    'PICKED_UP',
    0.750,
    CURRENT_TIMESTAMP + INTERVAL '3 days',
    NULL
);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values)
VALUES
(
    'products',
    'INSERT',
    (SELECT product_id FROM products WHERE sku = 'PROD-MCU-001' LIMIT 1),
    NULL,
    '{"sku": "PROD-MCU-001", "price": 45.99, "stock_quantity": 250}'
),
(
    'orders',
    'INSERT',
    (SELECT order_id FROM orders WHERE order_number = 'ORD-2023-10001' LIMIT 1),
    NULL,
    '{"order_number": "ORD-2023-10001", "total_amount": 118.11, "status": "PROCESSING"}'
);