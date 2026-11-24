DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT (CASE WHEN RANDOM() < 0.5 THEN 'United States' ELSE 'Canada' END),
    loyalty_points INT DEFAULT (FLOOR(RANDOM() * 100)::INT),
    unsubscribed BOOLEAN DEFAULT (CASE WHEN EXTRACT(DOW FROM CURRENT_TIMESTAMP) = 0 THEN TRUE ELSE FALSE END),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP - (RANDOM() * INTERVAL '365 days')),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    street_address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    capacity_cubic_meters NUMERIC(12, 2) DEFAULT 10000.00,
    is_refrigerated BOOLEAN DEFAULT FALSE,
    operational_status VARCHAR(50) DEFAULT 'ACTIVE'
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    is_active BOOLEAN DEFAULT TRUE,
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP - (RANDOM() * INTERVAL '180 days'))
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP + INTERVAL '7 days'),
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via VARCHAR(100),
    freight_charges NUMERIC(8, 2) DEFAULT 0.00,
    ship_name VARCHAR(200),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    order_status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    item_id INT,
    product_id INT REFERENCES products(product_id),
    quantity INT DEFAULT 1,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.05,
    PRIMARY KEY (order_id, item_id)
);

CREATE TABLE inventory_transactions (
    transaction_id INT PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INT NOT NULL,
    transaction_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    performed_by VARCHAR(100) DEFAULT 'SYSTEM',
    remarks TEXT
);

INSERT INTO customers (customer_id, first_name, last_name, email, phone, postal_code, country, loyalty_points, unsubscribed)
SELECT
    g.id,
    'First_' || g.id AS first_name,
    'Last_' || g.id AS last_name,
    'user_' || g.id || '@' || (CASE WHEN g.id % 3 = 0 THEN 'gmail.com' WHEN g.id % 3 = 1 THEN 'yahoo.com' ELSE 'outlook.com' END) AS email,
    '+1-555-' || LPAD((g.id * 17)::text, 4, '0') AS phone,
    LPAD((g.id * 123)::text, 5, '0') AS postal_code,
    CASE WHEN g.id % 4 = 0 THEN 'United States' WHEN g.id % 4 = 1 THEN 'Canada' WHEN g.id % 4 = 2 THEN 'United Kingdom' ELSE 'Germany' END AS country,
    (g.id * 15) % 1000 AS loyalty_points,
    CASE WHEN g.id % 10 = 0 THEN TRUE ELSE FALSE END AS unsubscribed
FROM generate_series(1, 100) g(id);

INSERT INTO warehouses (warehouse_id, warehouse_name, street_address, city, state, postal_code, capacity_cubic_meters, is_refrigerated, operational_status)
SELECT
    w.id,
    'Warehouse ' || CASE WHEN w.id % 2 = 0 THEN 'North-' ELSE 'South-' END || w.id,
    (w.id * 100) || ' Industrial Road',
    CASE WHEN w.id % 3 = 0 THEN 'Chicago' WHEN w.id % 3 = 1 THEN 'Dallas' ELSE 'New York' END,
    CASE WHEN w.id % 3 = 0 THEN 'IL' WHEN w.id % 3 = 1 THEN 'TX' ELSE 'NY' END,
    LPAD((w.id * 987)::text, 5, '0'),
    50000.00 + (w.id * 1250.50),
    CASE WHEN w.id % 3 = 0 THEN TRUE ELSE FALSE END,
    CASE WHEN w.id % 5 = 0 THEN 'MAINTENANCE' ELSE 'ACTIVE' END
FROM generate_series(1, 10) w(id);

INSERT INTO products (product_id, sku, product_name, product_description, unit_price, weight_kg, is_active, warehouse_id)
SELECT
    p.id,
    'SKU-' || LPAD(p.id::text, 6, '0') || '-' || CHR(65 + (p.id % 26)),
    'Product_' || p.id,
    'Detailed specification sheet for product #' || p.id || ' is available upon special request.',
    ROUND((10.99 + (p.id * 3.45) - (p.id % 5) * 1.25)::numeric, 2),
    ROUND((0.500 + (p.id * 0.125))::numeric, 3),
    CASE WHEN p.id % 20 = 0 THEN FALSE ELSE TRUE END,
    1 + (p.id % 10)
FROM generate_series(1, 100) p(id);

INSERT INTO orders (order_id, customer_id, order_date, required_date, shipped_date, ship_via, freight_charges, ship_name, ship_address, ship_city, ship_postal_code, ship_country, order_status)
SELECT
    o.id,
    1 + (o.id % 100),
    CURRENT_TIMESTAMP - (o.id * INTERVAL '2 hours'),
    CURRENT_TIMESTAMP - (o.id * INTERVAL '2 hours') + INTERVAL '5 days',
    CASE WHEN o.id % 5 <> 0 THEN CURRENT_TIMESTAMP - (o.id * INTERVAL '2 hours') + INTERVAL '1 day' ELSE NULL END,
    CASE WHEN o.id % 3 = 0 THEN 'FedEx' WHEN o.id % 3 = 1 THEN 'UPS' ELSE 'DHL' END,
    ROUND((5.00 + (o.id * 0.75))::numeric, 2),
    'Recipient ' || o.id,
    (o.id * 12) || ' Maple Street',
    CASE WHEN o.id % 3 = 0 THEN 'Chicago' WHEN o.id % 3 = 1 THEN 'Dallas' ELSE 'New York' END,
    LPAD((o.id * 432)::text, 5, '0'),
    CASE WHEN o.id % 4 = 0 THEN 'United States' WHEN o.id % 4 = 1 THEN 'Canada' WHEN o.id % 4 = 2 THEN 'United Kingdom' ELSE 'Germany' END,
    CASE WHEN o.id % 5 = 0 THEN 'PENDING' WHEN o.id % 5 = 1 THEN 'SHIPPED' ELSE 'DELIVERED' END
FROM generate_series(1, 150) o(id);

INSERT INTO order_items (order_id, item_id, product_id, quantity, unit_price, discount_percentage, tax_rate)
SELECT
    o.id,
    i.item,
    1 + ((o.id + i.item * 13) % 100),
    1 + ((o.id * i.item) % 10),
    ROUND((10.99 + (((o.id + i.item * 13) % 100) * 3.45))::numeric, 2),
    CASE WHEN (o.id + i.item) % 4 = 0 THEN 0.10 WHEN (o.id + i.item) % 7 = 0 THEN 0.15 ELSE 0.00 END,
    CASE WHEN o.id % 3 = 0 THEN 0.08 WHEN o.id % 3 = 1 THEN 0.10 ELSE 0.05 END
FROM generate_series(1, 150) o(id)
CROSS JOIN generate_series(1, 3) i(item);

INSERT INTO inventory_transactions (transaction_id, product_id, warehouse_id, transaction_type, quantity_changed, transaction_timestamp, performed_by, remarks)
SELECT
    t.id,
    1 + (t.id % 100),
    1 + (t.id % 10),
    CASE WHEN t.id % 2 = 0 THEN 'STOCK_IN' ELSE 'STOCK_OUT' END,
    CASE WHEN t.id % 2 = 0 THEN 100 + (t.id % 50) ELSE -(1 + (t.id % 10)) END,
    CURRENT_TIMESTAMP - (t.id * INTERVAL '1 hour'),
    CASE WHEN t.id % 3 = 0 THEN 'ADMIN_USER' WHEN t.id % 3 = 1 THEN 'AUTOMATED_JOB' ELSE 'WAREHOUSE_STAFF' END,
    'Standard stock adjustment entry sequence ' || t.id
FROM generate_series(1, 200) t(id);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE warehouses TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE inventory_transactions TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_transactions TO migration_readwrite;

GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE warehouses TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_transactions TO migration_admin;