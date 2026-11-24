DROP VIEW IF EXISTS warehouse_stock_alerts_v;
DROP VIEW IF EXISTS product_profitability_v;
DROP VIEW IF EXISTS monthly_sales_summary_v;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS sales_analyst;

CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'Customer',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    failed_login_attempts INT NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id),
    is_visible BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    price_usd NUMERIC(12, 4) NOT NULL,
    compare_at_price_usd NUMERIC(12, 4),
    cost_usd NUMERIC(12, 4) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_code VARCHAR(20) NOT NULL UNIQUE,
    warehouse_name VARCHAR(100) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    warehouse_id INT NOT NULL REFERENCES warehouses(warehouse_id),
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_point INT NOT NULL DEFAULT 10,
    reorder_quantity INT NOT NULL DEFAULT 50,
    last_counted_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT unique_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Draft',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'Unpaid',
    fulfillment_status VARCHAR(50) NOT NULL DEFAULT 'Unfulfilled',
    currency VARCHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    shipping_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    total_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE,
    shipped_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    price_at_purchase NUMERIC(12, 4) NOT NULL,
    cost_at_purchase NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_data TEXT,
    new_data TEXT,
    changed_by VARCHAR(150) NOT NULL DEFAULT 'SYSTEM',
    changed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE VIEW product_profitability_v AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    c.category_name,
    p.price_usd,
    p.cost_usd,
    (p.price_usd - p.cost_usd) AS unit_margin,
    CASE
        WHEN p.price_usd > 0
        THEN ROUND(((p.price_usd - p.cost_usd) / p.price_usd) * 100, 2)
        ELSE 0.00
    END AS margin_percentage,
    COALESCE(SUM(i.quantity_on_hand), 0) AS total_stock,
    COALESCE(SUM(i.quantity_on_hand * p.price_usd), 0.00) AS total_stock_value_retail,
    COALESCE(SUM(i.quantity_on_hand * p.cost_usd), 0.00) AS total_stock_value_cost,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.price_at_purchase), 0.00) AS gross_sales,
    COALESCE(SUM(oi.discount_amount), 0.00) AS total_discounts,
    COALESCE(SUM(oi.quantity * oi.price_at_purchase) - SUM(oi.discount_amount), 0.00) AS net_sales,
    COALESCE(SUM(oi.quantity * (oi.price_at_purchase - oi.cost_at_purchase)) - SUM(oi.discount_amount), 0.00) AS net_profit
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
LEFT JOIN inventory i ON p.product_id = i.product_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.product_name, c.category_name, p.price_usd, p.cost_usd;

CREATE VIEW warehouse_stock_alerts_v AS
SELECT
    w.warehouse_code,
    w.warehouse_name,
    p.sku,
    p.product_name,
    i.quantity_on_hand,
    i.quantity_reserved,
    (i.quantity_on_hand - i.quantity_reserved) AS quantity_available,
    i.reorder_point,
    i.reorder_quantity,
    CASE
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= 0 THEN 'OUT OF STOCK'
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= (i.reorder_point * 0.3) THEN 'CRITICAL LOW'
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= i.reorder_point THEN 'REORDER WARNING'
        ELSE 'HEALTHY'
    END AS inventory_status,
    CASE
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= i.reorder_point
        THEN i.reorder_quantity + (i.reorder_point - (i.quantity_on_hand - i.quantity_reserved))
        ELSE 0
    END AS suggested_reorder_amount
FROM inventory i
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
JOIN products p ON i.product_id = p.product_id;

CREATE VIEW monthly_sales_summary_v AS
SELECT
    TO_CHAR(o.placed_at, 'YYYY-MM') AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COUNT(DISTINCT o.user_id) AS unique_customers,
    SUM(o.subtotal_amount) AS gross_subtotal,
    SUM(o.tax_amount) AS total_tax,
    SUM(o.shipping_amount) AS total_shipping,
    SUM(o.discount_amount) AS total_discount,
    SUM(o.total_amount) AS total_revenue,
    AVG(o.total_amount) AS average_order_value,
    SUM(CASE WHEN o.order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders_count,
    SUM(CASE WHEN o.order_status = 'Cancelled' THEN o.total_amount ELSE 0.00 END) AS lost_revenue_cancelled
FROM orders o
WHERE o.placed_at IS NOT NULL
GROUP BY TO_CHAR(o.placed_at, 'YYYY-MM');

INSERT INTO app_users (username, email, password_hash, role) VALUES
('admin_user', 'admin@mystore.com', 'hashed_pass_123', 'Administrator'),
('manager_bob', 'bob@mystore.com', 'hashed_pass_456', 'Manager'),
('analyst_jane', 'jane@mystore.com', 'hashed_pass_789', 'Analyst'),
('customer_john', 'john.doe@gmail.com', 'hashed_pass_abc', 'Customer'),
('customer_alice', 'alice.smith@yahoo.com', 'hashed_pass_def', 'Customer');

INSERT INTO categories (category_name, category_slug, description, parent_category_id) VALUES
('Electronics', 'electronics', 'Electronic gadgets, components, and accessories', NULL),
('Home & Kitchen', 'home-kitchen', 'Appliances and home decoration products', NULL);

INSERT INTO categories (category_name, category_slug, description, parent_category_id) VALUES
('Smartphones', 'smartphones', 'Mobile devices and cellular phones', (SELECT category_id FROM categories WHERE category_slug = 'electronics')),
('Computers', 'computers', 'Laptops, desktops, servers, and parts', (SELECT category_id FROM categories WHERE category_slug = 'electronics')),
('Kitchenware', 'kitchenware', 'Pots, pans, cutlery, and kitchen appliances', (SELECT category_id FROM categories WHERE category_slug = 'home-kitchen'));

INSERT INTO products (sku, product_name, slug, description, price_usd, compare_at_price_usd, cost_usd, category_id, weight_kg) VALUES
('IPHONE-15-PRO', 'iPhone 15 Pro Max 256GB', 'iphone-15-pro-max-256gb', 'Apple flagship smartphone with titanium design', 1199.9900, 1299.9900, 550.0000, (SELECT category_id FROM categories WHERE category_slug = 'smartphones'), 0.221),
('MACBOOK-M3-16', 'MacBook Pro 16" M3 Max', 'macbook-pro-16-m3-max', 'High performance developer machine with 36GB RAM', 3499.9900, NULL, 1800.0000, (SELECT category_id FROM categories WHERE category_slug = 'computers'), 2.160),
('DELL-XPS-13', 'Dell XPS 13 Laptop', 'dell-xps-13-laptop', 'Compact Windows ultrabook with touch display', 1249.9900, 1399.9900, 750.0000, (SELECT category_id FROM categories WHERE category_slug = 'computers'), 1.200),
('INSTANT-POT-DUE', 'Instant Pot Duo 7-in-1', 'instant-pot-duo-7-in-1', 'Multi-functional electric pressure cooker', 89.9900, 99.9900, 35.0000, (SELECT category_id FROM categories WHERE category_slug = 'kitchenware'), 5.200);

INSERT INTO warehouses (warehouse_code, warehouse_name, address_line1, city, state_province, postal_code, country) VALUES
('WH-US-EAST', 'US East Distribution Center', '100 Logistics Blvd', 'Newark', 'NJ', '07101', 'United States'),
('WH-US-WEST', 'US West Fulfillment Hub', '500 Silicon Way', 'Reno', 'NV', '89501', 'United States');

INSERT INTO inventory (product_id, warehouse_id, quantity_on_hand, quantity_reserved, reorder_point, reorder_quantity) VALUES
((SELECT product_id FROM products WHERE sku = 'IPHONE-15-PRO'), (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-EAST'), 150, 12, 30, 100),
((SELECT product_id FROM products WHERE sku = 'IPHONE-15-PRO'), (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-WEST'), 80, 5, 20, 50),
((SELECT product_id FROM products WHERE sku = 'MACBOOK-M3-16'), (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-EAST'), 45, 8, 10, 20),
((SELECT product_id FROM products WHERE sku = 'MACBOOK-M3-16'), (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-WEST'), 25, 2, 5, 15),
((SELECT product_id FROM products WHERE sku = 'DELL-XPS-13'), (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-EAST'), 12, 10, 15, 30),
((SELECT product_id FROM products WHERE sku = 'DELL-XPS-13'), (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-WEST'), 3, 2, 10, 20),
((SELECT product_id FROM products WHERE sku = 'INSTANT-POT-DUE'), (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-EAST'), 300, 45, 50, 150);

INSERT INTO orders (user_id, order_number, order_status, payment_status, fulfillment_status, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, shipping_address_street, shipping_address_city, shipping_address_zip, shipping_address_country, placed_at) VALUES
((SELECT user_id FROM app_users WHERE username = 'customer_john'), 'ORD-2023-1001', 'Completed', 'Paid', 'Fulfilled', 1289.9800, 103.2000, 15.0000, 100.0000, 1308.1800, '123 Main St', 'New York', '10001', 'United States', '2023-10-15 14:30:00+00'),
((SELECT user_id FROM app_users WHERE username = 'customer_alice'), 'ORD-2023-1002', 'Completed', 'Paid', 'Fulfilled', 3589.9800, 287.2000, 0.0000, 0.0000, 3877.1800, '456 Oak Rd', 'San Francisco', '94102', 'United States', '2023-10-18 09:15:00+00'),
((SELECT user_id FROM app_users WHERE username = 'customer_john'), 'ORD-2023-1101', 'Processing', 'Paid', 'Unfulfilled', 1199.9900, 96.0000, 15.0000, 0.0000, 1310.9900, '123 Main St', 'New York', '10001', 'United States', '2023-11-02 11:45:00+00');

INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase, cost_at_purchase, discount_amount) VALUES
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-1001'), (SELECT product_id FROM products WHERE sku = 'IPHONE-15-PRO'), 1, 1199.9900, 550.0000, 100.0000),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-1001'), (SELECT product_id FROM products WHERE sku = 'INSTANT-POT-DUE'), 1, 89.9900, 35.0000, 0.0000),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-1002'), (SELECT product_id FROM products WHERE sku = 'MACBOOK-M3-16'), 1, 3499.9900, 1800.0000, 0.0000),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-1002'), (SELECT product_id FROM products WHERE sku = 'INSTANT-POT-DUE'), 1, 89.9900, 35.0000, 0.0000),
((SELECT order_id FROM orders WHERE order_number = 'ORD-2023-1101'), (SELECT product_id FROM products WHERE sku = 'IPHONE-15-PRO'), 1, 1199.9900, 550.0000, 0.0000);

INSERT INTO audit_logs (table_name, action_type, record_id, old_data, new_data, changed_by) VALUES
('products', 'INSERT', (SELECT product_id FROM products WHERE sku = 'IPHONE-15-PRO'), NULL, '{"sku": "IPHONE-15-PRO", "price_usd": 1199.99}', 'admin_user'),
('inventory', 'UPDATE', (SELECT inventory_id FROM inventory WHERE product_id = (SELECT product_id FROM products WHERE sku = 'DELL-XPS-13') AND warehouse_id = (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-US-WEST')), '{"quantity_on_hand": 5}', '{"quantity_on_hand": 3}', 'manager_bob');

GRANT USAGE ON SCHEMA public TO inventory_manager;
GRANT USAGE ON SCHEMA public TO sales_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO inventory_manager;
GRANT SELECT, INSERT ON TABLE audit_logs TO inventory_manager;

GRANT SELECT ON TABLE app_users TO inventory_manager;
GRANT SELECT ON TABLE orders TO inventory_manager;
GRANT SELECT ON TABLE order_items TO inventory_manager;

GRANT SELECT ON TABLE warehouse_stock_alerts_v TO inventory_manager;
GRANT SELECT ON TABLE product_profitability_v TO inventory_manager;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;

GRANT SELECT ON TABLE app_users TO sales_analyst;
GRANT SELECT ON TABLE categories TO sales_analyst;
GRANT SELECT ON TABLE products TO sales_analyst;
GRANT SELECT ON TABLE warehouses TO sales_analyst;
GRANT SELECT ON TABLE inventory TO sales_analyst;
GRANT SELECT ON TABLE orders TO sales_analyst;
GRANT SELECT ON TABLE order_items TO sales_analyst;
GRANT SELECT ON TABLE audit_logs TO sales_analyst;

GRANT SELECT ON TABLE warehouse_stock_alerts_v TO sales_analyst;
GRANT SELECT ON TABLE product_profitability_v TO sales_analyst;
GRANT SELECT ON TABLE monthly_sales_summary_v TO sales_analyst;