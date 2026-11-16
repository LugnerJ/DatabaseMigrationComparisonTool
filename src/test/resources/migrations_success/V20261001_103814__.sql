DROP TABLE IF EXISTS sales_summaries;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP SCHEMA IF EXISTS public;
CREATE SCHEMA public;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_category_name CHECK (char_length(name) >= 3)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(25),
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_customer_email CHECK (email LIKE '%@%.%'),
    CONSTRAINT chk_customer_status CHECK (status IN ('active', 'inactive', 'suspended'))
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT chk_product_price CHECK (price >= 0.00),
    CONSTRAINT chk_product_stock CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT chk_order_status CHECK (status IN ('pending', 'completed', 'cancelled', 'shipped')),
    CONSTRAINT chk_order_total CHECK (total_amount >= 0.00)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders (order_id),
    FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action VARCHAR(20) NOT NULL,
    performed_by VARCHAR(50) NOT NULL DEFAULT CURRENT_USER,
    description TEXT,
    logged_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and general consumer electronics including smartphones, laptops, and accessories.'),
('Books', 'Physical and digital publications covering various genres from fiction to academic textbooks.'),
('Clothing', 'Apparel and accessories for men, women, and children of all ages.'),
('Home & Kitchen', 'Furniture, appliances, cookware, and decorative items for domestic use.'),
('Sports & Outdoors', 'Gear and clothing for outdoor adventures, sports activities, and fitness tracking.');

INSERT INTO customers (first_name, last_name, email, phone, status)
SELECT 
    fn.name, 
    ln.name, 
    lower(fn.name || '.' || ln.name || '@example.com'), 
    '+1-555-' || lpading_num.val,
    CASE 
        WHEN lpading_num.id % 11 = 0 THEN 'suspended'::varchar
        WHEN lpading_num.id % 7 = 0 THEN 'inactive'::varchar
        ELSE 'active'::varchar
    END
FROM 
    (VALUES 
        (1, 'John'), (2, 'Jane'), (3, 'Robert'), (4, 'Emily'), (5, 'Michael'), 
        (6, 'Sarah'), (7, 'David'), (8, 'Jessica'), (9, 'James'), (10, 'Amanda')
    ) AS fn(id, name)
CROSS JOIN 
    (VALUES 
        (1, 'Smith'), (2, 'Johnson'), (3, 'Williams'), (4, 'Brown'), (5, 'Jones'), 
        (6, 'Miller'), (7, 'Davis'), (8, 'Garcia'), (9, 'Rodriguez'), (10, 'Wilson')
    ) AS ln(id, name)
CROSS JOIN LATERAL (
    SELECT (fn.id * 10 + ln.id) AS id, lpad((fn.id * 10 + ln.id)::text, 4, '0') AS val
) AS lpading_num;

INSERT INTO products (category_id, sku, name, description, price, stock_quantity)
SELECT 
    c.category_id,
    'SKU-' || upper(substring(c.name from 1 for 3)) || '-' || lpad((p_idx.idx * 17)::text, 4, '0'),
    c.name || ' Product Code ' || p_idx.idx,
    'High-quality ' || lower(c.name) || ' item. Model number: ' || (p_idx.idx * 1234),
    round((15.50 * p_idx.idx + (c.category_id * 5.25))::numeric, 2),
    (p_idx.idx * 3) + 10
FROM 
    categories c
CROSS JOIN 
    (VALUES (1), (2), (3), (4), (5), (6), (7), (8)) AS p_idx(idx);

INSERT INTO orders (customer_id, order_date, status, total_amount)
SELECT 
    c.customer_id,
    CURRENT_TIMESTAMP - (c.customer_id * interval '2 hours'),
    CASE 
        WHEN c.customer_id % 3 = 0 THEN 'completed'::varchar
        WHEN c.customer_id % 3 = 1 THEN 'shipped'::varchar
        ELSE 'pending'::varchar
    END,
    0.00
FROM 
    customers c
WHERE 
    c.status = 'active'
LIMIT 45;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT 
    o.order_id,
    p.product_id,
    (o.order_id % 3) + 1,
    p.price
FROM 
    orders o
JOIN 
    products p ON p.product_id = (((o.order_id * 7) % (SELECT count(*) FROM products)) + 1);

UPDATE orders o
SET total_amount = sub.calculated_total
FROM (
    SELECT order_id, SUM(quantity * unit_price) AS calculated_total
    FROM order_items
    GROUP BY order_id
) sub
WHERE o.order_id = sub.order_id;

INSERT INTO audit_logs (table_name, action, description)
VALUES 
('categories', 'INSERT', 'Seeded initial categories into the database.'),
('customers', 'INSERT', 'Generated active and inactive mock customer records via cross-join generator.'),
('products', 'INSERT', 'Populated product inventory using category cross-join generation with calculated prices.'),
('orders', 'INSERT', 'Initialized historical and pending client orders.'),
('order_items', 'INSERT', 'Linked order records with product quantities and snapshot unit prices.'),
('orders', 'UPDATE', 'Re-calculated and updated order totals based on linked order items.');

ALTER TABLE customers ADD COLUMN notes TEXT DEFAULT 'No customer notes available';

CREATE TABLE sales_summaries (
    summary_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(150),
    total_orders INT,
    total_spent NUMERIC(12, 2),
    favorite_category VARCHAR(100),
    average_order_value NUMERIC(12, 2),
    customer_segment VARCHAR(50),
    last_order_date TIMESTAMP
);

INSERT INTO sales_summaries (
    customer_name, 
    total_orders, 
    total_spent, 
    favorite_category, 
    average_order_value, 
    customer_segment, 
    last_order_date
)
WITH customer_stats AS (
    SELECT 
        c.customer_id,
        c.first_name || ' ' || c.last_name AS full_name,
        count(o.order_id) AS total_orders_count,
        coalesce(sum(o.total_amount), 0.00) AS overall_spent,
        max(o.order_date) AS last_date,
        coalesce(avg(o.total_amount), 0.00) AS avg_value
    FROM 
        customers c
    LEFT JOIN 
        orders o ON c.customer_id = o.customer_id
    GROUP BY 
        c.customer_id, c.first_name, c.last_name
),
category_preferences AS (
    SELECT 
        o.customer_id,
        cat.name AS cat_name,
        row_number() OVER (PARTITION BY o.customer_id ORDER BY count(oi.order_item_id) DESC, cat.name ASC) AS rank
    FROM 
        orders o
    JOIN 
        order_items oi ON o.order_id = oi.order_id
    JOIN 
        products p ON oi.product_id = p.product_id
    JOIN 
        categories cat ON p.category_id = cat.category_id
    GROUP BY 
        o.customer_id, cat.name
),
favorite_categories AS (
    SELECT 
        customer_id,
        cat_name
    FROM 
        category_preferences
    WHERE 
        rank = 1
)
SELECT 
    cs.full_name,
    cs.total_orders_count,
    cs.overall_spent,
    coalesce(fc.cat_name, 'None'),
    round(cs.avg_value, 2),
    CASE 
        WHEN cs.overall_spent > 300.00 THEN 'VIP'::varchar
        WHEN cs.overall_spent > 100.00 THEN 'Frequent'::varchar
        WHEN cs.total_orders_count > 0 THEN 'Regular'::varchar
        ELSE 'Inactive'::varchar
    END,
    cs.last_date
FROM 
    customer_stats cs
LEFT JOIN 
    favorite_categories fc ON cs.customer_id = fc.customer_id;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO PUBLIC;

GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE sales_summaries TO app_reader;