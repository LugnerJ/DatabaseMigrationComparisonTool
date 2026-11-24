DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    signup_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    risk_score NUMERIC(5, 2) DEFAULT 50.00,
    customer_notes TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers (customer_id),
    order_status VARCHAR(50) DEFAULT 'Pending',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_tax NUMERIC(10, 2) DEFAULT 0.00,
    total_shipping NUMERIC(10, 2) DEFAULT 0.00,
    grand_total NUMERIC(12, 2) DEFAULT 0.00,
    promo_code VARCHAR(50)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders (order_id),
    product_id UUID NOT NULL REFERENCES products (product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id UUID NOT NULL,
    old_data TEXT,
    new_data TEXT,
    executed_by VARCHAR(100) NOT NULL,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (
    customer_id,
    email,
    first_name,
    last_name,
    signup_date,
    is_active,
    account_balance,
    risk_score,
    customer_notes,
    preferred_language
)
SELECT
    CAST(CAST(md5('customer_' || i) AS UUID) AS UUID),
    LOWER('user_' || i || '@' || CASE WHEN i % 3 = 0 THEN 'enterprise' WHEN i % 3 = 1 THEN 'startup' ELSE 'personal' END || '-mail-service.org'),
    'FirstName' || i,
    'LastName' || i,
    CURRENT_TIMESTAMP - (i * INTERVAL '1 day' + i * INTERVAL '2 hours' + i * INTERVAL '15 minutes'),
    CASE WHEN i % 10 = 0 THEN FALSE ELSE TRUE END,
    ROUND(CAST((1500.25 * SIN(i::double precision) + 2000.00) AS NUMERIC), 2),
    ROUND(CAST(
        (CASE
            WHEN i % 3 = 0 THEN 75.25 * COS(i::double precision) + 12.50
            WHEN i % 3 = 1 THEN 45.00 * SIN(i::double precision) + 25.00
            ELSE 50.00 + (i * 1.5)
        END) AS NUMERIC
    ), 2),
    'System generated profile for customer FirstName' || i || ' LastName' || i ||
    '. Active status determined via modulo operations: ' || CASE WHEN i % 10 = 0 THEN 'INACTIVE' ELSE 'ACTIVE' END ||
    '. Initial record ingested at standard migration epoch: ' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS') ||
    '. Account balance initialized based on complex sine wave projection of index value: ' || CAST(ROUND(CAST((1500.25 * SIN(i::double precision) + 2000.00) AS NUMERIC), 2) AS VARCHAR) || '.',
    CASE WHEN i % 4 = 0 THEN 'de' WHEN i % 4 = 1 THEN 'fr' WHEN i % 4 = 2 THEN 'es' ELSE 'en' END
FROM generate_series(1, 30) AS i;

INSERT INTO products (
    product_id,
    sku,
    product_name,
    category,
    price,
    cost,
    stock_quantity,
    is_discontinued,
    description,
    created_at,
    updated_at
)
SELECT
    CAST(CAST(md5('product_' || i) AS UUID) AS UUID),
    'SKU-' || UPPER(SUBSTRING(md5('sku_' || i) FROM 1 FOR 8)) || '-' || TO_CHAR(i, 'FM0000'),
    'Product Item Reference #' || i,
    CASE WHEN i % 5 = 0 THEN 'Electronics' WHEN i % 5 = 1 THEN 'Office Supplies' WHEN i % 5 = 2 THEN 'Apparel' WHEN i % 5 = 3 THEN 'Home & Kitchen' ELSE 'Books' END,
    ROUND(CAST((10.00 + (i * 7.50) + (15.25 * SIN(i::double precision))) AS NUMERIC), 2),
    ROUND(CAST((5.00 + (i * 3.75) + (7.60 * SIN(i::double precision))) AS NUMERIC), 2),
    (i * 13) % 150,
    CASE WHEN i % 15 = 0 THEN TRUE ELSE FALSE END,
    'Product SKU SKU-' || UPPER(SUBSTRING(md5('sku_' || i) FROM 1 FOR 8)) || '-' || TO_CHAR(i, 'FM0000') ||
    ' belongs to category: ' || CASE WHEN i % 5 = 0 THEN 'Electronics' WHEN i % 5 = 1 THEN 'Office Supplies' WHEN i % 5 = 2 THEN 'Apparel' WHEN i % 5 = 3 THEN 'Home & Kitchen' ELSE 'Books' END ||
    '. Cost-to-price ratio is calculated as: ' || CAST(ROUND(CAST((5.00 + (i * 3.75) + (7.60 * SIN(i::double precision))) AS NUMERIC), 2) AS VARCHAR) || ' / ' || CAST(ROUND(CAST((10.00 + (i * 7.50) + (15.25 * SIN(i::double precision))) AS NUMERIC), 2) AS VARCHAR) ||
    '. Stock health indicator is ' || CASE WHEN (i * 13) % 150 < 20 THEN 'CRITICAL' WHEN (i * 13) % 150 < 50 THEN 'WARNING' ELSE 'OK' END || '.',
    CURRENT_TIMESTAMP - (i * INTERVAL '2 days'),
    CURRENT_TIMESTAMP - (i * INTERVAL '1 day')
FROM generate_series(1, 20) AS i;

INSERT INTO orders (
    order_id,
    customer_id,
    order_status,
    order_date,
    shipping_address,
    billing_address,
    total_tax,
    total_shipping,
    grand_total,
    promo_code
)
SELECT
    CAST(CAST(md5('order_' || i) AS UUID) AS UUID),
    CAST(CAST(md5('customer_' || ((i % 30) + 1)) AS UUID) AS UUID),
    CASE WHEN i % 4 = 0 THEN 'Pending' WHEN i % 4 = 1 THEN 'Shipped' WHEN i % 4 = 2 THEN 'Delivered' ELSE 'Cancelled' END,
    CURRENT_TIMESTAMP - (i * INTERVAL '12 hours'),
    'Shipping Road Address ' || i || ', Suite ' || (i * 3) || ', Postal District ' || (10000 + i * 17),
    'Billing Road Address ' || i || ', Suite ' || (i * 3) || ', Postal District ' || (10000 + i * 17),
    ROUND(CAST((i * 1.25) AS NUMERIC), 2),
    ROUND(CAST((5.00 + i * 0.50) AS NUMERIC), 2),
    0.00,
    CASE WHEN i % 3 = 0 THEN 'DISCOUNT' || (i * 5) WHEN i % 3 = 1 THEN 'WELCOME' ELSE NULL END
FROM generate_series(1, 25) AS i;

INSERT INTO order_items (
    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    discount_amount,
    tax_amount,
    line_total
)
SELECT
    CAST(CAST(md5('item_' || i) AS UUID) AS UUID),
    CAST(CAST(md5('order_' || ((i % 25) + 1)) AS UUID) AS UUID),
    CAST(CAST(md5('product_' || ((i % 20) + 1)) AS UUID) AS UUID),
    (i % 5) + 1,
    (SELECT price FROM products WHERE product_id = CAST(CAST(md5('product_' || ((i % 20) + 1)) AS UUID) AS UUID)),
    ROUND(CAST((((i % 5) + 1) * 0.50) AS NUMERIC), 2),
    ROUND(CAST((((i % 5) + 1) * 0.25) AS NUMERIC), 2),
    0.00
FROM generate_series(1, 50) AS i;

UPDATE order_items
SET line_total = ROUND(CAST((quantity * unit_price - discount_amount + tax_amount) AS NUMERIC), 2);

UPDATE orders o
SET grand_total = COALESCE((
    SELECT SUM(oi.line_total)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
), 0.00) + o.total_tax + o.total_shipping;

UPDATE customers c
SET account_balance = COALESCE((
    SELECT SUM(o.grand_total)
    FROM orders o
    WHERE o.customer_id = c.customer_id AND o.order_status = 'Delivered'
), 0.00);

INSERT INTO audit_logs (
    log_id,
    table_name,
    operation_type,
    record_id,
    old_data,
    new_data,
    executed_by,
    executed_at
)
SELECT
    CAST(CAST(md5('audit_' || o.order_id || i) AS UUID) AS UUID),
    'orders',
    'MIGRATION_UPDATE',
    o.order_id,
    '{"status": "INITIAL_PENDING"}',
    '{"status": "' || COALESCE(o.order_status, 'NULL') || '", "total": ' || o.grand_total || '}',
    'system_migration_agent',
    CURRENT_TIMESTAMP - (i * INTERVAL '1 hour')
FROM orders o
CROSS JOIN generate_series(1, 2) AS i;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT ON audit_logs TO app_writer;

GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON audit_logs TO app_reader;