DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE OR REPLACE FUNCTION public.clean_up_migration_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_readonly') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_readonly';
        EXECUTE 'DROP USER migration_readonly';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_app') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_app';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_app';
        EXECUTE 'DROP USER migration_app';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_admin') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_admin';
        EXECUTE 'DROP USER migration_admin';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_up_migration_roles();

DROP FUNCTION public.clean_up_migration_roles();

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2),
    weight_kg NUMERIC(6, 2),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100) NOT NULL,
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT UNIQUE REFERENCES products(product_id),
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0 NOT NULL,
    quantity_reserved INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE categories ADD COLUMN category_path VARCHAR(500);

INSERT INTO categories (category_name, description)
VALUES
('Electronics', 'Devices, gadgets, and components with complex integrated circuitry'),
('Home Appliances', 'Kitchen tools, cleaning systems, and power utility devices'),
('Books & Media', 'Physical and electronic publications spanning multiple genres'),
('Apparel', 'Clothing, footwear, accessories, and seasonal wearable products'),
('Sports & Outdoors', 'Equipment for recreational activities, training, and athletic events');

INSERT INTO categories (category_name, description, parent_category_id)
SELECT
    'Sub-' || c.category_name || '-Alpha',
    'Specific sub-segment alpha of ' || c.category_name,
    c.category_id
FROM categories c
WHERE c.parent_category_id IS NULL;

INSERT INTO products (category_id, sku, product_name, description, price, discount_price, weight_kg)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.category_name FROM 1 FOR 3)) || '-' || c.category_id::text || '-' || LPAD(gs.id::text, 4, '0') AS sku,
    'Premium Product ' || c.category_name || ' Unit ' || gs.id AS product_name,
    'This is an optimized model of ' || c.category_name || ' designed for heavy usage. Model variation: ' || (gs.id * 73 % 1000)::text AS description,
    (50.00 + (gs.id * 12.34) % 450.00)::numeric(12,2) AS price,
    CASE
        WHEN gs.id % 3 = 0 THEN ( (50.00 + (gs.id * 12.34) % 450.00) * 0.85 )::numeric(12,2)
        ELSE NULL
    END AS discount_price,
    (0.5 + (gs.id * 1.13) % 15.0)::numeric(6,2) AS weight_kg
FROM generate_series(1, 10) AS gs(id)
CROSS JOIN categories c;

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, quantity_reserved, reorder_level)
SELECT
    product_id,
    CASE
        WHEN product_id % 3 = 0 THEN 'Warehouse-A-Row-' || (product_id % 10 + 1)::text
        WHEN product_id % 3 = 1 THEN 'Warehouse-B-Row-' || (product_id % 10 + 1)::text
        ELSE 'Warehouse-C-Row-' || (product_id % 10 + 1)::text
    END,
    (10 + (product_id * 7) % 200)::int,
    ((product_id * 3) % 15)::int,
    15
FROM products;

INSERT INTO customers (first_name, last_name, email, phone_number, metadata)
SELECT
    'ClientFirstName' || gs.id AS first_name,
    'ClientLastName' || gs.id AS last_name,
    'user.email.' || gs.id || '@enterprise-domain-platform.com' AS email,
    '+1-555-' || LPAD((100 + gs.id * 13)::text, 3, '0') || '-' || LPAD((1000 + gs.id * 7)::text, 4, '0') AS phone_number,
    ('{"tier": "' || CASE WHEN gs.id % 5 = 0 THEN 'Platinum' WHEN gs.id % 3 = 0 THEN 'Gold' ELSE 'Standard' END || '", "preferred_channel": "email"}')::jsonb
FROM generate_series(1, 20) AS gs(id);

INSERT INTO orders (customer_id, order_status, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country, total_amount, tax_amount, shipping_cost)
SELECT
    c.customer_id,
    CASE WHEN c.customer_id % 4 = 0 THEN 'Delivered' WHEN c.customer_id % 4 = 1 THEN 'Shipped' ELSE 'Pending' END,
    (100 + c.customer_id)::text || ' Main Street',
    'Metropolis',
    'State-NY',
    '100' || LPAD(c.customer_id::text, 2, '0'),
    'United States',
    0.00,
    0.00,
    15.00
FROM customers c;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    (1 + (o.order_id + p.product_id) % 5)::int,
    p.price,
    COALESCE(p.price - p.discount_price, 0.00),
    ((1 + (o.order_id + p.product_id) % 5) * COALESCE(p.discount_price, p.price))::numeric(12,2)
FROM orders o
JOIN products p ON p.product_id = ((o.order_id * 3 + 1) % (SELECT count(*) FROM products) + 1);

UPDATE orders o
SET
    total_amount = sub.calculated_total,
    tax_amount = (sub.calculated_total * 0.08)::numeric(12,2)
FROM (
    SELECT order_id, SUM(total_price) AS calculated_total
    FROM order_items
    GROUP BY order_id
) sub
WHERE o.order_id = sub.order_id;

WITH RECURSIVE category_tree AS (
    SELECT
        category_id,
        parent_category_id,
        category_name::text AS path_name
    FROM categories
    WHERE parent_category_id IS NULL
    UNION ALL
    SELECT
        c.category_id,
        c.parent_category_id,
        (ct.path_name || ' -> ' || c.category_name)::text
    FROM categories c
    JOIN category_tree ct ON c.parent_category_id = ct.category_id
)
UPDATE categories
SET category_path = category_tree.path_name
FROM category_tree
WHERE categories.category_id = category_tree.category_id;

INSERT INTO audit_logs (table_name, action_performed, record_id, old_values, new_values)
SELECT
    'categories',
    'UPDATE_PATH_RECURSIVE',
    category_id,
    '{"category_path": null}'::jsonb,
    ('{"category_path": "' || COALESCE(category_path, '') || '"}')::jsonb
FROM categories;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON customers, categories, products, orders, order_items, inventory, audit_logs TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, categories, products, orders, order_items, inventory, audit_logs TO migration_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq, categories_category_id_seq, products_product_id_seq, orders_order_id_seq, order_items_order_item_id_seq, inventory_inventory_id_seq, audit_logs_log_id_seq TO migration_app;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;