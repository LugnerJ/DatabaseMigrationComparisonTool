DROP VIEW IF EXISTS customer_sales_analytics_view;
DROP VIEW IF EXISTS warehouse_inventory_status_view;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;

DROP USER IF EXISTS migration_app_admin;
DROP USER IF EXISTS migration_app_writer;
DROP USER IF EXISTS migration_app_reader;

CREATE USER migration_app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    location VARCHAR(255) NOT NULL,
    capacity INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_warehouse_capacity CHECK (capacity > 0 AND capacity <= 1000000),
    CONSTRAINT chk_warehouse_name CHECK (LENGTH(TRIM(name)) >= 3)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    loyalty_points INT DEFAULT 0 NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0),
    CONSTRAINT chk_customer_status CHECK (status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'VIP')),
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%')
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    category VARCHAR(100) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_product_price CHECK (price >= 0.00),
    CONSTRAINT chk_product_cost CHECK (cost >= 0.00),
    CONSTRAINT chk_price_greater_than_cost CHECK (price >= cost),
    CONSTRAINT chk_sku_format CHECK (LENGTH(sku) >= 5)
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    warehouse_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 0 NOT NULL,
    reorder_level INT DEFAULT 10 NOT NULL,
    last_restocked TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE CASCADE,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT chk_inventory_quantity CHECK (quantity >= 0),
    CONSTRAINT chk_reorder_level CHECK (reorder_level >= 0),
    CONSTRAINT uq_warehouse_product UNIQUE (warehouse_id, product_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    estimated_delivery DATE,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_status CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED')),
    CONSTRAINT chk_total_amount CHECK (total_amount >= 0.00)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_item_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_order_item_discount CHECK (discount >= 0.00 AND discount <= 100.00)
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    old_data JSONB,
    new_data JSONB,
    CONSTRAINT chk_action_type CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);

CREATE VIEW warehouse_inventory_status_view AS
SELECT 
    w.warehouse_id,
    w.name AS warehouse_name,
    w.location AS warehouse_location,
    COUNT(DISTINCT i.product_id) AS unique_products_count,
    SUM(i.quantity) AS total_items_stocked,
    SUM(i.quantity * p.price) AS total_inventory_value,
    SUM(i.quantity * p.cost) AS total_inventory_cost,
    SUM(i.quantity * (p.price - p.cost)) AS potential_profit,
    CASE 
        WHEN w.capacity = 0 THEN 0.00
        ELSE ROUND((SUM(i.quantity)::NUMERIC / w.capacity::NUMERIC) * 100.00, 2)
    END AS capacity_utilization_percentage,
    COUNT(CASE WHEN i.quantity <= i.reorder_level THEN 1 END) AS products_requiring_reorder
FROM warehouses w
LEFT JOIN inventory i ON w.warehouse_id = i.warehouse_id
LEFT JOIN products p ON i.product_id = p.product_id
WHERE w.is_active = TRUE
GROUP BY w.warehouse_id, w.name, w.location, w.capacity;

CREATE VIEW customer_sales_analytics_view AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.loyalty_points,
    c.status AS customer_status,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    MIN(o.order_date) AS first_order_date,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.00) > 10000.00 THEN 'PLATINUM'
        WHEN COALESCE(SUM(o.total_amount), 0.00) BETWEEN 5000.00 AND 10000.00 THEN 'GOLD'
        WHEN COALESCE(SUM(o.total_amount), 0.00) BETWEEN 1000.00 AND 4999.99 THEN 'SILVER'
        ELSE 'BRONZE'
    END AS calculated_tier,
    (
        SELECT p.category 
        FROM order_items oi
        JOIN products p ON oi.product_id = p.product_id
        JOIN orders ord ON oi.order_id = ord.order_id
        WHERE ord.customer_id = c.customer_id
        GROUP BY p.category
        ORDER BY COUNT(*) DESC, SUM(oi.quantity * oi.unit_price) DESC
        LIMIT 1
    ) AS preferred_category
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status != 'CANCELLED'
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.loyalty_points, c.status;

GRANT ALL PRIVILEGES ON TABLE warehouses TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE warehouse_inventory_status_view TO migration_app_admin;
GRANT ALL PRIVILEGES ON TABLE customer_sales_analytics_view TO migration_app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app_writer;
GRANT SELECT ON TABLE warehouse_inventory_status_view TO migration_app_writer;
GRANT SELECT ON TABLE customer_sales_analytics_view TO migration_app_writer;

GRANT SELECT ON TABLE warehouses TO migration_app_reader;
GRANT SELECT ON TABLE customers TO migration_app_reader;
GRANT SELECT ON TABLE products TO migration_app_reader;
GRANT SELECT ON TABLE inventory TO migration_app_reader;
GRANT SELECT ON TABLE orders TO migration_app_reader;
GRANT SELECT ON TABLE order_items TO migration_app_reader;
GRANT SELECT ON TABLE audit_logs TO migration_app_reader;
GRANT SELECT ON TABLE warehouse_inventory_status_view TO migration_app_reader;
GRANT SELECT ON TABLE customer_sales_analytics_view TO migration_app_reader;

INSERT INTO warehouses (warehouse_id, name, location, capacity, metadata) VALUES 
(1, 'Central Logistics Hub', '123 Industrial Parkway, Sector 4, Chicago, IL', 500000, '{"climate_controlled": true, "security_level": "high", "zones": ["A", "B", "C", "D"]}'::jsonb),
(2, 'East Coast Distribution Center', '456 Maritime Blvd, Newark, NJ', 350000, '{"climate_controlled": false, "security_level": "medium", "zones": ["North", "South"]}'::jsonb),
(3, 'West Coast Fulfillment Depot', '789 Silicon Valley Way, San Jose, CA', 450000, '{"climate_controlled": true, "security_level": "maximum", "zones": ["Alpha", "Beta", "Gamma"]}'::jsonb);

INSERT INTO customers (customer_id, first_name, last_name, email, phone, loyalty_points, status, notes) VALUES
(101, 'Alexander', 'Hamilton', 'alexander.hamilton@treasury.gov', '+1-555-1789', 1500, 'VIP', 'Prefers priority express delivery.'),
(102, 'Elizabeth', 'Schuyler', 'eliza.schuyler@albany.org', '+1-555-1804', 450, 'ACTIVE', 'Interested in premium organic textiles.'),
(103, 'Aaron', 'Burr', 'aaron.burr@senate.gov', '+1-555-1801', 50, 'SUSPENDED', 'Account suspended pending payment verification of order #9823.'),
(104, 'Angelica', 'Schuyler', 'angelica.church@london.co.uk', '+44-20-7946-0192', 2500, 'VIP', 'International shipping expert. Always request custom duties handled in advance.');

INSERT INTO products (product_id, sku, name, description, price, cost, category, weight_kg) VALUES
(1001, 'TECH-LAP-009', 'Quantum Pro 15-Inch Laptop', 'High-performance computing device with quantum processors, 32GB RAM, and 1TB SSD.', 2499.99, 1500.00, 'Electronics', 1.850),
(1002, 'TECH-PHN-012', 'Nexus Prime X Smartphone', 'Bezel-less OLED screen, 108MP camera, and 5G connectivity.', 999.99, 450.00, 'Electronics', 0.195),
(1003, 'HOME-BED-045', 'Luxury Egyptian Cotton Sheet Set', 'King size, 1000 thread count, pure Egyptian cotton bed sheets.', 149.99, 45.00, 'Home & Living', 3.200),
(1004, 'FIT-TRD-088', 'Velocity S3 Foldable Treadmill', 'Smart folding treadmill with a 15-inch interactive touch display and hydraulic soft-drop system.', 1299.00, 750.00, 'Fitness', 85.500),
(1005, 'OFF-CHR-002', 'ErgoComfort Executive Mesh Chair', 'Fully adjustable ergonomic office chair with lumbar support and 4D armrests.', 349.99, 150.00, 'Office Supplies', 18.000);

INSERT INTO inventory (inventory_id, warehouse_id, product_id, quantity, reorder_level, last_restocked) VALUES
(5001, 1, 1001, 150, 20, CURRENT_TIMESTAMP - INTERVAL '5 days'),
(5002, 1, 1002, 300, 50, CURRENT_TIMESTAMP - INTERVAL '3 days'),
(5003, 1, 1003, 75, 15, CURRENT_TIMESTAMP - INTERVAL '12 days'),
(5004, 2, 1002, 200, 40, CURRENT_TIMESTAMP - INTERVAL '2 days'),
(5005, 2, 1004, 25, 5, CURRENT_TIMESTAMP - INTERVAL '15 days'),
(5006, 3, 1001, 80, 15, CURRENT_TIMESTAMP - INTERVAL '1 day'),
(5007, 3, 1005, 120, 25, CURRENT_TIMESTAMP - INTERVAL '8 days');

INSERT INTO orders (order_id, customer_id, order_date, status, total_amount, shipping_address, billing_address) VALUES
(2001, 101, CURRENT_TIMESTAMP - INTERVAL '10 days', 'DELIVERED', 3599.97, '57 Wall Street, New York, NY 10005', '57 Wall Street, New York, NY 10005'),
(2002, 102, CURRENT_TIMESTAMP - INTERVAL '4 days', 'SHIPPED', 1149.98, '12 Albany Mansion Way, Albany, NY 12203', '12 Albany Mansion Way, Albany, NY 12203'),
(2003, 104, CURRENT_TIMESTAMP - INTERVAL '1 day', 'PROCESSING', 5149.95, '10 Park Lane, London, UK W1K 1AA', '10 Park Lane, London, UK W1K 1AA');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount) VALUES
(3001, 2001, 1001, 1, 2499.99, 0.00),
(3002, 2001, 1002, 1, 999.99, 5.00),
(3003, 2001, 1003, 1, 149.99, 10.00),
(3004, 2002, 1002, 1, 999.99, 0.00),
(3005, 2002, 1003, 1, 149.99, 0.00),
(3006, 2003, 1001, 2, 2499.99, 2.50),
(3007, 2003, 1005, 1, 349.99, 0.00);

UPDATE orders o
SET total_amount = COALESCE((
    SELECT SUM(ROUND((oi.quantity::NUMERIC * oi.unit_price) * (1.00 - (oi.discount / 100.00)), 2))
    FROM order_items oi
    WHERE oi.order_id = o.order_id
), 0.00)
WHERE o.order_id IN (2001, 2002, 2003);

ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE warehouses ADD COLUMN contact_email VARCHAR(255);

INSERT INTO audit_logs (log_id, table_name, action, executed_by, executed_at, old_data, new_data) VALUES
(10001, 'orders', 'UPDATE', CURRENT_USER, CURRENT_TIMESTAMP, 
 '{"order_id": 2001, "total_amount": "3599.97"}'::jsonb, 
 '{"order_id": 2001, "total_amount": "3534.97", "status": "DELIVERED"}'::jsonb),
(10002, 'orders', 'UPDATE', CURRENT_USER, CURRENT_TIMESTAMP, 
 '{"order_id": 2002, "total_amount": "1149.98"}'::jsonb, 
 '{"order_id": 2002, "total_amount": "1149.98", "status": "SHIPPED"}'::jsonb);