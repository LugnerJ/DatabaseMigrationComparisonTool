DROP VIEW IF EXISTS droppable_sales_report_view;
DROP TABLE IF EXISTS droppable_order_items;
DROP TABLE IF EXISTS droppable_orders;
DROP TABLE IF EXISTS droppable_products;
DROP TABLE IF EXISTS droppable_customers;
DROP TABLE IF EXISTS droppable_categories;

DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_read_user;

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE droppable_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE droppable_customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE droppable_products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES droppable_categories(category_id) ON DELETE RESTRICT,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_kg NUMERIC(6, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE droppable_orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES droppable_customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    estimated_delivery_date TIMESTAMPTZ,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE droppable_order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES droppable_orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES droppable_products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0500,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT ALL PRIVILEGES ON TABLE droppable_categories TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE droppable_customers TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE droppable_products TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE droppable_orders TO app_admin_user;
GRANT ALL PRIVILEGES ON TABLE droppable_order_items TO app_admin_user;

GRANT SELECT ON TABLE droppable_categories TO app_read_user;
GRANT SELECT ON TABLE droppable_customers TO app_read_user;
GRANT SELECT ON TABLE droppable_products TO app_read_user;
GRANT SELECT ON TABLE droppable_orders TO app_read_user;
GRANT SELECT ON TABLE droppable_order_items TO app_read_user;

GRANT USAGE, SELECT ON SEQUENCE droppable_categories_category_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE droppable_customers_customer_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE droppable_products_product_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE droppable_orders_order_id_seq TO app_admin_user;
GRANT USAGE, SELECT ON SEQUENCE droppable_order_items_order_item_id_seq TO app_admin_user;

INSERT INTO droppable_categories (category_name, description) VALUES
('Electronics', 'Gadgets, appliances, and electronic components'),
('Apparel & Fashion', 'Clothing, footwear, and fashion accessories'),
('Home & Kitchen', 'Furniture, cookware, and home decor items'),
('Books & Stationery', 'Physical books, journals, and office supplies'),
('Sports & Outdoors', 'Sporting goods, fitness equipment, and camping gear');

INSERT INTO droppable_customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, metadata) VALUES
('Alexander', 'Hamilton', 'alexander.hamilton@example.com', '+1-555-0199', '1985-01-11', 1250, '{"preferred_payment": "Credit Card", "segment": "VIP"}'),
('Elizabeth', 'Schuyler', 'elizabeth.schuyler@example.com', '+1-555-0198', '1987-08-09', 2450, '{"preferred_payment": "PayPal", "segment": "VIP"}'),
('Aaron', 'Burr', 'aaron.burr@example.com', '+1-555-0197', '1986-02-06', 450, '{"preferred_payment": "Debit Card", "segment": "Regular"}'),
('John', 'Laurens', 'john.laurens@example.com', '+1-555-0196', '1984-10-28', 120, '{"preferred_payment": "Apple Pay", "segment": "Casual"}'),
('Marquis', 'Lafayette', 'marquis.lafayette@example.com', '+1-555-0195', '1980-09-06', 3150, '{"preferred_payment": "Wire Transfer", "segment": "Elite"}'),
('Thomas', 'Jefferson', 'thomas.jefferson@example.com', '+1-555-0194', '1983-04-13', 890, '{"preferred_payment": "Credit Card", "segment": "Regular"}'),
('James', 'Madison', 'james.madison@example.com', '+1-555-0193', '1981-03-16', 670, '{"preferred_payment": "Credit Card", "segment": "Regular"}'),
('Angelica', 'Schuyler', 'angelica.schuyler@example.com', '+1-555-0192', '1986-02-20', 1800, '{"preferred_payment": "PayPal", "segment": "VIP"}'),
('Peggy', 'Schuyler', 'peggy.schuyler@example.com', '+1-555-0191', '1989-09-19', 320, '{"preferred_payment": "Apple Pay", "segment": "Casual"}'),
('Hercules', 'Mulligan', 'hercules.mulligan@example.com', '+1-555-0190', '1980-06-01', 1100, '{"preferred_payment": "Debit Card", "segment": "Regular"}');

INSERT INTO droppable_products (category_id, product_name, sku, price, cost_price, stock_quantity, weight_kg, is_discontinued)
WITH generated_product_data AS (
    SELECT
        c.category_id,
        c.category_name,
        p.product_index,
        CASE p.product_index
            WHEN 1 THEN 'Premium ' || c.category_name || ' Item A'
            WHEN 2 THEN 'Standard ' || c.category_name || ' Item B'
            WHEN 3 THEN 'Budget ' || c.category_name || ' Item C'
            WHEN 4 THEN 'Eco-Friendly ' || c.category_name || ' Item D'
            ELSE 'Deluxe ' || c.category_name || ' Item E'
        END AS product_name,
        UPPER(SUBSTRING(c.category_name FROM 1 FOR 3)) || '-' || LPAD(p.product_index::text, 4, '0') || '-' || LPAD(c.category_id::text, 4, '0') AS sku,
        ((35.50 * p.product_index) + 12.50)::numeric(12,2) AS price,
        ((15.00 * p.product_index) + 5.25)::numeric(12,2) AS cost_price,
        (100 - (p.product_index * 12))::integer AS stock_quantity,
        (0.75 * p.product_index)::numeric(6,2) AS weight_kg,
        FALSE AS is_discontinued
    FROM droppable_categories c
    CROSS JOIN (SELECT GENERATE_SERIES(1, 5) AS product_index) p
)
SELECT category_id, product_name, sku, price, cost_price, stock_quantity, weight_kg, is_discontinued
FROM generated_product_data;

INSERT INTO droppable_orders (customer_id, order_date, status, shipping_address, billing_address, estimated_delivery_date, shipping_cost)
WITH customer_list AS (
    SELECT customer_id, first_name, last_name, loyalty_points FROM droppable_customers
),
order_arrangement AS (
    SELECT
        customer_id,
        CURRENT_TIMESTAMP - (idx || ' days')::INTERVAL AS order_date,
        CASE (idx % 4)
            WHEN 0 THEN 'Delivered'
            WHEN 1 THEN 'Shipped'
            WHEN 2 THEN 'Processing'
            ELSE 'Pending'
        END AS status,
        first_name || ' ' || last_name || ', Boulevard Road, Block ' || idx AS addr,
        CURRENT_TIMESTAMP + ((5 - idx) || ' days')::INTERVAL AS est_delivery,
        (9.99 + (idx * 2.50))::numeric(10,2) AS ship_cost
    FROM customer_list
    CROSS JOIN (SELECT GENERATE_SERIES(1, 3) AS idx) s
)
SELECT customer_id, order_date, status, addr, addr, est_delivery, ship_cost
FROM order_arrangement;

INSERT INTO droppable_order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_rate)
WITH candidate_orders AS (
    SELECT order_id, customer_id, (order_id % 5) + 1 AS rel_factor FROM droppable_orders
),
candidate_products AS (
    SELECT product_id, price, (product_id % 5) + 1 AS prod_factor FROM droppable_products
)
SELECT
    co.order_id,
    cp.product_id,
    (((co.order_id + cp.product_id) % 3) + 1) AS quantity,
    cp.price AS unit_price,
    CASE
        WHEN ((co.order_id + cp.product_id) % 5) = 0 THEN (cp.price * 0.10)::numeric(12,2)
        ELSE 0.00
    END AS discount_amount,
    CASE
        WHEN cp.price > 120.00 THEN 0.0800
        ELSE 0.0450
    END AS tax_rate
FROM candidate_orders co
JOIN candidate_products cp ON co.rel_factor = cp.prod_factor;

UPDATE droppable_orders o
SET total_amount = COALESCE(
    (
        SELECT SUM((item.quantity * (item.unit_price - item.discount_amount)) * (1.0000 + item.tax_rate))
        FROM droppable_order_items item
        WHERE item.order_id = o.order_id
    ), 0.00
) + o.shipping_cost;

ALTER TABLE droppable_customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE droppable_customers ADD COLUMN notes TEXT;
ALTER TABLE droppable_products ADD COLUMN internal_remarks TEXT;

UPDATE droppable_customers c
SET loyalty_points = c.loyalty_points + COALESCE(
    (
        SELECT FLOOR(SUM(o.total_amount) * 0.05)::integer
        FROM droppable_orders o
        WHERE o.customer_id = c.customer_id AND o.status = 'Delivered'
    ), 0
)
WHERE c.is_active = TRUE;

UPDATE droppable_customers c
SET metadata = CAST(
    '{' ||
    '"total_orders_placed": ' || COALESCE((SELECT COUNT(o.order_id) FROM droppable_orders o WHERE o.customer_id = c.customer_id), 0)::text || ', ' ||
    '"aggregated_spent_usd": ' || COALESCE((SELECT ROUND(SUM(o.total_amount)::numeric, 2) FROM droppable_orders o WHERE o.customer_id = c.customer_id), 0.00)::text || ', ' ||
    '"highest_transaction": ' || COALESCE((SELECT MAX(o.total_amount) FROM droppable_orders o WHERE o.customer_id = c.customer_id), 0.00)::text || ', ' ||
    '"system_calculated_factor": ' || (CASE WHEN c.loyalty_points > 1500 THEN 1.85 ELSE 1.15 END)::text ||
    '}'
    AS JSON
);

CREATE OR REPLACE VIEW droppable_sales_report_view AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email AS customer_email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_items_purchased,
    SUM(oi.quantity * oi.unit_price) AS gross_sales_amount,
    SUM(oi.quantity * oi.discount_amount) AS total_discounts_applied,
    SUM((oi.quantity * (oi.unit_price - oi.discount_amount)) * oi.tax_rate) AS total_tax_collected,
    SUM((oi.quantity * (oi.unit_price - oi.discount_amount)) * (1.0000 + oi.tax_rate)) + SUM(DISTINCT o.shipping_cost) AS net_sales_including_shipping,
    AVG(o.total_amount) AS average_order_value,
    MAX(o.order_date) AS most_recent_purchase_date
FROM droppable_customers c
JOIN droppable_orders o ON c.customer_id = o.customer_id
JOIN droppable_order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

GRANT SELECT ON droppable_sales_report_view TO app_read_user;
GRANT ALL PRIVILEGES ON droppable_sales_report_view TO app_admin_user;