DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS supplier_contacts;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_read_only;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    phone VARCHAR(50),
    email VARCHAR(255),
    address TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE supplier_contacts (
    contact_id SERIAL PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(50),
    role VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    supplier_id INT REFERENCES suppliers(supplier_id),
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    details JSON,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_code VARCHAR(50) UNIQUE NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50),
    billing_address TEXT,
    shipping_address TEXT,
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via VARCHAR(100),
    freight NUMERIC(12, 2) DEFAULT 0.00,
    ship_name VARCHAR(255),
    ship_address TEXT,
    status VARCHAR(50) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSON
);
commit;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN sku_code VARCHAR(100);

INSERT INTO suppliers (company_name, contact_name, phone, email, address)
SELECT
    'Supplier Company ' || chr(65 + (i % 26)) || chr(97 + (i % 25)) AS company_name,
    'Rep ' || chr(65 + (i % 26)) || ' ' || chr(97 + ((i + 5) % 25)) AS contact_name,
    '+1-555-' || lpad((1000 + i * 13)::text, 4, '0') AS phone,
    'contact_' || i || '@globalstore_supplier_' || i || '.com' AS email,
    'Street ' || (i * 19) || ', Suite ' || (i + 5) || ', Industry City ' || (i * 7) AS address
FROM generate_series(1, 15) AS i;
commit;
INSERT INTO supplier_contacts (supplier_id, first_name, last_name, email, phone, role)
SELECT
    s.supplier_id,
    'First' || s.supplier_id AS first_name,
    'Last' || s.supplier_id AS last_name,
    'direct_' || s.supplier_id || '@' || SPLIT_PART(s.email, '@', 2) AS email,
    s.phone AS phone,
    CASE WHEN s.supplier_id % 3 = 0 THEN 'Account Executive' WHEN s.supplier_id % 3 = 1 THEN 'Logistics Lead' ELSE 'Technical Manager' END AS role
FROM suppliers s;

INSERT INTO categories (category_name, description, active)
SELECT
    'Industrial Node ' || i AS category_name,
    'High reliability engineering parts and standard systems certified under dynamic spec ' || (i * 105.45) || ' for general enterprise usage.' AS description,
    (i % 5 != 0) AS active
FROM generate_series(1, 8) AS i;


INSERT INTO products (product_name, supplier_id, category_id, unit_price, units_in_stock, reorder_level, discontinued, sku_code, details)
SELECT
    'Component Cluster ' || s.supplier_id || '-' || c.category_id || '-' || p_idx AS product_name,
    s.supplier_id,
    c.category_id,
    ((15.75 * s.supplier_id) + (8.40 * c.category_id) + (p_idx * 2.35))::numeric(12,2) AS unit_price,
    ((s.supplier_id * 3) + (p_idx * 12)) AS units_in_stock,
    ((c.category_id * 2) + 5) AS reorder_level,
    CASE WHEN (s.supplier_id + c.category_id + p_idx) % 13 = 0 THEN TRUE ELSE FALSE END AS discontinued,
    'SKU-' || s.supplier_id || '-' || c.category_id || '-' || p_idx AS sku_code,
    ('{"specifications": {"vibration_rating": ' || (p_idx * 1.8) || ', "thermal_range_celsius": ' || (c.category_id * 15) || '}, "import_duty": ' || (s.supplier_id % 2 = 0)::text || '}')::json AS details
FROM suppliers s
CROSS JOIN categories c
CROSS JOIN generate_series(1, 3) p_idx;
commit;
INSERT INTO customers (customer_code, company_name, contact_name, email, phone, billing_address, shipping_address, loyalty_points, middle_name, notes)
SELECT
    'CORP-' || lpad(i::text, 6, '0') AS customer_code,
    'Enterprise System Solution ' || chr(65 + (i % 26)) || ' ' || i AS company_name,
    'Lead Engineer ' || chr(65 + (i % 26)) || ' ' || chr(97 + (i % 25)) AS contact_name,
    'infrastructure_' || i || '@enterprise_solutions_' || i || '.org' AS email,
    '+1-800-' || lpad((2000 + i * 29)::text, 4, '0') AS phone,
    'Billing Headquarters Boulevard ' || (i * 31) || ', Sector ' || i || ', code: ' || (50000 + i * 11) AS billing_address,
    'Warehouse Dock Facility ' || (i * 31) || ', Dock ' || (i % 5 + 1) || ', code: ' || (50000 + i * 11) AS shipping_address,
    (i * 15 + (i % 3) * 75) AS loyalty_points,
    'Mid' || chr(65 + (i % 26)) AS middle_name,
    'Customer class tier: ' || CASE WHEN i % 4 = 0 THEN 'Gold Cluster' WHEN i % 4 = 1 THEN 'Silver Cluster' ELSE 'Bronze Common' END AS notes
FROM generate_series(1, 30) AS i;

INSERT INTO orders (customer_id, order_date, required_date, shipped_date, ship_via, freight, ship_name, ship_address, status)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - (idx || ' days')::interval AS order_date,
    CURRENT_TIMESTAMP - (idx || ' days')::interval + '10 days'::interval AS required_date,
    CASE WHEN idx % 6 != 0 THEN CURRENT_TIMESTAMP - (idx || ' days')::interval + '3 days'::interval ELSE NULL END AS shipped_date,
    CASE WHEN idx % 4 = 0 THEN 'Priority Air Shipping' WHEN idx % 4 = 1 THEN 'Maritime Freight Global' WHEN idx % 4 = 2 THEN 'Continental Road Express' ELSE 'Standard Delivery Service' END AS ship_via,
    (15.20 + (idx * 3.45) + (c.customer_id * 0.15))::numeric(12,2) AS freight,
    c.company_name AS ship_name,
    c.shipping_address AS ship_address,
    CASE WHEN idx % 6 = 0 THEN 'Pending Allocation' WHEN idx % 8 = 0 THEN 'Processing Batch' ELSE 'Dispatched and Delivered' END AS status
FROM customers c
CROSS JOIN generate_series(1, 3) AS idx;

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
SELECT
    o.order_id,
    p.product_id,
    p.unit_price,
    (2 + (o.order_id % 4) + (p.product_id % 5)) AS quantity,
    (CASE WHEN (o.order_id + p.product_id) % 8 = 0 THEN 0.10 WHEN (o.order_id+ p.product_id) % 12 = 0 THEN 0.20 ELSE 0.00 END)::numeric(4,2) AS discount
FROM orders o
JOIN products p ON (p.product_id = 1 + (o.order_id * 7 + p.product_id * 13) % 40)
ON CONFLICT (order_id, product_id) DO NOTHING;
commit;
INSERT INTO audit_logs (table_name, action, payload)
SELECT
    'order_items' AS table_name,
    'BATCH_MIGRATION_VALIDATION' AS action,
    ('{"calculation_run_id": ' || o.order_id || ', "derived_order_net_value": ' || SUM((oi.unit_price * oi.quantity) * (1 - oi.discount)) || ', "total_items_processed": ' || COUNT(oi.product_id) || ', "maximum_discount_applied": ' || MAX(oi.discount) || '}')::json AS payload
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id;
commit;
INSERT INTO audit_logs (table_name, action, payload)
SELECT
    'inventory_snapshot' AS table_name,
    'REORDER_SCAN_ALERT' AS action,
    ('{"sku_flagged": "' || sku_code || '", "current_stock": ' || units_in_stock || ', "reorder_trigger": ' || reorder_level || ', "calculated_deficit": ' || (reorder_level - units_in_stock) || '}')::json AS payload
FROM products
WHERE units_in_stock < reorder_level;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_only;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_read_only;