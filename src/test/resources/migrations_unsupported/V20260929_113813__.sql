DROP VIEW IF EXISTS sales_performance_analysis;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_readonly_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(14, 4) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    stock_quantity INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    attributes JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    vip_status BOOLEAN DEFAULT FALSE,
    profile_data JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_tax NUMERIC(14, 4) DEFAULT 0.00,
    total_discount NUMERIC(14, 4) DEFAULT 0.00,
    grand_total NUMERIC(14, 4) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(14, 4) NOT NULL,
    discount_applied NUMERIC(14, 4) DEFAULT 0.00,
    line_total NUMERIC(14, 4) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_data JSONB,
    new_data JSONB,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE categories ADD CONSTRAINT uq_category_name UNIQUE (name);

ALTER TABLE products ADD CONSTRAINT uq_product_sku UNIQUE (sku);
ALTER TABLE products ADD CONSTRAINT fk_products_categories FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE RESTRICT;

ALTER TABLE customers ADD CONSTRAINT uq_customer_email UNIQUE (email);

ALTER TABLE orders ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE RESTRICT;

ALTER TABLE order_items ADD CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE RESTRICT;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT;

INSERT INTO categories (name, description)
VALUES 
('Electronics', 'Devices, gadgets, and consumer electronics including smartphones, laptops, and smart home appliances.'),
('Apparel & Fashion', 'High-quality clothing, footwear, and fashion accessories for all seasons and demographics.'),
('Home & Kitchen', 'Furniture, cookware, decorative items, and essential kitchen equipment for modern households.'),
('Books & Media', 'Educational textbooks, fiction, non-fiction, digital audiobooks, and physical media products.');

INSERT INTO products (category_id, sku, name, price, discount_percentage, stock_quantity, attributes)
SELECT 
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-' || LPAD(gs.id::text, 4, '0') AS sku,
    c.name || ' Premium Model ' || CHR(65 + (gs.id % 26)) || gs.id AS name,
    (50.00 + (gs.id * 17.25) - (gs.id * 3.15))::numeric(14,4) AS price,
    (CASE WHEN gs.id % 5 = 0 THEN 10.00 WHEN gs.id % 7 = 0 THEN 15.50 ELSE 0.00 END)::numeric(5,2) AS discount_percentage,
    (10 + (gs.id * 3) + (gs.id % 13)) AS stock_quantity,
    ('{"manufacturer": "GlobalCorp", "warranty_years": ' || (1 + (gs.id % 3)) || ', "weight_kg": ' || (0.5 + (gs.id * 0.12)) || '}')::jsonb AS attributes
FROM generate_series(1, 25) AS gs(id)
CROSS JOIN categories c;

INSERT INTO customers (first_name, last_name, email, phone, vip_status, profile_data)
SELECT 
    names.first AS first_name,
    names.last AS last_name,
    LOWER(names.first || '.' || names.last || gs.id || '@example-domain.com') AS email,
    '+1-555-' || LPAD((100 + gs.id * 7)::text, 3, '0') || '-' || LPAD((1000 + gs.id * 13)::text, 4, '0') AS phone,
    (CASE WHEN gs.id % 3 = 0 THEN TRUE ELSE FALSE END) AS vip_status,
    ('{"preferred_shipping": "Express", "newsletter_subscribed": ' || (CASE WHEN gs.id % 2 = 0 THEN 'true' ELSE 'false' END) || ', "age": ' || (20 + (gs.id * 2) % 60) || '}')::jsonb AS profile_data
FROM generate_series(1, 20) AS gs(id)
CROSS JOIN (
    VALUES 
    ('John', 'Doe'), ('Jane', 'Smith'), ('Robert', 'Johnson'), 
    ('Emily', 'Davis'), ('Michael', 'Brown')
) AS names(first, last);

WITH order_generation AS (
    INSERT INTO orders (customer_id, order_date, status, shipping_address, billing_address, total_tax, total_discount, grand_total)
    SELECT 
        cust.customer_id,
        CURRENT_TIMESTAMP - (gs.id || ' days')::interval AS order_date,
        (CASE WHEN gs.id % 4 = 0 THEN 'Pending' WHEN gs.id % 4 = 1 THEN 'Shipped' WHEN gs.id % 4 = 2 THEN 'Delivered' ELSE 'Cancelled' END) AS status,
        'Shipping Address Line ' || gs.id || ', City ' || (gs.id * 3) || ', State, 12345' AS shipping_address,
        'Billing Address Line ' || gs.id || ', City ' || (gs.id * 3) || ', State, 12345' AS billing_address,
        0.00 AS total_tax,
        0.00 AS total_discount,
        0.00 AS grand_total
    FROM generate_series(1, 40) AS gs(id)
    CROSS JOIN LATERAL (
        SELECT customer_id FROM customers ORDER BY (gs.id * 17 + customer_id) % 11 DESC LIMIT 1
    ) cust
    RETURNING order_id, customer_id
),
order_items_mapping AS (
    SELECT 
        og.order_id,
        p.product_id,
        p.price,
        p.discount_percentage,
        (1 + (og.order_id % 5)) AS quantity
    FROM order_generation og
    CROSS JOIN LATERAL (
        SELECT product_id, price, discount_percentage 
        FROM products 
        ORDER BY (og.order_id * 31 + product_id) % 7 DESC 
        LIMIT 3
    ) p
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total)
SELECT 
    oim.order_id,
    oim.product_id,
    oim.quantity,
    oim.price,
    (oim.price * (oim.discount_percentage / 100.00))::numeric(14,4) AS discount_applied,
    ((oim.price * (1.00 - oim.discount_percentage / 100.00)) * oim.quantity)::numeric(14,4) AS line_total
FROM order_items_mapping oim;

UPDATE orders o
SET 
    total_discount = calc.sum_discount,
    total_tax = (calc.sum_line_total * 0.0825)::numeric(14,4),
    grand_total = (calc.sum_line_total * 1.0825)::numeric(14,4)
FROM (
    SELECT 
        order_id,
        SUM(discount_applied * quantity) AS sum_discount,
        SUM(line_total) AS sum_line_total
    FROM order_items
    GROUP BY order_id
) calc
WHERE o.order_id = calc.order_id;

INSERT INTO audit_logs (table_name, operation, record_id, old_data, new_data)
SELECT 
    'products' AS table_name,
    'UPDATE' AS operation,
    product_id,
    ('{"price": ' || price || ', "stock_quantity": ' || stock_quantity || '}')::jsonb AS old_data,
    ('{"price": ' || (price * 1.05)::numeric(14,4) || ', "stock_quantity": ' || (stock_quantity + 15) || '}')::jsonb AS new_data
FROM products
WHERE is_active = TRUE AND stock_quantity < 20;

UPDATE products
SET 
    price = (price * 1.05)::numeric(14,4),
    stock_quantity = stock_quantity + 15
WHERE is_active = TRUE AND stock_quantity < 20;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO migration_admin_user;
GRANT USAGE ON SCHEMA public TO migration_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

CREATE VIEW sales_performance_analysis AS
SELECT 
    c.category_id,
    c.name AS category_name,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    SUM(oi.quantity) AS total_items_sold,
    SUM(oi.line_total)::numeric(14,2) AS gross_sales_revenue,
    AVG(oi.line_total)::numeric(14,2) AS average_line_item_value,
    (SUM(oi.line_total) / COUNT(DISTINCT o.order_id))::numeric(14,2) AS average_order_value,
    SUM(oi.discount_applied * oi.quantity)::numeric(14,2) AS total_discounts_granted,
    CURRENT_TIMESTAMP AS analysis_generation_time
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status NOT IN ('Cancelled')
GROUP BY c.category_id, c.name
ORDER BY gross_sales_revenue DESC;

GRANT SELECT ON sales_performance_analysis TO migration_readonly_user;
GRANT SELECT ON sales_performance_analysis TO migration_admin_user;