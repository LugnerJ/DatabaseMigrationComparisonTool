DROP VIEW IF EXISTS order_fulfillment_report;
DROP VIEW IF EXISTS customer_analytics_view;
DROP VIEW IF EXISTS product_sales_summary;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS user_activity_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_app;

CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    loyalty_points INTEGER DEFAULT 0,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    parent_category_id UUID,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id UUID,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    attributes JSONB,
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    promo_code VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE user_activity_logs (
    log_id UUID PRIMARY KEY,
    actor_username VARCHAR(100) NOT NULL,
    action_type VARCHAR(100) NOT NULL,
    target_entity VARCHAR(100),
    old_values JSONB,
    new_values JSONB,
    client_ip VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_transactions (
    transaction_id UUID PRIMARY KEY,
    product_id UUID NOT NULL,
    quantity_change INTEGER NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    reference_order_id UUID,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE categories ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id) ON DELETE CASCADE;
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE;
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;
ALTER TABLE inventory_transactions ADD CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;
ALTER TABLE inventory_transactions ADD CONSTRAINT fk_inventory_order FOREIGN KEY (reference_order_id) REFERENCES orders (order_id) ON DELETE CASCADE;

CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_inventory_product_id ON inventory_transactions (product_id);

CREATE VIEW product_sales_summary AS
SELECT 
    p.product_id,
    p.sku,
    p.name AS product_name,
    c.name AS category_name,
    p.price,
    p.cost,
    (p.price - p.cost) AS unit_margin,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_sales,
    COALESCE(SUM(oi.quantity * (oi.unit_price - p.cost)), 0.00) AS gross_profit,
    CASE 
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) > 10000 THEN 'High Performer'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) BETWEEN 1000 AND 10000 THEN 'Moderate Performer'
        ELSE 'Low Performer'
    END AS performance_tier
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.name, c.name, p.price, p.cost;

CREATE VIEW customer_analytics_view AS
SELECT 
    cust.customer_id,
    cust.first_name || ' ' || cust.last_name AS full_name,
    cust.email,
    cust.country,
    cust.loyalty_points,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    CASE 
        WHEN cust.loyalty_points > 500 AND COALESCE(SUM(o.total_amount), 0.00) > 5000 THEN 'VIP Platinum'
        WHEN cust.loyalty_points > 200 OR COALESCE(SUM(o.total_amount), 0.00) > 2000 THEN 'VIP Gold'
        ELSE 'Standard'
    END AS customer_tier
FROM customers cust
LEFT JOIN orders o ON cust.customer_id = o.customer_id
GROUP BY cust.customer_id, cust.first_name, cust.last_name, cust.email, cust.country, cust.loyalty_points;

CREATE VIEW order_fulfillment_report AS
SELECT 
    o.order_id,
    o.order_date,
    o.status,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    COUNT(oi.order_item_id) AS total_distinct_items,
    SUM(oi.quantity) AS total_physical_items,
    o.shipping_cost,
    o.tax_amount,
    o.total_amount AS order_grand_total,
    SUM(oi.quantity * oi.unit_price) AS items_subtotal,
    SUM(oi.discount_amount) AS total_discount_given,
    (o.total_amount - o.shipping_cost - o.tax_amount) AS computed_net_revenue,
    CASE 
        WHEN o.total_amount > 1000 THEN 'Platinum Order'
        WHEN o.total_amount BETWEEN 500 AND 1000 THEN 'Gold Order'
        ELSE 'Standard Order'
    END AS order_value_tier,
    CASE 
        WHEN o.shipping_address LIKE '%USA%' OR o.shipping_address LIKE '%CA%' OR o.shipping_address LIKE '%NY%' THEN 'Domestic'
        ELSE 'International'
    END AS shipping_destination_type
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, o.status, c.customer_id, c.first_name, c.last_name, c.email, o.shipping_cost, o.tax_amount, o.total_amount, o.shipping_address;

INSERT INTO categories (category_id, name, description, parent_category_id, is_active)
VALUES 
('a7b445be-0419-4cb3-bb5b-381014168051', 'Electronics', 'Devices, gadgets, and consumer electronics', NULL, TRUE),
('b39f1c84-9548-4cb9-b883-2f22b7c7b8e1', 'Computers', 'Laptops, Desktops, and accessories', 'a7b445be-0419-4cb3-bb5b-381014168051', TRUE),
('c58e13d9-482d-4bf2-be72-747d2fde5181', 'Smartphones', 'Mobile phones and related accessories', 'a7b445be-0419-4cb3-bb5b-381014168051', TRUE),
('d2ef48c3-2a62-43fa-a67b-1cb8ffbb5d92', 'Home Appliances', 'Appliances for home comfort and utility', NULL, TRUE);

INSERT INTO customers (customer_id, first_name, last_name, email, phone, postal_code, country, loyalty_points, metadata)
VALUES 
('e16347db-d8bc-4674-9844-0a373b9e4a3b', 'John', 'Doe', 'john.doe@example.com', '123-456-7890', '90210', 'USA', 150, '{"preferred_contact": "email", "newsletter_subscribed": true}'),
('f25458ec-e9cd-4785-a955-1b483c0f5b4c', 'Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', 'SW1A 1AA', 'UK', 350, '{"preferred_contact": "phone", "newsletter_subscribed": false}'),
('034569fa-fa3e-48c6-a67d-2c594d1f6c5d', 'Alice', 'Johnson', 'alice.j@example.com', NULL, '10001', 'USA', 600, '{"preferred_contact": "email", "newsletter_subscribed": true}'),
('14567afd-012a-49d7-b78e-3d605e2f7d6e', 'Bob', 'Brown', 'bob.brown@example.com', '555-555-5555', 'M5V 2T6', 'Canada', 50, '{"preferred_contact": "email", "newsletter_subscribed": false}');

INSERT INTO products (product_id, category_id, sku, name, description, price, cost, stock_quantity, attributes, discontinued)
VALUES 
('25678bfe-123b-4ae8-c89f-4e716f3f8e7f', 'b39f1c84-9548-4cb9-b883-2f22b7c7b8e1', 'LAP-PRO-15', 'Pro Laptop 15-inch', 'High-performance laptop for developers and creators', 1499.99, 950.00, 45, '{"ram": "16GB", "storage": "512GB SSD", "color": "Space Gray"}', FALSE),
('36789caf-234c-4bf9-d90a-5f827f4f9f80', 'b39f1c84-9548-4cb9-b883-2f22b7c7b8e1', 'MOU-WIRE-01', 'Wireless Ergonomic Mouse', 'Comfortable wireless mouse with multi-device pairing', 49.99, 15.50, 120, '{"dpi": 4000, "battery_life": "70 days", "color": "Black"}', FALSE),
('47890dab-345d-4ca0-e01b-6f938f5f0f91', 'c58e13d9-482d-4bf2-be72-747d2fde5181', 'PHN-SM12-64', 'SmartPhone 12 64GB', 'Latest generation smartphone with OLED display', 799.99, 450.00, 30, '{"screen_size": "6.1 inches", "storage": "64GB", "color": "Blue"}', FALSE),
('58901eab-456e-4cb1-f12c-7fa49f6f1f02', 'd2ef48c3-2a62-43fa-a67b-1cb8ffbb5d92', 'ROB-VAC-X9', 'RoboVac Elite X9', 'Smart robotic vacuum cleaner with mapping technology', 399.99, 180.00, 15, '{"suction_power": "2500Pa", "app_compatible": true, "color": "White"}', FALSE);

INSERT INTO orders (order_id, customer_id, order_date, status, shipping_cost, tax_amount, total_amount, promo_code, shipping_address, billing_address)
VALUES 
('69012fab-567f-4cc2-023d-8fb50f7f2f13', 'e16347db-d8bc-4674-9844-0a373b9e4a3b', '2023-10-01 10:15:30+00', 'Completed', 15.00, 120.00, 1634.99, 'WELCOME10', '123 Elm St, Beverly Hills, CA 90210', '123 Elm St, Beverly Hills, CA 90210'),
('70123abc-678a-4cd3-134e-9fc61f8f3f24', 'f25458ec-e9cd-4785-a955-1b483c0f5b4c', '2023-10-05 14:22:11+00', 'Completed', 25.00, 0.00, 74.99, NULL, '10 Downing St, London SW1A 1AA', '10 Downing St, London SW1A 1AA'),
('81234abc-789a-4ce4-245f-0fd72f9f4f35', '034569fa-fa3e-48c6-a67d-2c594d1f6c5d', '2023-10-10 09:05:00+00', 'Completed', 0.00, 155.00, 2054.97, 'VIPSHIP', '456 Broadway, New York, NY 10001', '456 Broadway, New York, NY 10001');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount)
VALUES 
('92345abc-890a-4cf5-3560-1fe83faf5f46', '69012fab-567f-4cc2-023d-8fb50f7f2f13', '25678bfe-123b-4ae8-c89f-4e716f3f8e7f', 1, 1499.99, 150.00),
('03456abc-901a-4d06-4671-20f94fbf6f57', '69012fab-567f-4cc2-023d-8fb50f7f2f13', '36789caf-234c-4bf9-d90a-5f827f4f9f80', 1, 49.99, 0.00),
('14567abc-012a-4d17-5782-310a5fcf7f68', '70123abc-678a-4cd3-134e-9fc61f8f3f24', '36789caf-234c-4bf9-d90a-5f827f4f9f80', 1, 49.99, 0.00),
('25678abc-123a-4d28-6893-421b6fdf8f79', '81234abc-789a-4ce4-245f-0fd72f9f4f35', '25678bfe-123b-4ae8-c89f-4e716f3f8e7f', 1, 1499.99, 100.00),
('36789abc-234a-4d39-7904-532c7fef9f8a', '81234abc-789a-4ce4-245f-0fd72f9f4f35', '58901eab-456e-4cb1-f12c-7fa49f6f1f02', 1, 399.99, 0.00),
('47890abc-345a-4e4a-8015-643d8fff0f9b', '81234abc-789a-4ce4-245f-0fd72f9f4f35', '36789caf-234c-4bf9-d90a-5f827f4f9f80', 3, 49.99, 15.00);

INSERT INTO inventory_transactions (transaction_id, product_id, quantity_change, transaction_type, reference_order_id, notes)
VALUES 
('f123456a-1111-2222-3333-444444444444', '25678bfe-123b-4ae8-c89f-4e716f3f8e7f', -1, 'Sale', '69012fab-567f-4cc2-023d-8fb50f7f2f13', 'Order deduction'),
('f234567b-2222-3333-4444-555555555555', '36789caf-234c-4bf9-d90a-5f827f4f9f80', -1, 'Sale', '69012fab-567f-4cc2-023d-8fb50f7f2f13', 'Order deduction'),
('f345678c-3333-4444-5555-666666666666', '36789caf-234c-4bf9-d90a-5f827f4f9f80', -1, 'Sale', '70123abc-678a-4cd3-134e-9fc61f8f3f24', 'Order deduction'),
('f456789d-4444-5555-6666-777777777777', '25678bfe-123b-4ae8-c89f-4e716f3f8e7f', -1, 'Sale', '81234abc-789a-4ce4-245f-0fd72f9f4f35', 'Order deduction'),
('f567890e-5555-6666-7777-888888888888', '58901eab-456e-4cb1-f12c-7fa49f6f1f02', -1, 'Sale', '81234abc-789a-4ce4-245f-0fd72f9f4f35', 'Order deduction'),
('f678901f-6666-7777-8888-999999999999', '36789caf-234c-4bf9-d90a-5f827f4f9f80', -3, 'Sale', '81234abc-789a-4ce4-245f-0fd72f9f4f35', 'Order deduction');

INSERT INTO user_activity_logs (log_id, actor_username, action_type, target_entity, old_values, new_values, client_ip)
VALUES 
('d1111111-a8bb-47aa-9bb1-e3f4a25c7e3f', 'migration_app', 'INSERT', 'orders', NULL, '{"order_id": "81234abc-789a-4ce4-245f-0fd72f9f4f35"}', '127.0.0.1'),
('d2222222-b9cc-58bb-accc-f4f5a36d8f4a', 'migration_app', 'UPDATE', 'customers', '{"customer_id": "e16347db-d8bc-4674-9844-0a373b9e4a3b", "loyalty_points": 150}', '{"customer_id": "e16347db-d8bc-4674-9844-0a373b9e4a3b", "loyalty_points": 313}', '127.0.0.1');

UPDATE customers c
SET loyalty_points = loyalty_points + COALESCE(
    (SELECT FLOOR(SUM(o.total_amount) / 10)::INTEGER 
     FROM orders o 
     WHERE o.customer_id = c.customer_id), 0
)
WHERE EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
);

GRANT SELECT ON customers TO migration_analyst;
GRANT SELECT ON categories TO migration_analyst;
GRANT SELECT ON products TO migration_analyst;
GRANT SELECT ON orders TO migration_analyst;
GRANT SELECT ON order_items TO migration_analyst;
GRANT SELECT ON user_activity_logs TO migration_analyst;
GRANT SELECT ON inventory_transactions TO migration_analyst;
GRANT SELECT ON product_sales_summary TO migration_analyst;
GRANT SELECT ON customer_analytics_view TO migration_analyst;
GRANT SELECT ON order_fulfillment_report TO migration_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_transactions TO migration_app;
GRANT SELECT, INSERT ON user_activity_logs TO migration_app;
GRANT SELECT ON product_sales_summary TO migration_app;
GRANT SELECT ON customer_analytics_view TO migration_app;
GRANT SELECT ON order_fulfillment_report TO migration_app;