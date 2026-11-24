DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_prices;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;

DROP USER IF EXISTS migration_reporting_user;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    location TEXT NOT NULL,
    square_footage INTEGER,
    is_refrigerated BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    postal_code VARCHAR(20),
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    weight_kg NUMERIC(10,4),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_prices (
    price_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    warehouse_id INTEGER NOT NULL REFERENCES warehouses(warehouse_id),
    price_amount NUMERIC(12,2) NOT NULL,
    discount_rate NUMERIC(5,2) DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    order_status VARCHAR(50) NOT NULL,
    shipping_cost NUMERIC(12,2) DEFAULT 0.00,
    total_tax NUMERIC(12,2) DEFAULT 0.00,
    subtotal_amount NUMERIC(12,2) DEFAULT 0.00,
    total_amount NUMERIC(12,2) DEFAULT 0.00,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount_applied NUMERIC(12,2) DEFAULT 0.00,
    tax_rate NUMERIC(5,2) DEFAULT 0.05
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    row_id INTEGER NOT NULL,
    query_executed TEXT,
    executed_by VARCHAR(100),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE warehouses ADD CONSTRAINT unique_warehouse_name UNIQUE (name);

INSERT INTO warehouses (name, location, square_footage, is_refrigerated) VALUES
('Central Berlin Hub', 'Berlin, Germany - Sector A', 15000, FALSE),
('Munich Cold Storage', 'Munich, Germany - Sector Cold', 8500, TRUE),
('Hamburg Port Logistics', 'Hamburg, Germany - Dock 4', 22000, FALSE),
('Frankfurt Express', 'Frankfurt, Germany - Cargo City', 12000, FALSE);

INSERT INTO customers (first_name, last_name, email, phone, postal_code, loyalty_points) VALUES
('John', 'Doe', 'john.doe@example.com', '+491701111111', '10115', 120),
('Jane', 'Smith', 'jane.smith@example.com', '+491702222222', '80331', 450),
('Maximilian', 'Müller', 'max.mueller@example.com', '+491703333333', '20095', 15),
('Emma', 'Schmidt', 'emma.schmidt@example.com', '+491704444444', '60311', 890),
('Lucas', 'Fischer', 'lucas.fischer@example.com', '+491705555555', '50667', 0);

INSERT INTO products (sku, name, description, category, weight_kg) VALUES
('PROD-CHOC-001', 'Artisanal Dark Chocolate', '70% Cocoa single origin dark chocolate bar', 'Confectionery', 0.1000),
('PROD-BEER-002', 'Bavarian Lager Craft Beer', 'Traditional craft lager brewed in Munich', 'Beverages', 0.5000),
('PROD-COFF-003', 'Ethiopian Arabica Coffee Beans', 'Whole bean medium roast organic coffee', 'Beverages', 1.0000),
('PROD-CHIP-004', 'Organic Sea Salt Potato Chips', 'Hand-cooked kettle potato chips', 'Snacks', 0.1500),
('PROD-MUGS-005', 'Ceramic Travel Coffee Mug', 'Double-walled insulated ceramic travel mug', 'Houseware', 0.3500);

INSERT INTO product_prices (product_id, warehouse_id, price_amount, discount_rate, start_date, end_date)
SELECT 
    p.product_id,
    w.warehouse_id,
    CASE 
        WHEN p.category = 'Confectionery' THEN ROUND(CAST(4.99 * (1.0 + (w.square_footage / 100000.0)) + (LENGTH(p.name) * 0.01) AS NUMERIC), 2)
        WHEN p.category = 'Beverages' AND w.is_refrigerated = TRUE THEN ROUND(CAST(8.49 * 1.15 - (w.warehouse_id * 0.05) AS NUMERIC), 2)
        WHEN p.category = 'Beverages' AND w.is_refrigerated = FALSE THEN ROUND(CAST(7.99 * 0.95 + (w.warehouse_id * 0.02) AS NUMERIC), 2)
        WHEN p.category = 'Snacks' THEN ROUND(CAST(2.29 + (LENGTH(p.sku) / 10.0) + (w.square_footage / 50000.0) AS NUMERIC), 2)
        ELSE ROUND(CAST(14.99 - (w.warehouse_id * 0.5) + (EXTRACT(MONTH FROM CURRENT_DATE) * 0.1) AS NUMERIC), 2)
    END AS price_amount,
    CASE 
        WHEN w.is_refrigerated = TRUE THEN 5.00
        ELSE ROUND(CAST(ABS(SIN(CAST(w.warehouse_id AS NUMERIC)) * 10.0) AS NUMERIC), 2)
    END AS discount_rate,
    CURRENT_DATE - INTERVAL '30 days' AS start_date,
    CASE 
        WHEN w.warehouse_id % 2 = 0 THEN CURRENT_DATE + CAST((w.warehouse_id * 30) || ' days' AS INTERVAL)
        ELSE NULL
    END AS end_date
FROM products p
CROSS JOIN warehouses w;

INSERT INTO orders (customer_id, warehouse_id, order_status, shipping_cost, total_tax, subtotal_amount, total_amount, order_date)
VALUES (
    (SELECT customer_id FROM customers WHERE email = 'john.doe@example.com'),
    (SELECT warehouse_id FROM warehouses WHERE name = 'Central Berlin Hub'),
    'Completed',
    ROUND(CAST(4.95 + (15000 / 5000.0) AS NUMERIC), 2),
    0.00,
    0.00,
    0.00,
    CURRENT_TIMESTAMP - INTERVAL '10 days'
),
(
    (SELECT customer_id FROM customers WHERE email = 'jane.smith@example.com'),
    (SELECT warehouse_id FROM warehouses WHERE name = 'Munich Cold Storage'),
    'Processing',
    ROUND(CAST(2.50 * 1.25 AS NUMERIC), 2),
    0.00,
    0.00,
    0.00,
    CURRENT_TIMESTAMP - INTERVAL '2 days'
),
(
    (SELECT customer_id FROM customers WHERE email = 'emma.schmidt@example.com'),
    (SELECT warehouse_id FROM warehouses WHERE name = 'Hamburg Port Logistics'),
    'Shipped',
    0.00,
    0.00,
    0.00,
    0.00,
    CURRENT_TIMESTAMP - INTERVAL '1 days'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, tax_rate)
SELECT 
    o.order_id,
    p.product_id,
    CASE 
        WHEN p.sku = 'PROD-CHOC-001' THEN 5
        WHEN p.sku = 'PROD-BEER-002' THEN 12
        WHEN p.sku = 'PROD-COFF-003' THEN 2
        ELSE 3
    END AS quantity,
    pp.price_amount AS unit_price,
    ROUND(CAST(pp.price_amount * (pp.discount_rate / 100.0) AS NUMERIC), 2) AS discount_applied,
    0.19 AS tax_rate
FROM orders o
JOIN warehouses w ON o.warehouse_id = w.warehouse_id
JOIN products p ON (
    (o.order_id % 3 = 1 AND p.sku IN ('PROD-CHOC-001', 'PROD-COFF-003')) OR
    (o.order_id % 3 = 2 AND p.sku IN ('PROD-BEER-002', 'PROD-CHIP-004')) OR
    (o.order_id % 3 = 0 AND p.sku IN ('PROD-MUGS-005', 'PROD-COFF-003'))
)
JOIN product_prices pp ON pp.product_id = p.product_id AND pp.warehouse_id = w.warehouse_id;

UPDATE orders o
SET 
    subtotal_amount = COALESCE((
        SELECT SUM((oi.unit_price - oi.discount_applied) * oi.quantity)
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.00),
    total_tax = COALESCE((
        SELECT SUM(ROUND(CAST(((oi.unit_price - oi.discount_applied) * oi.quantity) * oi.tax_rate AS NUMERIC), 2))
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.00)
WHERE o.order_id IN (SELECT order_id FROM orders);

UPDATE orders o
SET 
    total_amount = subtotal_amount + total_tax + shipping_cost
WHERE o.order_id IN (SELECT order_id FROM orders);

UPDATE customers c
SET loyalty_points = loyalty_points + COALESCE((
    SELECT CAST(FLOOR(SUM(o.total_amount) / 10.0) AS INTEGER)
    FROM orders o
    WHERE o.customer_id = c.customer_id AND o.order_status = 'Completed'
), 0)
WHERE c.customer_id IN (SELECT DISTINCT customer_id FROM orders);

INSERT INTO audit_logs (table_name, operation, row_id, query_executed, executed_by)
SELECT 
    'customers' AS table_name,
    'UPDATE' AS operation,
    customer_id,
    'UPDATE customers SET loyalty_points = loyalty_points + FLOOR(total_amount/10) WHERE customer_id = ' || CAST(customer_id AS VARCHAR),
    CURRENT_USER
FROM customers
WHERE loyalty_points > 0;

REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE product_prices FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT SELECT ON TABLE products TO migration_reporting_user;
GRANT SELECT ON TABLE product_prices TO migration_reporting_user;
GRANT SELECT ON TABLE warehouses TO migration_reporting_user;
GRANT SELECT ON TABLE orders TO migration_reporting_user;
GRANT SELECT ON TABLE order_items TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO migration_app_user;
GRANT SELECT ON TABLE products TO migration_app_user;
GRANT SELECT ON TABLE product_prices TO migration_app_user;
GRANT SELECT ON TABLE warehouses TO migration_app_user;
GRANT INSERT ON TABLE audit_logs TO migration_app_user;

GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE product_prices TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE warehouses TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

GRANT ALL PRIVILEGES ON SEQUENCE customers_customer_id_seq TO migration_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE products_product_id_seq TO migration_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE product_prices_price_id_seq TO migration_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE warehouses_warehouse_id_seq TO migration_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE orders_order_id_seq TO migration_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE order_items_order_item_id_seq TO migration_admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_log_id_seq TO migration_admin_user;