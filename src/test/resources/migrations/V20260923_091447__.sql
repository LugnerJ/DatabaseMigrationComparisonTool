DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS order_headers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS customer_demographics;

DROP USER IF EXISTS reporting_analyst;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS order_processor;

CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER order_processor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customer_demographics (
    demographic_id BIGSERIAL PRIMARY KEY,
    age_group VARCHAR(50) NOT NULL,
    income_bracket VARCHAR(100) NOT NULL,
    education_level VARCHAR(150) NOT NULL,
    region VARCHAR(100) NOT NULL,
    segment_score NUMERIC(10, 4) DEFAULT 0.0000,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE customer_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    demographic_id BIGINT REFERENCES customer_demographics(demographic_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    risk_classification VARCHAR(50) DEFAULT 'MEDIUM',
    custom_attributes JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    parent_category_id BIGINT REFERENCES product_categories(category_id),
    is_searchable BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT REFERENCES product_categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(15, 4) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0825 NOT NULL,
    weight_kg NUMERIC(10, 3) DEFAULT 0.000,
    dimensions_xyz VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE order_headers (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customer_profiles(profile_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    discount_code VARCHAR(50),
    base_amount NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    shipping_cost NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL
);

CREATE TABLE order_items (
    item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES order_headers(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 4) NOT NULL,
    discount_amount NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL,
    line_total NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    quantity_changed INTEGER NOT NULL,
    adjustment_reason VARCHAR(255) NOT NULL,
    operator_username VARCHAR(100) DEFAULT CURRENT_USER,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

CREATE TABLE audit_records (
    audit_id BIGSERIAL PRIMARY KEY,
    target_table VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    impacted_row_id BIGINT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    payload JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')
);

ALTER TABLE order_headers ADD COLUMN internal_notes TEXT;

INSERT INTO customer_demographics (age_group, income_bracket, education_level, region, segment_score)
VALUES 
('18-25', 'Under $30,000', 'High School', 'North America', (CAST(RANDOM() * 100 AS NUMERIC(10, 4)) * 0.15) + 5.0000),
('26-35', '$30,000 - $60,000', 'Bachelors', 'North America', (CAST(RANDOM() * 100 AS NUMERIC(10, 4)) * 0.25) + 12.5000),
('36-50', '$60,000 - $100,000', 'Masters', 'Europe', (CAST(RANDOM() * 100 AS NUMERIC(10, 4)) * 0.35) + 20.0000),
('51-65', 'Over $100,000', 'PhD', 'Asia Pacific', (CAST(RANDOM() * 100 AS NUMERIC(10, 4)) * 0.45) + 35.0000),
('65+', 'Over $100,000', 'Bachelors', 'Europe', (CAST(RANDOM() * 100 AS NUMERIC(10, 4)) * 0.20) + 15.0000);

INSERT INTO customer_profiles (demographic_id, first_name, last_name, email, phone, risk_classification, custom_attributes)
VALUES 
(1, 'Alice', 'Smith', 'alice.smith@example.internal', '+1-555-0100', 'LOW', '{"preferred_language": "en", "newsletter": true}'),
(2, 'Bob', 'Jones', 'bob.jones@example.internal', '+1-555-0101', 'MEDIUM', '{"preferred_language": "en", "newsletter": false}'),
(3, 'Charlie', 'Brown', 'charlie.brown@example.internal', '+44-20-7946-0192', 'LOW', '{"preferred_language": "en", "newsletter": true}'),
(4, 'Diana', 'Prince', 'diana.prince@example.internal', '+61-2-5550-0143', 'LOW', '{"preferred_language": "fr", "newsletter": true}'),
(5, 'Evan', 'Wright', 'evan.wright@example.internal', '+44-20-7946-0888', 'HIGH', '{"preferred_language": "de", "newsletter": false}');

INSERT INTO product_categories (category_name, description, parent_category_id)
VALUES 
('Electronics', 'Electronic devices, gadgets, and accessories', NULL);

INSERT INTO product_categories (category_name, description, parent_category_id)
VALUES 
('Computers', 'Desktop computers, laptops, and servers', 1),
('Smartphones', 'Mobile phones, smart devices, and accessories', 1);

INSERT INTO products (category_id, sku, product_name, unit_price, tax_rate, weight_kg, dimensions_xyz)
VALUES 
(2, 'LAP-ENT-001', 'Enterprise Pro Laptop 15"', 1299.9900, 0.0825, 2.100, '35x24x2 cm'),
(2, 'LAP-EDU-002', 'Education Lite Chromebook 11"', 299.4900, 0.0800, 1.250, '29x20x1.8 cm'),
(3, 'PHN-FLG-009', 'Flagship Smartphone X12 256GB', 999.0000, 0.0825, 0.195, '15x7.5x0.8 cm'),
(3, 'PHN-MID-004', 'Midrange Smartphone A5 128GB', 449.9900, 0.0500, 0.180, '16x7.7x0.85 cm');

INSERT INTO order_headers (customer_id, status, shipping_address, billing_address, payment_method, discount_code, base_amount, tax_amount, shipping_cost, total_amount)
VALUES 
(
  1, 
  'Completed', 
  '123 Pine St, Seattle, WA 98101', 
  '123 Pine St, Seattle, WA 98101', 
  'Credit Card', 
  'WELCOME10', 
  1299.9900, 
  107.2492, 
  15.0000, 
  (1299.9900 + 107.2492 + 15.0000 - 130.0000)
),
(
  2, 
  'Processing', 
  '456 Oak Ave, Portland, OR 97201', 
  '456 Oak Ave, Portland, OR 97201', 
  'Bank Transfer', 
  NULL, 
  1448.9900, 
  110.1984, 
  25.0000, 
  (1448.9900 + 110.1984 + 25.0000)
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_amount, line_total)
VALUES 
(
  1, 
  1, 
  1, 
  1299.9900, 
  130.0000, 
  ((1299.9900 - 130.0000) * 0.0825), 
  ((1299.9900 - 130.0000) * 1.0825)
),
(
  2, 
  2, 
  1, 
  299.4900, 
  0.0000, 
  (299.4900 * 0.0800), 
  (299.4900 * 1.0800)
),
(
  2, 
  3, 
  1, 
  999.0000, 
  0.0000, 
  (999.0000 * 0.0825), 
  (999.0000 * 1.0825)
);

INSERT INTO inventory_logs (product_id, quantity_changed, adjustment_reason)
VALUES 
(1, 50, 'Initial Stock Receipt Batch-001'),
(2, 100, 'Initial Stock Receipt Batch-002'),
(3, 75, 'Initial Stock Receipt Batch-003'),
(4, 150, 'Initial Stock Receipt Batch-004'),
(1, -1, 'Order Allocation - ID 1'),
(2, -1, 'Order Allocation - ID 2'),
(3, -1, 'Order Allocation - ID 2');

INSERT INTO audit_records (target_table, action_type, impacted_row_id, payload)
VALUES 
('products', 'INSERT', 1, '{"sku": "LAP-ENT-001", "price": 1299.9900}'),
('products', 'INSERT', 2, '{"sku": "LAP-EDU-002", "price": 299.4900}'),
('products', 'INSERT', 3, '{"sku": "PHN-FLG-009", "price": 999.0000}'),
('products', 'INSERT', 4, '{"sku": "PHN-MID-004", "price": 449.9900}'),
('order_headers', 'INSERT', 1, '{"customer_id": 1, "total": 1292.2392}'),
('order_headers', 'INSERT', 2, '{"customer_id": 2, "total": 1584.1884}');

GRANT SELECT ON customer_demographics TO reporting_analyst;
GRANT SELECT ON customer_profiles TO reporting_analyst;
GRANT SELECT ON product_categories TO reporting_analyst;
GRANT SELECT ON products TO reporting_analyst;
GRANT SELECT ON order_headers TO reporting_analyst;
GRANT SELECT ON order_items TO reporting_analyst;

GRANT SELECT, INSERT, UPDATE ON products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON product_categories TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON inventory_logs TO inventory_manager;

GRANT SELECT, INSERT, UPDATE ON order_headers TO order_processor;
GRANT SELECT, INSERT, UPDATE ON order_items TO order_processor;
GRANT SELECT, INSERT, UPDATE ON customer_profiles TO order_processor;
GRANT SELECT ON products TO order_processor;

REVOKE ALL PRIVILEGES ON audit_records FROM reporting_analyst;
REVOKE ALL PRIVILEGES ON audit_records FROM inventory_manager;
REVOKE ALL PRIVILEGES ON audit_records FROM order_processor;

UPDATE customer_demographics
SET segment_score = (
    CASE 
        WHEN age_group = '18-25' THEN 10.5000 
        WHEN age_group = '26-35' THEN 22.1500 
        WHEN age_group = '36-50' THEN 35.8000 
        WHEN age_group = '51-65' THEN 55.2000 
        ELSE 30.0000 
    END
) + CAST(LENGTH(region) AS NUMERIC(10, 4))
WHERE segment_score < 50.0000;

UPDATE order_headers
SET total_amount = (
    SELECT COALESCE(SUM(line_total), 0.0000) 
    FROM order_items 
    WHERE order_items.order_id = order_headers.order_id
) + shipping_cost
WHERE status = 'Completed';