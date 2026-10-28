REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT NOT NULL
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(6, 2);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_admin;

GRANT SELECT ON TABLE customers TO migration_analyst;
GRANT SELECT ON TABLE products TO migration_analyst;
GRANT SELECT ON TABLE orders TO migration_analyst;
GRANT SELECT ON TABLE order_items TO migration_analyst;

INSERT INTO customers (first_name, last_name, email, status, middle_name) VALUES
('John', 'Doe', 'john.doe@example.com', 'active', 'William'),
('Jane', 'Smith', 'jane.smith@example.com', 'active', 'Elizabeth'),
('Robert', 'Johnson', 'robert.johnson@example.com', 'inactive', 'Edward'),
('Emily', 'Williams', 'emily.williams@example.com', 'active', 'Marie'),
('Michael', 'Brown', 'michael.brown@example.com', 'active', 'Thomas'),
('Sarah', 'Davis', 'sarah.davis@example.com', 'suspended', 'Louise'),
('David', 'Miller', 'david.miller@example.com', 'active', 'James'),
('James', 'Wilson', 'james.wilson@example.com', 'active', 'Andrew'),
('Linda', 'Moore', 'linda.moore@example.com', 'active', 'Patricia'),
('Elizabeth', 'Taylor', 'elizabeth.taylor@example.com', 'inactive', 'Ann');

INSERT INTO products (name, sku, price, stock_quantity, description, weight_kg) VALUES
('Premium Wireless Headphones', 'HEAD-PREM-001', 199.99, 150, 'High-fidelity over-ear wireless headphones with active noise cancellation.', 0.35),
('Ergonomic Office Chair', 'CHAIR-ERG-002', 349.50, 45, 'Adjustable ergonomic chair with lumbar support and breathable mesh.', 15.40),
('Mechanical Gaming Keyboard', 'KEY-MECH-003', 129.99, 85, 'RGB mechanical keyboard with tactile blue switches.', 1.10),
('Ultra-Wide Monitor 34 Inch', 'MON-WIDE-004', 599.99, 30, '34-inch curved ultra-wide gaming and productivity monitor.', 8.50),
('Portable SSD 1TB', 'SSD-PORT-005', 89.99, 300, 'High-speed external solid-state drive with USB-C connection.', 0.08),
('Smart Fitness Watch', 'WATCH-FIT-006', 149.95, 120, 'Water-resistant fitness tracker with heart rate monitor and GPS.', 0.05),
('USB-C Multiport Hub', 'HUB-USBC-007', 45.00, 250, '8-in-1 USB-C hub with HDMI, ethernet, and card reader.', 0.12),
('Bluetooth Conference Speaker', 'SPK-CONF-008', 79.99, 60, 'Portable speakerphone with omnidirectional microphones.', 0.25),
('Vertical Wireless Mouse', 'MOUS-VERT-009', 59.90, 110, 'Ergonomic vertical mouse to reduce wrist strain.', 0.15),
('Dual Monitor Stand', 'ARM-MON-010', 89.50, 75, 'Fully adjustable dual monitor mount for desks.', 4.20);

INSERT INTO orders (customer_id, order_date, total_amount, status, shipping_address) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '10 days', 329.98, 'completed', '123 Pine St, Seattle, WA 98101'),
(2, CURRENT_TIMESTAMP - INTERVAL '8 days', 349.50, 'completed', '456 Oak Ave, Boston, MA 02108'),
(4, CURRENT_TIMESTAMP - INTERVAL '5 days', 174.99, 'shipped', '789 Maple Rd, Chicago, IL 60601'),
(5, CURRENT_TIMESTAMP - INTERVAL '3 days', 749.98, 'processing', '101 Cedar Blvd, Austin, TX 78701'),
(7, CURRENT_TIMESTAMP - INTERVAL '1 day', 45.00, 'pending', '202 Birch Ln, Denver, CO 80202');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 199.99, 0.00),
(1, 3, 1, 129.99, 10.00),
(2, 2, 1, 349.50, 0.00),
(3, 5, 1, 89.99, 5.00),
(3, 10, 1, 89.50, 0.00),
(4, 4, 1, 599.99, 0.00),
(4, 6, 1, 149.95, 0.00),
(5, 7, 1, 45.00, 0.00);

UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM((oi.quantity * oi.unit_price) * (1.0 - (oi.discount / 100.0))), 0)
    FROM order_items oi
    WHERE oi.order_id = o.id
)
WHERE o.id IN (SELECT id FROM orders);

INSERT INTO audit_logs (table_name, action_type, performed_by, old_values, new_values) VALUES
('customers', 'INSERT_MIGRATION', 'migration_admin', NULL, 'Inserted 10 customer records during initial schema setup and database initialization'),
('products', 'INSERT_MIGRATION', 'migration_admin', NULL, 'Inserted 10 primary catalog items spanning audio, office furniture, input peripherals, and computer components'),
('orders', 'INSERT_MIGRATION', 'migration_admin', NULL, 'Initialized historical records for customer orders and updated calculated sums based on order item discounts'),
('order_items', 'INSERT_MIGRATION', 'migration_admin', NULL, 'Mapped line items to existing system orders, linking valid FK constraints for consistency tests');

SELECT 
    c.id AS customer_identity,
    UPPER(CONCAT(c.last_name, ', ', c.first_name, ' ', COALESCE(c.middle_name, ''))) AS formatted_full_name,
    c.email AS contact_address,
    o.id AS purchase_order_number,
    TO_CHAR(o.order_date, 'YYYY-MM-DD HH24:MI:SS') AS local_order_timestamp,
    o.status AS delivery_pipeline_status,
    p.name AS catalog_item_name,
    oi.quantity AS ordered_units_count,
    oi.unit_price AS single_unit_catalog_price,
    oi.discount AS applied_percentage_discount,
    ROUND((oi.quantity * oi.unit_price)::numeric, 2) AS gross_calculation,
    ROUND(((oi.quantity * oi.unit_price) * (1.0 - (oi.discount / 100.0)))::numeric, 2) AS net_discounted_calculation,
    (
        CASE 
            WHEN o.status = 'completed' THEN 'Transaction Fully Processed and Dispatched'
            WHEN o.status = 'shipped' THEN 'In Transit via Logistics Partner'
            WHEN o.status = 'processing' THEN 'Awaiting Fulfillment Center Picking'
            ELSE 'Pending Account Verification and Clearance'
        END
    ) AS analytical_status_evaluation,
    (
        SELECT COUNT(*) 
        FROM orders sub_o 
        WHERE sub_o.customer_id = c.id
    ) AS total_orders_submitted_by_buyer
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN products p ON oi.product_id = p.id
WHERE c.status != 'suspended'
ORDER BY o.order_date DESC, oi.id ASC;

UPDATE products
SET stock_quantity = stock_quantity - CASE 
    WHEN stock_quantity > 200 THEN 20
    WHEN stock_quantity BETWEEN 100 AND 200 THEN 10
    WHEN stock_quantity BETWEEN 50 AND 99 THEN 5
    ELSE 1
END
WHERE id IN (
    SELECT DISTINCT product_id 
    FROM order_items oi
    INNER JOIN orders o ON oi.order_id = o.id
    WHERE o.status IN ('completed', 'shipped')
);