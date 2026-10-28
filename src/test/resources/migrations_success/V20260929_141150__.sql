DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_user;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    profile_data JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory_log (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    change_amount INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trail (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (email, first_name, last_name, profile_data) VALUES
('john.doe@example.com', 'John', 'Doe', CAST('{"age": 30, "preferences": {"newsletter": true, "theme": "dark"}}' AS JSONB)),
('jane.smith@example.com', 'Jane', 'Smith', CAST('{"age": 25, "preferences": {"newsletter": false, "theme": "light"}}' AS JSONB)),
('bob.johnson@example.com', 'Bob', 'Johnson', CAST('{"age": 45, "preferences": {"newsletter": true, "theme": "blue"}}' AS JSONB)),
('alice.williams@example.com', 'Alice', 'Williams', CAST('{"age": 35, "preferences": {"newsletter": true, "theme": "dark"}}' AS JSONB)),
('charlie.brown@example.com', 'Charlie', 'Brown', CAST('{"age": 12, "preferences": {"newsletter": false, "theme": "yellow"}}' AS JSONB));

INSERT INTO products (sku, name, description, price, stock_quantity) VALUES
('PROD-001', 'Ergonomic Chair', 'High-back office chair with lumbar support', 199.99, 50),
('PROD-002', 'Mechanical Keyboard', 'RGB mechanical keyboard with blue switches', 89.99, 100),
('PROD-003', 'UltraWide Monitor', '34-inch curved ultra-wide gaming monitor', 449.99, 20),
('PROD-004', 'Wireless Mouse', 'Ergonomic wireless mouse with adjustable DPI', 49.99, 150),
('PROD-005', 'USB-C Hub', '7-in-1 USB-C hub with HDMI and SD card reader', 29.99, 200);

INSERT INTO orders (customer_id, order_date, total_amount, status, shipping_address)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    ((199.99 * 1) + (89.99 * 2)),
    'completed',
    '123 Main St, Springfield, OR 97477'
FROM customers c WHERE c.email = 'john.doe@example.com';

INSERT INTO orders (customer_id, order_date, total_amount, status, shipping_address)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - INTERVAL '8 days',
    (449.99 * 1),
    'completed',
    '456 Oak Rd, Boulevard, CA 91905'
FROM customers c WHERE c.email = 'jane.smith@example.com';

INSERT INTO orders (customer_id, order_date, total_amount, status, shipping_address)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    ((49.99 * 3) + (29.99 * 1)),
    'completed',
    '789 Pine Ave, Metropolis, NY 10001'
FROM customers c WHERE c.email = 'bob.johnson@example.com';

INSERT INTO orders (customer_id, order_date, total_amount, status, shipping_address)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    ((199.99 * 2) + (449.99 * 1)),
    'pending',
    '101 Cedar Blvd, Emerald City, WA 98101'
FROM customers c WHERE c.email = 'alice.williams@example.com';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    (p.price * 1)
FROM orders o CROSS JOIN products p
WHERE o.shipping_address LIKE '%Springfield%' AND p.sku = 'PROD-001';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT
    o.order_id,
    p.product_id,
    2,
    p.price,
    (p.price * 2)
FROM orders o CROSS JOIN products p
WHERE o.shipping_address LIKE '%Springfield%' AND p.sku = 'PROD-002';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    (p.price * 1)
FROM orders o CROSS JOIN products p
WHERE o.shipping_address LIKE '%Boulevard%' AND p.sku = 'PROD-003';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT
    o.order_id,
    p.product_id,
    3,
    p.price,
    (p.price * 3)
FROM orders o CROSS JOIN products p
WHERE o.shipping_address LIKE '%Metropolis%' AND p.sku = 'PROD-004';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    (p.price * 1)
FROM orders o CROSS JOIN products p
WHERE o.shipping_address LIKE '%Metropolis%' AND p.sku = 'PROD-005';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT
    o.order_id,
    p.product_id,
    2,
    p.price,
    (p.price * 2)
FROM orders o CROSS JOIN products p
WHERE o.shipping_address LIKE '%Emerald City%' AND p.sku = 'PROD-001';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    (p.price * 1)
FROM orders o CROSS JOIN products p
WHERE o.shipping_address LIKE '%Emerald City%' AND p.sku = 'PROD-003';

INSERT INTO inventory_log (product_id, change_amount, reason)
SELECT product_id, -1, 'Order fulfillment: Order Springfield' FROM products WHERE sku = 'PROD-001';

INSERT INTO inventory_log (product_id, change_amount, reason)
SELECT product_id, -2, 'Order fulfillment: Order Springfield' FROM products WHERE sku = 'PROD-002';

INSERT INTO inventory_log (product_id, change_amount, reason)
SELECT product_id, -1, 'Order fulfillment: Order Boulevard' FROM products WHERE sku = 'PROD-003';

INSERT INTO inventory_log (product_id, change_amount, reason)
SELECT product_id, -3, 'Order fulfillment: Order Metropolis' FROM products WHERE sku = 'PROD-004';

INSERT INTO inventory_log (product_id, change_amount, reason)
SELECT product_id, -1, 'Order fulfillment: Order Metropolis' FROM products WHERE sku = 'PROD-005';

INSERT INTO inventory_log (product_id, change_amount, reason)
SELECT product_id, -2, 'Order fulfillment: Order Emerald City' FROM products WHERE sku = 'PROD-001';

INSERT INTO inventory_log (product_id, change_amount, reason)
SELECT product_id, -1, 'Order fulfillment: Order Emerald City' FROM products WHERE sku = 'PROD-003';

UPDATE products p
SET stock_quantity = p.stock_quantity + COALESCE((
    SELECT SUM(il.change_amount)
    FROM inventory_log il
    WHERE il.product_id = p.product_id
), 0);

INSERT INTO audit_trail (table_name, action, old_values, new_values, performed_by)
SELECT
    'customers',
    'INSERT',
    CAST('{}' AS JSONB),
    CAST('{"customer_id": ' || customer_id || ', "email": "' || email || '", "first_name": "' || first_name || '"}' AS JSONB),
    'migration_agent'
FROM customers;

INSERT INTO audit_trail (table_name, action, old_values, new_values, performed_by)
SELECT
    'products',
    'INSERT',
    CAST('{}' AS JSONB),
    CAST('{"product_id": ' || product_id || ', "sku": "' || sku || '", "price": ' || price || '}' AS JSONB),
    'migration_agent'
FROM products;

ALTER TABLE customers ADD COLUMN remarks TEXT;
ALTER TABLE products ADD COLUMN discount_multiplier NUMERIC(4, 2) DEFAULT 1.00;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_user;