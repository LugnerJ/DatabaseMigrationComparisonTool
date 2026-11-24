DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS migration_audit_log;

DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE warehouses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(255) NOT NULL,
    capacity INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    weight NUMERIC(8, 2),
    category VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    warehouse_id INT NOT NULL REFERENCES warehouses(id),
    product_id INT NOT NULL REFERENCES products(id),
    quantity INT DEFAULT 0 NOT NULL,
    last_updated TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (warehouse_id, product_id)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address VARCHAR(500) NOT NULL
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(id),
    product_id INT NOT NULL REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE shipping_details (
    order_id INT PRIMARY KEY REFERENCES orders(id),
    tracking_number VARCHAR(100) NOT NULL UNIQUE,
    carrier VARCHAR(100) NOT NULL,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    delivered_at TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE migration_audit_log (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    executed_by VARCHAR(100) NOT NULL,
    executed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_message TEXT
);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE orders ADD COLUMN notes TEXT;

INSERT INTO customers (first_name, last_name, email, phone, status, notes) VALUES
(
    COALESCE(SUBSTRING('Alexander' FROM 1 FOR 9), 'Alex'),
    COALESCE(UPPER('Hamilton'), 'HAMILTON'),
    LOWER(CONCAT('alexander', '.', 'hamilton', '@', 'federalist-example-domain-name-long-suffix.org')),
    CONCAT('+1-', LPAD('555', 3, '0'), '-', LPAD('123', 3, '0'), '-', LPAD('4567', 4, '0')),
    CASE WHEN (100 * 2 / 5) > 30 THEN 'active' ELSE 'inactive' END,
    'Initial migration user bootstrapped via a complex SQL block utilizing extensive string manipulations, case switches, and arithmetic checks for schema validation purposes.'
);

INSERT INTO customers (first_name, last_name, email, phone, status, notes) VALUES
(
    COALESCE(SUBSTRING('Elizabeth' FROM 1 FOR 9), 'Liz'),
    COALESCE(UPPER('Schuyler'), 'SCHUYLER'),
    LOWER(CONCAT('elizabeth', '.', 'schuyler', '@', 'patriot-example-domain-name-long-suffix.org')),
    CONCAT('+1-', LPAD('555', 3, '0'), '-', LPAD('987', 3, '0'), '-', LPAD('6543', 4, '0')),
    'active',
    'Secondary test account created for multi-address routing tests and complex database performance optimization evaluation.'
);

INSERT INTO customers (first_name, last_name, email, phone, status, notes) VALUES
(
    COALESCE(SUBSTRING('Thomas' FROM 1 FOR 6), 'Tom'),
    COALESCE(UPPER('Jefferson'), 'JEFFERSON'),
    LOWER(CONCAT('thomas', '.', 'jefferson', '@', 'virginia-example-domain-name-long-suffix.org')),
    CONCAT('+1-', LPAD('555', 3, '0'), '-', LPAD('111', 3, '0'), '-', LPAD('2222', 4, '0')),
    'active',
    'Tertiary account representing high-value enterprise consumer profiles with custom delivery instructions and strict SLA criteria.'
);

INSERT INTO warehouses (name, location, capacity, is_active) VALUES
(
    CONCAT('East Coast Logistics Hub ', UPPER('Alpha')),
    CONCAT('100 Industrial Parkway, Suite ', CAST(100 + 42 AS VARCHAR), ', Newark, NJ'),
    (15000 * 2) + 5000,
    CASE WHEN CURRENT_DATE >= '2020-01-01'::DATE THEN TRUE ELSE FALSE END
);

INSERT INTO warehouses (name, location, capacity, is_active) VALUES
(
    CONCAT('West Coast Fulfillment Center ', UPPER('Beta')),
    CONCAT('500 Pacific Boulevard, Bay ', CAST(200 + 15 AS VARCHAR), ', Oakland, CA'),
    (25000 * 3) - 10000,
    CASE WHEN LENGTH('Oakland') > 5 THEN TRUE ELSE FALSE END
);

INSERT INTO warehouses (name, location, capacity, is_active) VALUES
(
    CONCAT('Central Distribution Base ', UPPER('Gamma')),
    CONCAT('750 Heartland Expressway, Dock ', CAST(50 * 3 AS VARCHAR), ', Chicago, IL'),
    (40000 * 1) + 20000,
    TRUE
);

INSERT INTO products (sku, name, description, price, weight, category) VALUES
(
    UPPER(CONCAT('PROD-', SUBSTRING(MD5('Electronics'), 1, 8))),
    'Quantum Quantum-Flux Capacitor X-1',
    CONCAT('A high-precision ', LOWER('Flux Capacitor'), ' designed for temporal stability and high energy throughput. Supports up to ', CAST(1.21 AS VARCHAR), ' Gigawatts of electrical energy transfer.'),
    ROUND(CAST(1299.99 * 1.05 AS NUMERIC), 2),
    CAST(15.45 * 2.20462 AS NUMERIC(8,2)),
    'Hardware'
);

INSERT INTO products (sku, name, description, price, weight, category) VALUES
(
    UPPER(CONCAT('PROD-', SUBSTRING(MD5('Apparel'), 1, 8))),
    'Hyper-Thread Nanofiber Jacket',
    CONCAT('A resilient ', LOWER('nanofiber protective jacket'), ' offering superior thermal regulation and water resistance. Ideal for extreme climates ranging from ', CAST(-50 AS VARCHAR), 'C to ', CAST(120 AS VARCHAR), 'C.'),
    ROUND(CAST(249.50 * 0.90 AS NUMERIC), 2),
    CAST(0.85 * 2.20462 AS NUMERIC(8,2)),
    'Apparel'
);

INSERT INTO products (sku, name, description, price, weight, category) VALUES
(
    UPPER(CONCAT('PROD-', SUBSTRING(MD5('Kitchen'), 1, 8))),
    'Smart-Brew Automated Espresso Matrix',
    CONCAT('Fully programmable ', LOWER('espresso machine'), ' with neural-network taste profiling. Connects with home automation networks to brew coffee dynamically based on circadian sleep cycles.'),
    ROUND(CAST(899.00 AS NUMERIC), 2),
    CAST(8.20 * 2.20462 AS NUMERIC(8,2)),
    'Appliances'
);

INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(
    (SELECT id FROM warehouses WHERE name LIKE '%ALPHA%' LIMIT 1),
    (SELECT id FROM products WHERE sku LIKE 'PROD-%' ORDER BY id LIMIT 1),
    (150 + 25) * 2
);

INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(
    (SELECT id FROM warehouses WHERE name LIKE '%BETA%' LIMIT 1),
    (SELECT id FROM products WHERE sku LIKE 'PROD-%' ORDER BY id LIMIT 1),
    (300 - 50) * 1
);

INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(
    (SELECT id FROM warehouses WHERE name LIKE '%GAMMA%' LIMIT 1),
    (SELECT id FROM products WHERE sku LIKE 'PROD-%' ORDER BY id LIMIT 1 OFFSET 1),
    (500 * 3) / 2
);

INSERT INTO inventory (warehouse_id, product_id, quantity) VALUES
(
    (SELECT id FROM warehouses WHERE name LIKE '%ALPHA%' LIMIT 1),
    (SELECT id FROM products WHERE sku LIKE 'PROD-%' ORDER BY id LIMIT 1 OFFSET 2),
    (75 * 4) + 12
);

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_address) VALUES
(
    (SELECT id FROM customers WHERE email LIKE 'alexander.%' LIMIT 1),
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    'completed',
    (1364.99 * 1) + (224.55 * 2),
    CONCAT('Grange Estate, ', CAST(123 AS VARCHAR), ' Grange Road, Manhattan, NY 10031')
);

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_address) VALUES
(
    (SELECT id FROM customers WHERE email LIKE 'elizabeth.%' LIMIT 1),
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    'processing',
    (899.00 * 1),
    CONCAT('Albany Mansion, ', CAST(50 AS VARCHAR), ' State Street, Albany, NY 12207')
);

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_address) VALUES
(
    (SELECT id FROM customers WHERE email LIKE 'thomas.%' LIMIT 1),
    CURRENT_TIMESTAMP - INTERVAL '1 days',
    'pending',
    (1364.99 * 2) + (899.00 * 3),
    CONCAT('Monticello Estate, ', CAST(999 AS VARCHAR), ' Monticello Loop, Charlottesville, VA 22902')
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(
    (SELECT id FROM orders ORDER BY id LIMIT 1 OFFSET 0),
    (SELECT id FROM products ORDER BY id LIMIT 1 OFFSET 0),
    1,
    (SELECT price FROM products ORDER BY id LIMIT 1 OFFSET 0),
    0.00
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(
    (SELECT id FROM orders ORDER BY id LIMIT 1 OFFSET 0),
    (SELECT id FROM products ORDER BY id LIMIT 1 OFFSET 1),
    2,
    (SELECT price FROM products ORDER BY id LIMIT 1 OFFSET 1),
    5.50
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(
    (SELECT id FROM orders ORDER BY id LIMIT 1 OFFSET 1),
    (SELECT id FROM products ORDER BY id LIMIT 1 OFFSET 2),
    1,
    (SELECT price FROM products ORDER BY id LIMIT 1 OFFSET 2),
    10.00
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(
    (SELECT id FROM orders ORDER BY id LIMIT 1 OFFSET 2),
    (SELECT id FROM products ORDER BY id LIMIT 1 OFFSET 0),
    2,
    (SELECT price FROM products ORDER BY id LIMIT 1 OFFSET 0),
    0.00
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(
    (SELECT id FROM orders ORDER BY id LIMIT 1 OFFSET 2),
    (SELECT id FROM products ORDER BY id LIMIT 1 OFFSET 2),
    3,
    (SELECT price FROM products ORDER BY id LIMIT 1 OFFSET 2),
    2.50
);

INSERT INTO shipping_details (order_id, tracking_number, carrier, shipped_at, delivered_at, shipping_cost) VALUES
(
    (SELECT id FROM orders ORDER BY id LIMIT 1 OFFSET 0),
    UPPER(CONCAT('TRK-', SUBSTRING(MD5('Carrier1'), 1, 12))),
    'FedEx Ground',
    CURRENT_TIMESTAMP - INTERVAL '8 days',
    CURRENT_TIMESTAMP - INTERVAL '4 days',
    CAST(15.75 + (15.45 * 0.5) AS NUMERIC(10, 2))
);

INSERT INTO shipping_details (order_id, tracking_number, carrier, shipped_at, delivered_at, shipping_cost) VALUES
(
    (SELECT id FROM orders ORDER BY id LIMIT 1 OFFSET 1),
    UPPER(CONCAT('TRK-', SUBSTRING(MD5('Carrier2'), 1, 12))),
    'UPS Next Day Air',
    CURRENT_TIMESTAMP - INTERVAL '3 days',
    NULL,
    CAST(45.00 + (8.20 * 1.2) AS NUMERIC(10, 2))
);

UPDATE orders
SET total_amount = COALESCE(
    (SELECT SUM((oi.unit_price - oi.discount) * oi.quantity)
     FROM order_items oi
     WHERE oi.order_id = orders.id), 
    0.00
)
WHERE orders.status = 'processing' OR orders.status = 'pending';

UPDATE customers
SET notes = CONCAT(
    COALESCE(notes, ''),
    ' | Verified on ',
    CAST(CURRENT_DATE AS VARCHAR),
    ' Status: ',
    UPPER(status)
)
WHERE status = 'active';

INSERT INTO migration_audit_log (event_name, executed_by, log_message) VALUES
(
    'SCHEMA_MIGRATION',
    CURRENT_USER,
    CONCAT(
        'Successfully migrated and populated database tables: ',
        'customers, warehouses, products, inventory, orders, order_items, shipping_details. ',
        'A total of ',
        CAST((SELECT COUNT(*) FROM customers) AS VARCHAR),
        ' customers and ',
        CAST((SELECT COUNT(*) FROM products) AS VARCHAR),
        ' products have been seeded dynamically.'
    )
);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_read_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_write_user;

GRANT USAGE ON SCHEMA public TO app_read_user;
GRANT USAGE ON SCHEMA public TO app_write_user;

GRANT SELECT ON customers TO app_read_user;
GRANT SELECT ON warehouses TO app_read_user;
GRANT SELECT ON products TO app_read_user;
GRANT SELECT ON inventory TO app_read_user;
GRANT SELECT ON orders TO app_read_user;
GRANT SELECT ON order_items TO app_read_user;
GRANT SELECT ON shipping_details TO app_read_user;
GRANT SELECT ON migration_audit_log TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipping_details TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON migration_audit_log TO app_write_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;