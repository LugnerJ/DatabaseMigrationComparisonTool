DROP TABLE IF EXISTS monthly_sales_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS customer_feedback;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS suppliers;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id BIGINT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    phone VARCHAR(30),
    fax VARCHAR(30),
    homepage TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGINT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    picture BYTEA,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    supplier_id BIGINT REFERENCES suppliers(supplier_id),
    category_id BIGINT REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(100),
    unit_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0),
    CONSTRAINT chk_units_in_stock CHECK (units_in_stock >= 0),
    CONSTRAINT chk_units_on_order CHECK (units_on_order >= 0),
    CONSTRAINT chk_reorder_level CHECK (reorder_level >= 0)
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    customer_code VARCHAR(15) UNIQUE NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    email VARCHAR(255) UNIQUE NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    phone VARCHAR(30),
    loyalty_points INTEGER DEFAULT 0,
    is_premium BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0)
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id UUID REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via INTEGER,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(255),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    status VARCHAR(50) DEFAULT 'Pending',
    payment_method VARCHAR(50),
    tax_rate NUMERIC(4, 2) DEFAULT 0.08,
    CONSTRAINT chk_freight CHECK (freight >= 0),
    CONSTRAINT chk_shipped_date CHECK (shipped_date IS NULL OR shipped_date >= order_date)
);

CREATE TABLE order_items (
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    discount NUMERIC(4, 3) NOT NULL DEFAULT 0.000,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT chk_item_unit_price CHECK (unit_price >= 0),
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_discount CHECK (discount >= 0.000 AND discount <= 1.000)
);

CREATE TABLE inventory (
    inventory_id BIGINT PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    supplier_id BIGINT REFERENCES suppliers(supplier_id),
    warehouse_location VARCHAR(100) NOT NULL,
    bin_number VARCHAR(50),
    quantity_available INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    last_stock_take TIMESTAMP WITHOUT TIME ZONE,
    is_allocated BOOLEAN DEFAULT FALSE,
    CONSTRAINT chk_quantity_available CHECK (quantity_available >= 0),
    CONSTRAINT chk_quantity_reserved CHECK (quantity_reserved >= 0)
);

CREATE TABLE shipping_details (
    shipping_id BIGINT PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    tracking_number VARCHAR(100) UNIQUE,
    carrier_name VARCHAR(100) NOT NULL,
    shipping_mode VARCHAR(50),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    delivery_status VARCHAR(50) DEFAULT 'In Transit',
    CONSTRAINT chk_shipping_cost CHECK (shipping_cost >= 0)
);

CREATE TABLE customer_feedback (
    feedback_id BIGINT PRIMARY KEY,
    customer_id UUID REFERENCES customers(customer_id),
    product_id BIGINT REFERENCES products(product_id),
    rating INTEGER NOT NULL,
    review_text TEXT,
    sentiment_score NUMERIC(3, 2),
    is_published BOOLEAN DEFAULT TRUE,
    submitted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_rating CHECK (rating >= 1 AND rating <= 5),
    CONSTRAINT chk_sentiment CHECK (sentiment_score >= -1.00 AND sentiment_score <= 1.00)
);

CREATE TABLE audit_logs (
    log_id BIGINT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    row_id VARCHAR(100),
    old_values JSONB,
    new_values JSONB,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE monthly_sales_summary (
    summary_id BIGINT PRIMARY KEY,
    year_month VARCHAR(7) NOT NULL,
    total_orders INTEGER NOT NULL,
    total_revenue NUMERIC(15, 2) NOT NULL,
    average_order_value NUMERIC(12, 2) NOT NULL,
    discount_given NUMERIC(15, 2) NOT NULL,
    premium_customer_share NUMERIC(5, 2) NOT NULL,
    top_product_id BIGINT,
    generated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (category_id, category_name, description) VALUES
(1, 'Electronics', 'Devices, gadgets, and general electronic consumer items including phones, laptops, and tablets'),
(2, 'Apparel', 'Clothing, footwear, and fashion accessories for all ages and genders'),
(3, 'Home & Kitchen', 'Kitchenware, small appliances, furniture, and decorative items for living spaces');

INSERT INTO suppliers (supplier_id, company_name, contact_name, contact_title, address, city, country, is_active) VALUES
(101, 'GlobalTech Industries Ltd', 'Johnathan Davis', 'Chief Procurement Officer', '456 Tech Parkway', 'San Jose', 'USA', TRUE),
(102, 'Vogue Fabrics Inc', 'Elena Rostova', 'Sales Director', '12 Rue de la Mode', 'Paris', 'France', TRUE),
(103, 'ComfortHome Co.', 'Kenji Tanaka', 'Logistics Coordinator', '7-3 Shinjuku', 'Tokyo', 'Japan', TRUE);

INSERT INTO products (product_id, product_name, supplier_id, category_id, quantity_per_unit, unit_price, units_in_stock, units_on_order, reorder_level, product_metadata) VALUES
(1001, 'QuantumX Pro Smartphone', 101, 1, '1 unit per box', (1000.00 * (1.0 - 0.15)), 150, 20, 10, '{"specs": {"ram": "12GB", "storage": "256GB", "color": "Graphite Black"}, "warranty": "24 months"}'::jsonb),
(1002, 'UltraThin 15 Laptop', 101, 1, '1 unit per box', (1500.00 + (1500.00 * 0.05)), 75, 5, 5, '{"specs": {"ram": "16GB", "storage": "512GB", "cpu": "Intel i7"}, "warranty": "12 months"}'::jsonb),
(2001, 'Classic Leather Jacket', 102, 2, 'Individual hanger packaging', (250.00 * 0.90), 200, 0, 15, '{"materials": {"outer": "100% Genuine Leather", "lining": "Polyester"}, "care": "Dry clean only"}'::jsonb),
(3001, 'Ergonomic Office Chair', 103, 3, 'Flat pack, assembly required', (350.00 - 25.50), 120, 10, 8, '{"dimensions": {"height": "120cm", "width": "65cm"}, "weight_limit": "150kg"}'::jsonb);

INSERT INTO customers (customer_id, customer_code, company_name, contact_name, email, address, city, country, loyalty_points, is_premium) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', UPPER(SUBSTRING('GlobalTech' FROM 1 FOR 3) || 'CUST' || LPAD('1', 4, '0')), 'Acme Global Corp', 'Alice Sterling', 'contact@acmeglobal.example.com', '100 Broadway', 'New York', 'USA', (100 + (5 * 20)), TRUE),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', UPPER(SUBSTRING('RetailMax' FROM 1 FOR 3) || 'CUST' || LPAD('2', 4, '0')), 'RetailMax Holdings', 'Bob Vance', 'vance@retailmax.example.com', '99 Industrial Blvd', 'Scranton', 'USA', 50, FALSE),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', UPPER(SUBSTRING('EuroFashion' FROM 1 FOR 3) || 'CUST' || LPAD('3', 4, '0')), 'EuroFashion Boutique', 'Claire Dubois', 'claire@eurofashion.example.com', '45 Champs-Élysées', 'Paris', 'France', (500 - 150), TRUE);

INSERT INTO orders (order_id, customer_id, order_date, required_date, shipped_date, freight, ship_name, ship_address, ship_city, ship_country, status, payment_method, tax_rate) VALUES
(5001, 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '6 days', (15.00 * 1.12), 'Acme Warehouse A', '100 Broadway', 'New York', 'USA', 'Shipped', 'Credit Card', 0.08),
(5002, 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '3 days', NULL, (10.00 * 1.00), 'RetailMax Office', '99 Industrial Blvd', 'Scranton', 'USA', 'Pending', 'Bank Transfer', 0.06);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES
(5001, 1001, 850.00, 2, 0.050),
(5001, 3001, 324.50, 1, 0.000),
(5002, 1002, 1575.00, 1, 0.100);

INSERT INTO shipping_details (shipping_id, order_id, tracking_number, carrier_name, shipping_mode, estimated_delivery, actual_delivery, shipping_cost, delivery_status) VALUES
(9001, 5001, 'TRACK-USPS-992182', 'USPS', 'Express', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '6 days', 16.80, 'Delivered');

INSERT INTO customer_feedback (feedback_id, customer_id, product_id, rating, review_text, sentiment_score, is_published) VALUES
(8001, 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 1001, 5, 'Absolutely spectacular performance. The screen is gorgeous and battery life easily lasts two days.', 0.95, TRUE),
(8002, 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 1002, 4, 'Very fast laptop, but runs a little hot under load.', 0.65, TRUE);

INSERT INTO audit_logs (log_id, table_name, action_type, row_id, old_values, new_values) VALUES
(7001, 'products', 'INSERT', '1001', '{}'::jsonb, '{"product_name": "QuantumX Pro Smartphone", "unit_price": 850.00}'::jsonb),
(7002, 'products', 'INSERT', '1002', '{}'::jsonb, '{"product_name": "UltraThin 15 Laptop", "unit_price": 1575.00}'::jsonb);

UPDATE products
SET unit_price = ROUND(
    CASE
        WHEN units_in_stock < reorder_level THEN unit_price * 1.10
        WHEN units_in_stock > (reorder_level * 5) THEN unit_price * 0.95
        ELSE unit_price
    END + COALESCE((product_metadata->'specs'->>'ram' IS NOT NULL)::int * 50.00, 0.00),
    2
)
WHERE discontinued = FALSE;

INSERT INTO monthly_sales_summary (summary_id, year_month, total_orders, total_revenue, average_order_value, discount_given, premium_customer_share, top_product_id)
WITH OrderRevenue AS (
    SELECT
        o.order_id,
        TO_CHAR(o.order_date, 'YYYY-MM') AS yyyy_mm,
        COALESCE(SUM(oi.unit_price * oi.quantity * (1.000 - oi.discount)), 0.00) AS net_revenue,
        COALESCE(SUM(oi.unit_price * oi.quantity * oi.discount), 0.00) AS discount_amount,
        c.is_premium
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.order_date, c.is_premium
),
MonthlyMetrics AS (
    SELECT
        yyyy_mm,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(net_revenue) AS total_revenue,
        AVG(net_revenue) AS average_order_value,
        SUM(discount_amount) AS discount_given,
        COUNT(DISTINCT CASE WHEN is_premium = TRUE THEN order_id END)::NUMERIC / NULLIF(COUNT(DISTINCT order_id), 0) * 100.00 AS premium_share
    FROM OrderRevenue
    GROUP BY yyyy_mm
),
ProductSales AS (
    SELECT
        TO_CHAR(o.order_date, 'YYYY-MM') AS yyyy_mm,
        oi.product_id,
        SUM(oi.quantity) AS total_qty,
        ROW_NUMBER() OVER (PARTITION BY TO_CHAR(o.order_date, 'YYYY-MM') ORDER BY SUM(oi.quantity) DESC) as rn
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    GROUP BY TO_CHAR(o.order_date, 'YYYY-MM'), oi.product_id
)
SELECT
    1 AS summary_id,
    mm.yyyy_mm,
    mm.total_orders,
    mm.total_revenue,
    mm.average_order_value,
    mm.discount_given,
    mm.premium_share,
    ps.product_id
FROM MonthlyMetrics mm
LEFT JOIN ProductSales ps ON mm.yyyy_mm = ps.yyyy_mm AND ps.rn = 1;

GRANT ALL PRIVILEGES ON TABLE suppliers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE shipping_details TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE customer_feedback TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE monthly_sales_summary TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_details TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_feedback TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE monthly_sales_summary TO migration_readwrite;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_readwrite;

GRANT SELECT ON TABLE suppliers TO migration_readonly;
GRANT SELECT ON TABLE categories TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE inventory TO migration_readonly;
GRANT SELECT ON TABLE shipping_details TO migration_readonly;
GRANT SELECT ON TABLE customer_feedback TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;
GRANT SELECT ON TABLE monthly_sales_summary TO migration_readonly;