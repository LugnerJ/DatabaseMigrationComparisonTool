DROP VIEW IF EXISTS sales_summary_by_customer;

DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS reporting_user;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    risk_score NUMERIC(5, 2) DEFAULT 0.0,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    notes TEXT,
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0),
    CONSTRAINT chk_risk_score CHECK (risk_score >= 0.0 AND risk_score <= 100.0)
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(6, 2) DEFAULT 0.0,
    width_cm NUMERIC(6, 2) DEFAULT 0.0,
    height_cm NUMERIC(6, 2) DEFAULT 0.0,
    depth_cm NUMERIC(6, 2) DEFAULT 0.0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_positive_price CHECK (price >= 0.0),
    CONSTRAINT chk_positive_cost CHECK (cost >= 0.0),
    CONSTRAINT chk_stock_non_negative CHECK (quantity_in_stock >= 0)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address VARCHAR(500) NOT NULL,
    billing_address VARCHAR(500) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    promo_code VARCHAR(50),
    estimated_delivery DATE,
    actual_delivery DATE,
    payment_method VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE,
    CONSTRAINT chk_total_amount CHECK (total_amount >= 0.0),
    CONSTRAINT chk_status_values CHECK (order_status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'))
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(10, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.00,
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0.0)
);

CREATE TABLE inventory_logs (
    log_id UUID PRIMARY KEY,
    product_id UUID NOT NULL,
    change_amount INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    operator_name VARCHAR(500),
    previous_stock INTEGER,
    new_stock INTEGER,
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE
);

CREATE TABLE shipping_details (
    shipping_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    shipping_status VARCHAR(50) DEFAULT 'Label Created',
    shipped_date TIMESTAMP WITH TIME ZONE,
    delivery_date TIMESTAMP WITH TIME ZONE,
    package_weight NUMERIC(6, 2),
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN barcode VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INTEGER DEFAULT 12;

INSERT INTO customers (
    customer_id, 
    first_name, 
    last_name, 
    email, 
    phone_number, 
    date_of_birth, 
    loyalty_points, 
    risk_score, 
    account_balance, 
    notes
) VALUES (
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d',
    'Alexander',
    'Hamilton',
    'alexander.hamilton.test' || CAST(FLOOR(RANDOM() * 100000) AS VARCHAR) || '@domain.org',
    '+1-555-' || CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR) || '-' || CAST(FLOOR(1000 + RANDOM() * 9000) AS VARCHAR),
    '1755-01-11'::DATE,
    ROUND(EXP(4.5) * 1.5)::INTEGER,
    LEAST(GREATEST(ROUND((RANDOM() * 50.0 + 10.0)::NUMERIC, 2), 0.0), 100.0),
    ROUND((RANDOM() * 10000.0 - 2000.0)::NUMERIC, 2),
    'Founding father of the financial system. Risk score generated using mathematical growth of exponent logs: ' || TO_CHAR(LN(100.0), 'FM999.9999')
);

INSERT INTO customers (
    customer_id, 
    first_name, 
    last_name, 
    email, 
    phone_number, 
    date_of_birth, 
    loyalty_points, 
    risk_score, 
    account_balance, 
    notes
) VALUES (
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e',
    'Elizabeth',
    'Schuyler',
    'elizabeth.schuyler.test' || CAST(FLOOR(RANDOM() * 100000) AS VARCHAR) || '@domain.org',
    '+1-555-' || CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR) || '-' || CAST(FLOOR(1000 + RANDOM() * 9000) AS VARCHAR),
    '1757-08-09'::DATE,
    ROUND(EXP(5.0) * 1.2)::INTEGER,
    LEAST(GREATEST(ROUND((RANDOM() * 20.0 + 5.0)::NUMERIC, 2), 0.0), 100.0),
    ROUND((RANDOM() * 15000.0 + 5000.0)::NUMERIC, 2),
    'Philanthropist and co-founder. Account projection calculated as: ' || CASE WHEN RANDOM() > 0.5 THEN 'OPTIMISTIC_GROWTH' ELSE 'STABLE_GROWTH' END
);

INSERT INTO products (
    product_id, 
    sku, 
    product_name, 
    product_description, 
    price, 
    cost, 
    quantity_in_stock, 
    reorder_level, 
    weight_kg, 
    width_cm, 
    height_cm, 
    depth_cm
) VALUES (
    'f1a2b3c4-d5e6-7a8b-9c0d-1e2f3a4b5c6d',
    'PROD-LAPTOP-X9',
    'Quantum Laptop X9 Pro',
    'High-end developer machine equipped with ' || (2 * 16) || 'GB unified memory, high-speed system interconnect, and a sequential write threshold exceeding ' || (2000 * 3.5) || ' MB/s.',
    ROUND((1500.00 + RANDOM() * 500.00)::NUMERIC, 2),
    ROUND((750.00 + RANDOM() * 250.00)::NUMERIC, 2),
    (50 + FLOOR(RANDOM() * 100))::INTEGER,
    15,
    2.15,
    35.80,
    24.50,
    1.65
);

INSERT INTO products (
    product_id, 
    sku, 
    product_name, 
    product_description, 
    price, 
    cost, 
    quantity_in_stock, 
    reorder_level, 
    weight_kg, 
    width_cm, 
    height_cm, 
    depth_cm
) VALUES (
    'e2f3a4b5-c6d7-8e9f-0a1b-2c3d4e5f6a7b',
    'PROD-PHONE-Y2',
    'Bio-Optic Phone Y2',
    'Mobile communication system with advanced spectrum analysis, dual-lens holographic camera, and integrated sensor nodes. Manufactured with recycled components.',
    ROUND((800.00 + RANDOM() * 200.00)::NUMERIC, 2),
    ROUND((350.00 + RANDOM() * 100.00)::NUMERIC, 2),
    (120 + FLOOR(RANDOM() * 200))::INTEGER,
    25,
    0.19,
    16.20,
    7.80,
    0.75
);

INSERT INTO orders (
    order_id, 
    customer_id, 
    order_date, 
    shipping_address, 
    billing_address, 
    order_status, 
    total_amount, 
    tax_amount, 
    discount_amount, 
    promo_code, 
    estimated_delivery
) VALUES (
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f',
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d',
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    '123 Liberty Street, Financial District, New York, NY 10006',
    '123 Liberty Street, Financial District, New York, NY 10006',
    'Delivered',
    2150.00,
    ROUND((2150.00 * 0.08875)::NUMERIC, 2),
    150.00,
    'FIRSTEDITION',
    (CURRENT_TIMESTAMP - INTERVAL '5 days')::DATE
);

INSERT INTO order_items (
    order_item_id, 
    order_id, 
    product_id, 
    quantity, 
    unit_price, 
    discount, 
    tax_rate
) VALUES (
    'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a',
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f',
    'f1a2b3c4-d5e6-7a8b-9c0d-1e2f3a4b5c6d',
    1,
    1800.00,
    100.00,
    0.0887
);

INSERT INTO order_items (
    order_item_id, 
    order_id, 
    product_id, 
    quantity, 
    unit_price, 
    discount, 
    tax_rate
) VALUES (
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b',
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f',
    'e2f3a4b5-c6d7-8e9f-0a1b-2c3d4e5f6a7b',
    1,
    500.00,
    50.00,
    0.0887
);

INSERT INTO inventory_logs (
    log_id, 
    product_id, 
    change_amount, 
    reason, 
    logged_at, 
    operator_name, 
    previous_stock, 
    new_stock
) VALUES (
    '11223344-5566-7788-9900-aabbccddeeff',
    'f1a2b3c4-d5e6-7a8b-9c0d-1e2f3a4b5c6d',
    -1,
    'Order fulfillment ID: c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f',
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    'System automated inventory manager ' || VERSION(),
    100,
    99
);

INSERT INTO shipping_details (
    shipping_id, 
    order_id, 
    carrier_name, 
    tracking_number, 
    shipping_cost, 
    shipping_status, 
    shipped_date, 
    delivery_date, 
    package_weight
) VALUES (
    '99887766-5544-3322-1100-fedcba987654',
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f',
    'Federal Express Priority Service',
    'TRK-' || UPPER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 12)),
    ROUND((15.50 + RANDOM() * 30.00)::NUMERIC, 2),
    'Delivered',
    CURRENT_TIMESTAMP - INTERVAL '9 days',
    CURRENT_TIMESTAMP - INTERVAL '6 days',
    2.34
);

CREATE VIEW sales_summary_by_customer AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS gross_spend,
    COALESCE(SUM(o.discount_amount), 0.00) AS total_discounts,
    COALESCE(SUM(o.total_amount - o.discount_amount), 0.00) AS net_spend,
    ROUND(COALESCE(AVG(o.total_amount), 0.00), 2) AS average_order_value,
    COALESCE(MAX(o.order_date), '1970-01-01'::TIMESTAMP WITH TIME ZONE) AS last_purchase_date,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 5000.00 THEN 'Platinum tier account'
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 1500.00 THEN 'Gold tier account'
        ELSE 'Standard tier account'
    END AS customer_tier,
    (c.account_balance * 0.05) - (c.risk_score * 0.1) AS financial_health_index
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.account_balance, c.risk_score;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT ON sales_summary_by_customer TO reporting_user;