DROP VIEW IF EXISTS sales_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS web_users;

DROP USER IF EXISTS billing_app;
DROP USER IF EXISTS analytics_user;

CREATE USER billing_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE web_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_username_length CHECK (char_length(username) >= 4),
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%'),
    CONSTRAINT chk_status_value CHECK (status IN ('pending', 'active', 'suspended', 'deleted'))
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES web_users(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(50),
    dob DATE,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    metadata JSON DEFAULT '{}'::json NOT NULL,
    CONSTRAINT chk_loyalty_points_nonnegative CHECK (loyalty_points >= 0),
    CONSTRAINT chk_dob_past CHECK (dob IS NULL OR dob < CURRENT_DATE)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock INTEGER DEFAULT 0 NOT NULL,
    category VARCHAR(150) NOT NULL,
    tags TEXT[] DEFAULT ARRAY[]::TEXT[] NOT NULL,
    attributes JSON DEFAULT '{}'::json NOT NULL,
    CONSTRAINT chk_price_positive CHECK (price > 0.00),
    CONSTRAINT chk_stock_nonnegative CHECK (stock >= 0),
    CONSTRAINT chk_sku_format CHECK (sku ~ '^[A-Z0-9\-]+$')
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(50) DEFAULT 'created' NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_address TEXT NOT NULL,
    CONSTRAINT chk_order_status CHECK (status IN ('created', 'processing', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT chk_total_nonnegative CHECK (total_amount >= 0.00),
    CONSTRAINT chk_tax_nonnegative CHECK (tax_amount >= 0.00)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_quantity_positive CHECK (quantity > 0),
    CONSTRAINT chk_unit_price_positive CHECK (unit_price > 0.00),
    CONSTRAINT chk_discount_range CHECK (discount >= 0.00 AND discount <= 100.00),
    CONSTRAINT chk_line_total_calc CHECK (line_total >= 0.00)
);

CREATE TABLE user_sessions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES web_users(id),
    token VARCHAR(255) NOT NULL UNIQUE,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    user_agent TEXT,
    CONSTRAINT chk_expiry_future CHECK (expires_at > CURRENT_TIMESTAMP)
);

ALTER TABLE customers ADD COLUMN nickname VARCHAR(100);
ALTER TABLE products ADD COLUMN discount_eligible BOOLEAN DEFAULT TRUE NOT NULL;

INSERT INTO web_users (username, password_hash, email, status) VALUES
('alice_dev', 'hash_alice_123', 'alice@example.com', 'active'),
('bob_mgr', 'hash_bob_456', 'bob@example.com', 'active'),
('charlie_guest', 'hash_charlie_789', 'charlie@example.com', 'pending'),
('david_shopper', 'hash_david_abc', 'david@example.com', 'active'),
('emma_admin', 'hash_emma_xyz', 'emma@example.com', 'active');

INSERT INTO customers (user_id, first_name, last_name, phone, dob, loyalty_points, metadata, nickname) VALUES
(1, 'Alice', 'Smith', '+15550100', '1990-05-15', 120, '{"preferred_channel": "email", "tier": "gold"}', 'Ally'),
(2, 'Bob', 'Jones', '+15550200', '1985-11-23', 450, '{"preferred_channel": "sms", "tier": "platinum"}', 'Bobby'),
(4, 'David', 'Miller', '+15550400', '1995-02-10', 15, '{"preferred_channel": "email", "tier": "bronze"}', 'Dave');

INSERT INTO products (sku, name, description, price, stock, category, tags, attributes, discount_eligible) VALUES
('PROD-TECH-001', 'Quantum Laptop Pro', 'High-performance laptop with neural processor.', 1499.99, 50, 'Electronics', ARRAY['laptop', 'tech', 'pro'], '{"color": "space_grey", "ram": "32GB", "warranty": "2 years"}', TRUE),
('PROD-TECH-002', 'Supercharge Wireless Mouse', 'Ergonomic wireless mouse with fast charging.', 79.99, 150, 'Electronics', ARRAY['mouse', 'wireless', 'accessory'], '{"color": "matte_black", "battery": "rechargeable"}', TRUE),
('PROD-OFF-001', 'Ergonomic Mesh Chair', 'Fully adjustable ergonomic office chair.', 299.99, 20, 'Furniture', ARRAY['chair', 'office', 'ergonomic'], '{"color": "black", "max_weight_lbs": 300}', FALSE),
('PROD-OFF-002', 'Bamboo Standing Desk', 'Electric height-adjustable standing desk.', 449.99, 15, 'Furniture', ARRAY['desk', 'standing', 'bamboo'], '{"width_inches": 55, "preset_profiles": 4}', TRUE),
('PROD-FIT-001', 'Smart Fitness Watch X', 'Water-resistant fitness tracker with GPS.', 199.99, 80, 'Fitness', ARRAY['watch', 'tracker', 'fitness'], '{"color": "aqua", "water_resistance": "50m"}', TRUE);

INSERT INTO orders (customer_id, order_date, status, total_amount, tax_amount, shipping_address) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '10 days', 'delivered', 1579.98, 119.99, '123 Tech Lane, Silicon Valley, CA 94025'),
(2, CURRENT_TIMESTAMP - INTERVAL '5 days', 'shipped', 379.98, 28.50, '456 Management Ave, Seattle, WA 98101'),
(1, CURRENT_TIMESTAMP - INTERVAL '2 days', 'processing', 199.99, 15.00, '123 Tech Lane, Silicon Valley, CA 94025');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, line_total) VALUES
(1, 1, 1, 1499.99, 0.00, 1499.99),
(1, 2, 1, 79.99, 0.00, 79.99),
(2, 2, 1, 79.99, 0.00, 79.99),
(2, 3, 1, 299.99, 0.00, 299.99),
(3, 5, 1, 199.99, 0.00, 199.99);

CREATE VIEW sales_summary AS
WITH base_metrics AS (
    SELECT 
        o.id AS order_id,
        o.order_date,
        o.status AS order_status,
        c.id AS customer_id,
        c.first_name || ' ' || c.last_name AS customer_fullname,
        c.loyalty_points,
        COALESCE((c.metadata->>'tier'), 'standard') AS customer_tier,
        p.id AS product_id,
        p.name AS product_name,
        p.category AS product_category,
        oi.quantity,
        oi.unit_price,
        oi.discount,
        oi.line_total,
        SUM(oi.line_total) OVER(PARTITION BY o.id) AS calculated_order_total,
        AVG(oi.line_total) OVER(PARTITION BY p.category) AS avg_category_line_total
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.id
    JOIN customers c ON o.customer_id = c.id
    JOIN products p ON oi.product_id = p.id
),
ranked_sales AS (
    SELECT 
        bm.*,
        DENSE_RANK() OVER(PARTITION BY bm.product_category ORDER BY bm.line_total DESC) AS product_sales_rank_in_category,
        ROW_NUMBER() OVER(PARTITION BY bm.customer_id ORDER BY bm.order_date DESC) AS customer_order_sequence
    FROM base_metrics bm
)
SELECT 
    rs.order_id,
    rs.order_date,
    rs.order_status,
    rs.customer_id,
    rs.customer_fullname,
    rs.customer_tier,
    rs.product_id,
    rs.product_name,
    rs.product_category,
    rs.quantity,
    rs.unit_price,
    rs.discount,
    rs.line_total,
    rs.calculated_order_total,
    rs.avg_category_line_total,
    rs.product_sales_rank_in_category,
    rs.customer_order_sequence,
    CASE 
        WHEN rs.discount > 20.00 THEN 'Aggressive Promotion'
        WHEN rs.discount > 10.00 THEN 'Moderate Promotion'
        WHEN rs.discount > 0.00 THEN 'Minor Promotion'
        ELSE 'Full Price'
    END AS promotion_tier,
    ROUND(((rs.line_total - (rs.quantity * rs.unit_price * (1.00 - rs.discount / 100.00))) * 100.00)::numeric, 4) AS variance_calculation,
    CASE 
        WHEN rs.loyalty_points > 400 THEN 'VIP-High'
        WHEN rs.loyalty_points > 100 THEN 'VIP-Medium'
        ELSE 'Regular'
    END AS customer_worth_segment
FROM ranked_sales rs;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE web_users TO billing_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO billing_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO billing_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO billing_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO billing_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_sessions TO billing_app;

GRANT SELECT ON TABLE sales_summary TO analytics_user;
GRANT SELECT ON TABLE products TO analytics_user;
GRANT SELECT ON TABLE customers TO analytics_user;

GRANT USAGE, SELECT ON SEQUENCE web_users_id_seq TO billing_app;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO billing_app;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO billing_app;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO billing_app;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO billing_app;
GRANT USAGE, SELECT ON SEQUENCE user_sessions_id_seq TO billing_app;