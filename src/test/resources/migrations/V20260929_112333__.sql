DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS stock_levels;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id BIGINT REFERENCES categories(category_id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    category_id BIGINT REFERENCES categories(category_id) ON DELETE CASCADE,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    address TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stock_levels (
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id BIGINT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 0,
    reorder_point INTEGER NOT NULL DEFAULT 10,
    last_counted TIMESTAMP,
    PRIMARY KEY (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES app_users(user_id) ON DELETE CASCADE,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipped_date TIMESTAMP,
    estimated_delivery TIMESTAMP,
    actual_delivery TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(150),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (name, description, parent_category_id)
VALUES ('Global Catalog', 'Root level of all classified inventory categories', NULL);

INSERT INTO categories (name, description, parent_category_id)
SELECT 'Consumer Electronics', 'Electronic devices intended for everyday use', category_id
FROM categories WHERE name = 'Global Catalog';

INSERT INTO categories (name, description, parent_category_id)
SELECT 'Office Equipment', 'Furniture, machines and other equipment for office use', category_id
FROM categories WHERE name = 'Global Catalog';

INSERT INTO categories (name, description, parent_category_id)
SELECT 'Smartphones', 'Mobile handheld computing platforms', category_id
FROM categories WHERE name = 'Consumer Electronics';

INSERT INTO categories (name, description, parent_category_id)
SELECT 'Laptops', 'Portable personal computers for work and gaming', category_id
FROM categories WHERE name = 'Consumer Electronics';

INSERT INTO categories (name, description, parent_category_id)
SELECT 'Desk Chairs', 'Ergonomic chairs suitable for sitting long durations', category_id
FROM categories WHERE name = 'Office Equipment';

INSERT INTO products (sku, name, description, price, cost, category_id, is_discontinued)
SELECT
    'SKU-' || UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-' || LPAD(CAST(val.id AS VARCHAR), 5, '0') AS sku,
    c.name || ' Model Pro ' || chr(65 + val.id) AS name,
    'Premium quality ' || LOWER(c.name) || ' featuring dynamic range integration, durable alloy framing, and intelligent power distribution architectures designed for high operational demand.' AS description,
    (val.id * 189.95) + 59.99 AS price,
    (val.id * 95.00) + 25.00 AS cost,
    c.category_id,
    FALSE
FROM categories c
CROSS JOIN (SELECT generate_series(1, 4) AS id) val
WHERE c.parent_category_id IS NOT NULL;

INSERT INTO warehouses (code, name, address, is_active) VALUES
('WH-NA-01', 'North American Main Hub', '750 Logistics Drive, Suite A, Cincinnati, OH 45202', TRUE),
('WH-EU-01', 'European Distribution Center', 'Cargo-Center Building B, Room 4, 60549 Frankfurt, Germany', TRUE),
('WH-APAC-01', 'Asia-Pacific Logistics Node', 'Block 12 Enterprise Road, Pioneer, Singapore 629882', TRUE);

INSERT INTO stock_levels (product_id, warehouse_id, quantity, reorder_point, last_counted)
SELECT
    p.product_id,
    w.warehouse_id,
    CAST((FLOOR(RANDOM() * 800) + 100) AS INTEGER) AS quantity,
    CAST((FLOOR(RANDOM() * 40) + 15) AS INTEGER) AS reorder_point,
    CURRENT_TIMESTAMP - (RANDOM() * INTERVAL '15 days')
FROM products p
CROSS JOIN warehouses w;

INSERT INTO app_users (username, email, password_hash, is_active)
SELECT
    'system_user_' || val.id AS username,
    'sys_user_' || val.id || '@internal-domain.org' AS email,
    'salted_secure_hash_representation_val_' || val.id AS password_hash,
    CASE WHEN val.id % 12 = 0 THEN FALSE ELSE TRUE END AS is_active
FROM (SELECT generate_series(1, 15) AS id) val;

WITH seeded_orders AS (
    INSERT INTO orders (user_id, order_date, status, total_amount, shipping_address, billing_address)
    SELECT
        u.user_id,
        CURRENT_TIMESTAMP - (idx.val * INTERVAL '4 hours') AS order_date,
        CASE
            WHEN idx.val % 4 = 0 THEN 'Delivered'
            WHEN idx.val % 4 = 1 THEN 'Shipped'
            WHEN idx.val % 4 = 2 THEN 'Processing'
            ELSE 'Pending'
        END AS status,
        0.00 AS total_amount,
        'Destination Point ' || idx.val || ', Shipping Way Road, Postal Zone ' || (10000 + idx.val),
        'Billing Agency Inc ' || idx.val || ', Finance Blvd, Postal Zone ' || (10000 + idx.val)
    FROM app_users u
    CROSS JOIN (SELECT generate_series(1, 3) AS val) idx
    WHERE u.user_id <= 8
    RETURNING order_id, user_id
),
inserted_items AS (
    INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
    SELECT
        so.order_id,
        p.product_id,
        CAST((FLOOR(RANDOM() * 4) + 1) AS INTEGER) AS quantity,
        p.price AS unit_price,
        CASE WHEN RANDOM() > 0.75 THEN 15.00 ELSE 0.00 END AS discount
    FROM seeded_orders so
    CROSS JOIN LATERAL (
        SELECT product_id, price 
        FROM products 
        ORDER BY RANDOM() 
        LIMIT 2
    ) p
    RETURNING order_id, quantity, unit_price, discount
)
SELECT COUNT(*) FROM inserted_items;

UPDATE orders o
SET total_amount = (
    SELECT SUM(oi.quantity * oi.unit_price * (1.0 - oi.discount / 100.0))
    FROM order_items oi
    WHERE oi.order_id = o.order_id
)
WHERE EXISTS (
    SELECT 1 FROM order_items oi WHERE oi.order_id = o.order_id
);

INSERT INTO shipments (order_id, carrier, tracking_number, shipped_date, estimated_delivery, actual_delivery)
SELECT
    o.order_id,
    CASE WHEN o.order_id % 3 = 0 THEN 'DHL Express' WHEN o.order_id % 3 = 1 THEN 'FedEx Corporate' ELSE 'UPS Global' END AS carrier,
    'TRK-' || o.order_id || '-' || CAST(FLOOR(RANDOM() * 900000000 + 100000000) AS BIGINT) AS tracking_number,
    o.order_date + INTERVAL '1 day' AS shipped_date,
    o.order_date + INTERVAL '6 days' AS estimated_delivery,
    CASE WHEN o.status = 'Delivered' THEN o.order_date + INTERVAL '4 days' ELSE NULL END AS actual_delivery
FROM orders o
WHERE o.status IN ('Shipped', 'Delivered');

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values, performed_by)
SELECT
    'products' AS table_name,
    'INITIAL_LOAD' AS operation,
    p.product_id AS record_id,
    NULL AS old_values,
    CAST('{"sku": "' || p.sku || '", "name": "' || p.name || '", "initial_price": ' || p.price || ', "initial_cost": ' || p.cost || '}' AS JSON) AS new_values,
    'migration_agent_system' AS performed_by
FROM products p;

ALTER TABLE products ADD COLUMN internal_tags VARCHAR(255) DEFAULT 'default-migration-tag';
ALTER TABLE orders ADD COLUMN internal_comments TEXT;
ALTER TABLE shipments ADD COLUMN signature_required BOOLEAN DEFAULT TRUE;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_only;