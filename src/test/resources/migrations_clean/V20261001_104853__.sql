DROP VIEW IF EXISTS active_orders_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_category_name UNIQUE (name)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(50) NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_product_sku UNIQUE (sku),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    warehouse_location VARCHAR(100) NOT NULL,
    last_stocked TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_inventory_product UNIQUE (product_id),
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    loyalty_points INT NOT NULL DEFAULT 0,
    metadata JSONB,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_customer_email UNIQUE (email)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE
);

ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE orders ADD COLUMN estimated_delivery TIMESTAMP;

CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_inventory_product ON inventory (product_id);
CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_order_items_order ON order_items (order_id);

CREATE VIEW active_orders_summary AS
SELECT 
    o.order_id AS tracking_identifier,
    UPPER(CONCAT(c.last_name, ', ', c.first_name)) AS customer_full_name,
    c.email AS customer_contact_email,
    o.order_date AS transaction_timestamp,
    o.status AS current_fulfillment_status,
    COUNT(oi.order_item_id) AS distinct_items_count,
    SUM(oi.quantity) AS total_physical_items,
    SUM(oi.quantity * oi.unit_price) AS gross_transaction_value,
    SUM(oi.quantity * oi.unit_price * (oi.discount / 100.0)) AS total_promotional_discount,
    SUM(oi.quantity * oi.unit_price) - SUM(oi.quantity * oi.unit_price * (oi.discount / 100.0)) AS net_transaction_value,
    CASE 
        WHEN SUM(oi.quantity * oi.unit_price) > 500.00 THEN 'Premium Tier Transaction'
        WHEN SUM(oi.quantity * oi.unit_price) BETWEEN 100.00 AND 500.00 THEN 'Standard Tier Transaction'
        ELSE 'Value Tier Transaction'
    END AS transaction_classification,
    CASE
        WHEN o.status = 'Pending' AND o.order_date < CURRENT_TIMESTAMP - INTERVAL '2 days' THEN 'CRITICAL_DELAY'
        WHEN o.status = 'Pending' THEN 'AWAITING_FULFILLMENT'
        WHEN o.status = 'Shipped' THEN 'IN_TRANSIT'
        ELSE 'COMPLETED_OR_CANCELLED'
    END AS operational_priority_flag
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, c.last_name, c.first_name, c.email, o.order_date, o.status;

INSERT INTO categories (name, description) VALUES
('Electronics', 'High-end consumer electronics and personal computing devices'),
('Home Appliances', 'Kitchen tools, climate control, and cleaning appliances'),
('Apparel & Fashion', 'Designer clothing, footwear, and activewear'),
('Books & Stationery', 'Physical books, digital journals, and office supplies'),
('Fitness & Outdoors', 'Gym equipment, camping gear, and athletic accessories');

INSERT INTO products (category_id, sku, name, description, price, is_active, internal_notes) VALUES
(1, 'ELEC-LAP-098', 'Quantum Laptop Pro', '16-inch high performance development laptop', 1899.99, TRUE, 'Verify chip inventory before assembly'),
(1, 'ELEC-PHN-456', 'AeroPhone 15X', 'Next generation 5G smartphone with advanced optics', 999.99, TRUE, 'High margin item, prioritize marketing'),
(2, 'HOME-VAC-112', 'Cyclone Vacuum Cleaner', 'Robotic automated vacuum with multi-surface mapping', 450.00, TRUE, 'Drop-ship option available'),
(3, 'APPR-JCK-771', 'All-Weather Windbreaker', 'Waterproof outdoor athletic shell jacket', 125.50, TRUE, 'Seasonal stock adjustment required'),
(4, 'BOOK-SQL-001', 'Mastering PostgreSQL 16', 'Comprehensive guide to advanced relational database architecture', 59.99, TRUE, 'Educational tax exemption may apply');

INSERT INTO inventory (product_id, quantity, warehouse_location) VALUES
(1, 150, 'Warehouse A - Aisle 4 - Shelf 2'),
(2, 430, 'Warehouse A - Aisle 2 - Shelf 1'),
(3, 85, 'Warehouse B - Aisle 9 - Shelf 5'),
(4, 300, 'Warehouse C - Aisle 1 - Shelf 3'),
(5, 1200, 'Warehouse B - Aisle 12 - Shelf 1');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, metadata) VALUES
('Alexander', 'Hamilton', 'ahamilton@treasury.gov', '+15550192834', 1250, '{"preferred_payment": "Credit", "onboarded_via": "web"}'),
('Elizabeth', 'Schuyler', 'eschuyler@manor.org', '+15550198822', 4500, '{"preferred_payment": "ApplePay", "onboarded_via": "mobile_app"}'),
('Aaron', 'Burr', 'aburr@senate.gov', '+15550143322', 150, '{"preferred_payment": "Debit", "onboarded_via": "referral"}'),
('Marie', 'Lafayette', 'mlafayette@republic.fr', NULL, 890, '{"preferred_payment": "WireTransfer", "onboarded_via": "web"}');

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_address) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '3 days', 'Pending', 2025.49, '111 Wall St, New York, NY 10005'),
(2, CURRENT_TIMESTAMP - INTERVAL '1 day', 'Shipped', 1125.49, '456 Hudson St, Albany, NY 12201'),
(3, CURRENT_TIMESTAMP, 'Pending', 59.99, '789 Cherry Ln, Princeton, NJ 08540');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 1899.99, 5.00),
(1, 4, 1, 125.50, 0.00),
(2, 2, 1, 999.99, 10.00),
(2, 4, 1, 125.50, 0.00),
(3, 5, 1, 59.99, 0.00);

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;