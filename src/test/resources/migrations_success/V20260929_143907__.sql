DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS system_settings;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    account_balance NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    risk_profile_score DOUBLE PRECISION DEFAULT 0.5 NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb,
    CONSTRAINT chk_email_format CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_risk_score CHECK (risk_profile_score >= 0.0 AND risk_profile_score <= 1.0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 4) NOT NULL,
    compare_at_price NUMERIC(12, 4),
    cost_of_goods NUMERIC(12, 4) NOT NULL,
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    is_taxable BOOLEAN DEFAULT TRUE NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL,
    dimensions_json JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0.0000),
    CONSTRAINT chk_cost_of_goods CHECK (cost_of_goods >= 0.0000),
    CONSTRAINT chk_quantity CHECK (quantity_in_stock >= 0),
    CONSTRAINT chk_reorder CHECK (reorder_level >= 0)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_reference VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'Unpaid' NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'Unfulfilled' NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    shipping_cost NUMERIC(10, 4) DEFAULT 0.0000 NOT NULL,
    tax_rate NUMERIC(6, 4) DEFAULT 0.0000 NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    notes TEXT,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT chk_order_status CHECK (order_status IN ('Pending', 'Processing', 'Completed', 'Cancelled', 'Refunded')),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('Unpaid', 'Partially_Paid', 'Paid', 'Refunded')),
    CONSTRAINT chk_fulfillment_status CHECK (fulfillment_status IN ('Unfulfilled', 'Partially_Shipped', 'Shipped', 'Returned')),
    CONSTRAINT chk_amounts CHECK (shipping_cost >= 0.0000 AND discount_amount >= 0.0000 AND total_amount >= 0.0000)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price_at_sale NUMERIC(12, 4) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    subtotal_amount NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_sale_price CHECK (unit_price_at_sale >= 0.0000),
    CONSTRAINT chk_discount_pct CHECK (discount_percentage >= 0.00 AND discount_percentage <= 100.00)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_state JSONB,
    new_state JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ip_address VARCHAR(45),
    client_application VARCHAR(255),
    CONSTRAINT chk_operation CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

CREATE TABLE system_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(150) UNIQUE NOT NULL,
    setting_value TEXT NOT NULL,
    description TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE NOT NULL,
    last_updated_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_currency VARCHAR(10) DEFAULT 'USD' NOT NULL;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, account_balance, risk_profile_score, metadata)
SELECT 
    'CustFirst_' || s.idx AS first_name,
    'CustLast_' || s.idx AS last_name,
    'customer_' || s.idx || '@migration-test-platform.com' AS email,
    '+1-555-' || LPAD(s.idx::text, 4, '0') AS phone_number,
    CAST('1970-01-01'::date + (s.idx * INTERVAL '3 days') AS DATE) AS date_of_birth,
    ROUND(CAST((s.idx * 153.25) % 10000 AS NUMERIC), 4) AS account_balance,
    CAST(ROUND(CAST((s.idx * 0.009) - FLOOR(s.idx * 0.009) AS NUMERIC), 4) AS DOUBLE PRECISION) AS risk_profile_score,
    ('{"registration_source": "migration_script", "step_index": ' || s.idx || ', "preferences": {"marketing_opt_in": ' || CASE WHEN s.idx % 3 = 0 THEN 'true' ELSE 'false' END || ', "preferred_language": "en-US"}}')::jsonb AS metadata
FROM generate_series(1, 100) AS s(idx);

INSERT INTO products (product_sku, product_name, product_description, unit_price, compare_at_price, cost_of_goods, quantity_in_stock, reorder_level, is_taxable, weight_kg, dimensions_json)
SELECT 
    'SKU-' || LPAD(s.idx::text, 6, '0') AS product_sku,
    'Enterprise Product Alpha-' || s.idx AS product_name,
    'High quality industrial product version ' || s.idx || ' with advanced specifications for corporate use.' AS product_description,
    ROUND(CAST(10.50 + (s.idx * 7.75) AS NUMERIC), 4) AS unit_price,
    ROUND(CAST(15.00 + (s.idx * 9.50) AS NUMERIC), 4) AS compare_at_price,
    ROUND(CAST(5.25 + (s.idx * 3.10) AS NUMERIC), 4) AS cost_of_goods,
    (s.idx * 23) % 500 + 15 AS quantity_in_stock,
    (s.idx * 5) % 50 + 5 AS reorder_level,
    CASE WHEN s.idx % 5 = 0 THEN FALSE ELSE TRUE END AS is_taxable,
    ROUND(CAST(0.150 * s.idx AS NUMERIC), 3) AS weight_kg,
    ('{"dimensions": {"width_cm": ' || (s.idx * 1.5) || ', "height_cm": ' || (s.idx * 2.3) || ', "depth_cm": ' || (s.idx * 0.8) || '}}')::jsonb AS dimensions_json
FROM generate_series(1, 50) AS s(idx);

INSERT INTO orders (customer_id, order_reference, order_status, payment_status, fulfillment_status, order_date, required_date, shipping_address_line1, shipping_city, shipping_postal_code, shipping_country, shipping_cost, tax_rate, discount_amount, total_amount, notes)
SELECT 
    c.customer_id,
    'REF-' || UPPER(SUBSTRING(MD5(c.customer_id::text || s.idx::text) FROM 1 FOR 12)) AS order_reference,
    CASE (s.idx % 5) 
        WHEN 0 THEN 'Pending'::varchar 
        WHEN 1 THEN 'Processing'::varchar 
        WHEN 2 THEN 'Completed'::varchar 
        WHEN 3 THEN 'Cancelled'::varchar 
        ELSE 'Refunded'::varchar 
    END AS order_status,
    CASE (s.idx % 4) 
        WHEN 0 THEN 'Unpaid'::varchar 
        WHEN 1 THEN 'Partially_Paid'::varchar 
        WHEN 2 THEN 'Paid'::varchar 
        ELSE 'Refunded'::varchar 
    END AS payment_status,
    CASE (s.idx % 4) 
        WHEN 0 THEN 'Unfulfilled'::varchar 
        WHEN 1 THEN 'Partially_Shipped'::varchar 
        WHEN 2 THEN 'Shipped'::varchar 
        ELSE 'Returned'::varchar 
    END AS fulfillment_status,
    CURRENT_TIMESTAMP - (s.idx * INTERVAL '6 hours') AS order_date,
    CURRENT_TIMESTAMP + (s.idx * INTERVAL '2 days') AS required_date,
    s.idx || ' Main Street, Suite ' || (s.idx * 10) AS shipping_address_line1,
    'Metropolis' AS shipping_city,
    LPAD((s.idx * 101)::text, 5, '0') AS shipping_postal_code,
    'United States' AS shipping_country,
    ROUND(CAST(5.00 + (s.idx * 1.25) AS NUMERIC), 4) AS shipping_cost,
    0.0825 AS tax_rate,
    ROUND(CAST((s.idx * 2.50) AS NUMERIC), 4) AS discount_amount,
    0.0000 AS total_amount,
    'Order processed via automated database migration pipeline. Index: ' || s.idx AS notes
FROM customers c
CROSS JOIN generate_series(1, 2) AS s(idx)
WHERE c.customer_id <= 30;

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_sale, discount_percentage, tax_amount, subtotal_amount)
SELECT 
    o.order_id,
    p.product_id,
    (o.order_id % 5) + 1 AS quantity,
    p.unit_price AS unit_price_at_sale,
    CAST((o.order_id % 3) * 5.00 AS NUMERIC) AS discount_percentage,
    ROUND(CAST(((o.order_id % 5 + 1) * p.unit_price * 0.0825) AS NUMERIC), 4) AS tax_amount,
    ROUND(CAST(((o.order_id % 5 + 1) * p.unit_price * (1.00 - ((o.order_id % 3) * 5.00 / 100.00))) AS NUMERIC), 4) AS subtotal_amount
FROM orders o
JOIN products p ON p.product_id = ((o.order_id * 3) % 50) + 1;

UPDATE orders o
SET total_amount = COALESCE(
    (
        SELECT SUM(oi.subtotal_amount + oi.tax_amount)
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.0000
) + o.shipping_cost - o.discount_amount;

INSERT INTO system_settings (setting_key, setting_value, description, is_encrypted) VALUES 
('auth.session_timeout_seconds', '3600', 'Determines the idle timeout period for active user sessions in seconds.', false),
('billing.tax_rate_default', '0.0825', 'Default tax rate applied to physical goods transactions.', false),
('shipping.flat_rate_usd', '12.5000', 'Standard flat-rate shipping charge applied across domestic shipments.', false),
('security.api_key_hash', 'e5e70f63b4b8a218206d91f24d4e6500', 'Secure MD5 hashed production integration credential.', true),
('system.maintenance_mode', 'false', 'Flag signaling whether the core web platform is suspended for database system maintenance.', false);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_state, new_state, client_application)
SELECT 
    'customers' AS table_name,
    'INSERT' AS operation_type,
    c.customer_id AS record_id,
    NULL::jsonb AS old_state,
    ('{"customer_id": ' || c.customer_id || ', "email": "' || c.email || '"}')::jsonb AS new_state,
    'DB_MIGRATION_RUNNER' AS client_application
FROM customers c
WHERE c.customer_id <= 10;

DROP INDEX IF EXISTS idx_customers_active_balance;
DROP INDEX IF EXISTS idx_orders_customer_date;
DROP INDEX IF EXISTS idx_order_items_product_lookup;
DROP INDEX IF EXISTS idx_products_sku_price;
DROP INDEX IF EXISTS idx_audit_logs_search;

CREATE INDEX idx_customers_active_balance ON customers (is_active, account_balance DESC);
CREATE INDEX idx_orders_customer_date ON orders (customer_id, order_date DESC);
CREATE INDEX idx_order_items_product_lookup ON order_items (product_id, quantity);
CREATE INDEX idx_products_sku_price ON products (product_sku, unit_price);
CREATE INDEX idx_audit_logs_search ON audit_logs (table_name, operation_type, performed_at DESC);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_admin_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_readonly_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_readwrite_user;

REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM migration_admin_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM migration_readonly_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM migration_readwrite_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly_user;