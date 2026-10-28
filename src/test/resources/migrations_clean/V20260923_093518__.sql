DROP VIEW IF EXISTS inventory_replenishment_analysis;
DROP VIEW IF EXISTS monthly_sales_summary;
DROP VIEW IF EXISTS customer_spending_behavior;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS customer_groups;

DROP USER IF EXISTS migration_reporting_user;
DROP USER IF EXISTS migration_admin_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customer_groups (
    group_id SERIAL PRIMARY KEY,
    group_name VARCHAR(100) NOT NULL UNIQUE,
    discount_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    group_id INT REFERENCES customer_groups(group_id) ON DELETE CASCADE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    loyalty_points INT NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    display_order INT NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL UNIQUE DEFAULT ('SKU-' || UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 8)) || '-' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY')),
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    cost_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    retail_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    weight_kg NUMERIC(8, 3) NOT NULL DEFAULT 0.100,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL UNIQUE,
    location_address TEXT NOT NULL,
    manager_name VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    last_restocked TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    order_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    tracking_number VARCHAR(100),
    shipping_cost NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    estimated_delivery TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

INSERT INTO customer_groups (group_name, discount_percentage, notes) VALUES
('Standard Tier', 0.00, 'Regular customers without special discounts'),
('Silver Tier', 5.00, 'Loyal customers with 5% discount on all purchases'),
('Gold Tier', 10.00, 'Premium loyalty program members with 10% discount'),
('VIP Tier', 15.00, 'Exclusive access members with 15% discount');

INSERT INTO categories (category_name, parent_category_id, display_order) VALUES
('Electronics', NULL, 1),
('Computers & Laptops', 1, 1),
('Smartphones & Accessories', 1, 2),
('Home Appliances', NULL, 2);

INSERT INTO warehouses (warehouse_name, location_address, manager_name) VALUES
('Central Distribution Center', '100 Logistics Blvd, Chicago, IL', 'John Doe'),
('West Coast Fulfillment', '500 Pacific Way, Seattle, WA', 'Jane Smith'),
('East Coast Hub', '300 Atlantic Dr, Newark, NJ', 'Robert Johnson');

CREATE VIEW customer_spending_behavior AS
SELECT
    c.customer_id,
    CONCAT(c.last_name, ', ', c.first_name) AS customer_full_name,
    COALESCE(cg.group_name, 'No Group') AS customer_tier,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_spending,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00)), 0.00) AS discounted_spending,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00) * (1.00 - COALESCE(cg.discount_percentage, 0.00) / 100.00)), 0.00) AS net_spending,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'Inactive'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) < 250.00 THEN 'Bronze Customer'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) BETWEEN 250.00 AND 1000.00 THEN 'Silver Customer'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) BETWEEN 1000.01 AND 5000.00 THEN 'Gold Customer'
        ELSE 'Diamond Customer'
    END AS spending_segment,
    RANK() OVER (PARTITION BY cg.group_id ORDER BY COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00)), 0.00) DESC) AS rank_in_tier,
    AVG(COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00)), 0.00)) OVER (PARTITION BY cg.group_id) AS average_tier_spending
FROM customers c
LEFT JOIN customer_groups cg ON c.group_id = cg.group_id
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.last_name, c.first_name, cg.group_id, cg.group_name, cg.discount_percentage;

CREATE VIEW monthly_sales_summary AS
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM') AS sales_month,
    cat.category_name,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS raw_sales_revenue,
    SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00)) AS discounted_revenue,
    (SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00)) -
     LAG(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00)), 1)
     OVER (PARTITION BY p.product_id ORDER BY TO_CHAR(o.order_date, 'YYYY-MM'))) AS revenue_change_from_prev_month,
    ROUND((SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00)) /
           NULLIF(SUM(SUM(oi.quantity * oi.unit_price * (1.00 - oi.discount_applied / 100.00))) OVER (PARTITION BY TO_CHAR(o.order_date, 'YYYY-MM')), 0)) * 100, 2) AS category_revenue_share_percentage
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN categories cat ON p.category_id = cat.category_id
WHERE o.order_status = 'Completed'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM'), cat.category_name, p.product_id, p.product_name;

CREATE VIEW inventory_replenishment_analysis AS
SELECT
    w.warehouse_name,
    p.sku,
    p.product_name,
    i.quantity AS current_stock,
    i.reorder_level,
    CASE
        WHEN i.quantity = 0 THEN 'OUT OF STOCK'
        WHEN i.quantity <= i.reorder_level THEN 'REORDER NOW'
        WHEN i.quantity <= (i.reorder_level * 1.5) THEN 'STOCK LOW'
        ELSE 'ADEQUATE'
    END AS stock_status,
    COALESCE((
        SELECT SUM(oi.quantity)
        FROM order_items oi
        JOIN orders o ON oi.order_id = o.order_id
        WHERE oi.product_id = p.product_id
          AND o.order_date >= CURRENT_TIMESTAMP - INTERVAL '30 days'
    ), 0) AS units_sold_last_30_days,
    CASE
        WHEN i.quantity = 0 THEN 999.99
        ELSE ROUND(
            (COALESCE((
                SELECT SUM(oi.quantity)
                FROM order_items oi
                JOIN orders o ON oi.order_id = o.order_id
                WHERE oi.product_id = p.product_id
                  AND o.order_date >= CURRENT_TIMESTAMP - INTERVAL '30 days'
            ), 0)::NUMERIC / i.quantity::NUMERIC) * 100, 2
        )
    END AS estimated_depletion_velocity_ratio
FROM inventory i
JOIN products p ON i.product_id = p.product_id
JOIN warehouses w ON i.warehouse_id = w.warehouse_id;

ALTER TABLE customers ADD COLUMN ip_address VARCHAR(45) DEFAULT '127.0.0.1';
ALTER TABLE products ADD COLUMN safety_stock_limit INT DEFAULT 5;

GRANT SELECT ON TABLE customer_spending_behavior TO migration_reporting_user;
GRANT SELECT ON TABLE monthly_sales_summary TO migration_reporting_user;
GRANT SELECT ON TABLE inventory_replenishment_analysis TO migration_reporting_user;
GRANT SELECT ON TABLE customer_groups TO migration_reporting_user;
GRANT SELECT ON TABLE customers TO migration_reporting_user;
GRANT SELECT ON TABLE categories TO migration_reporting_user;
GRANT SELECT ON TABLE products TO migration_reporting_user;
GRANT SELECT ON TABLE warehouses TO migration_reporting_user;
GRANT SELECT ON TABLE inventory TO migration_reporting_user;
GRANT SELECT ON TABLE orders TO migration_reporting_user;
GRANT SELECT ON TABLE order_items TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_groups TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;