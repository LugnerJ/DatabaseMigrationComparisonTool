DROP VIEW IF EXISTS customer_order_summary_view;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS complex_audit_log;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    loyalty_points INTEGER DEFAULT 0 CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0),
    account_balance NUMERIC(12, 2) DEFAULT 0.00 CONSTRAINT chk_account_balance CHECK (account_balance >= -1000.00)
);

CREATE TABLE inventory (
    item_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL CONSTRAINT chk_unit_price CHECK (unit_price > 0),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0 CONSTRAINT chk_quantity_stock CHECK (quantity_in_stock >= 0),
    reorder_level INTEGER DEFAULT 10 CONSTRAINT chk_reorder_level CHECK (reorder_level >= 0),
    weight_kg NUMERIC(6, 2) CONSTRAINT chk_weight CHECK (weight_kg > 0),
    is_hazardous BOOLEAN DEFAULT FALSE,
    storage_section VARCHAR(50),
    last_restocked_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending' CONSTRAINT chk_order_status CHECK (order_status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_tax NUMERIC(10, 2) DEFAULT 0.00 CONSTRAINT chk_total_tax CHECK (total_tax >= 0),
    total_shipping_cost NUMERIC(10, 2) DEFAULT 0.00 CONSTRAINT chk_shipping_cost CHECK (total_shipping_cost >= 0),
    total_amount NUMERIC(12, 2) DEFAULT 0.00 CONSTRAINT chk_total_amount CHECK (total_amount >= 0),
    promo_code VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE,
    gift_message TEXT,
    payment_method VARCHAR(50) DEFAULT 'Credit Card'
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    item_id BIGINT REFERENCES inventory(item_id),
    quantity INTEGER NOT NULL CONSTRAINT chk_order_item_quantity CHECK (quantity > 0),
    unit_price_at_sale NUMERIC(10, 2) NOT NULL CONSTRAINT chk_price_at_sale CHECK (unit_price_at_sale >= 0),
    discount_amount NUMERIC(10, 2) DEFAULT 0.00 CONSTRAINT chk_discount_amount CHECK (discount_amount >= 0),
    tax_amount NUMERIC(10, 2) DEFAULT 0.00 CONSTRAINT chk_tax_amount CHECK (tax_amount >= 0),
    net_amount NUMERIC(12, 2) CONSTRAINT chk_net_amount CHECK (net_amount >= 0)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT UNIQUE REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipment_status VARCHAR(50) DEFAULT 'Manifested' CONSTRAINT chk_shipment_status CHECK (shipment_status IN ('Manifested', 'In Transit', 'Out for Delivery', 'Delivered', 'Exception', 'Returned')),
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    package_weight_kg NUMERIC(8, 2) CONSTRAINT chk_pkg_weight CHECK (package_weight_kg > 0),
    number_of_packages INTEGER DEFAULT 1 CONSTRAINT chk_num_pkgs CHECK (number_of_packages > 0),
    shipper_notes TEXT
);

CREATE TABLE complex_audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL CONSTRAINT chk_operation CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id BIGINT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    client_ip_address VARCHAR(45),
    transaction_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    execution_duration_ms NUMERIC(10, 3),
    application_name VARCHAR(255)
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

CREATE VIEW customer_order_summary_view AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id) AS total_orders_placed,
    SUM(COALESCE(o.total_amount, 0.00)) AS total_spent,
    AVG(COALESCE(o.total_amount, 0.00)) AS average_order_value,
    MIN(COALESCE(o.total_amount, 0.00)) AS minimum_order_value,
    MAX(COALESCE(o.total_amount, 0.00)) AS maximum_order_value,
    SUM(COALESCE(o.total_tax, 0.00)) AS total_tax_paid,
    SUM(COALESCE(o.total_shipping_cost, 0.00)) AS total_shipping_paid,
    COUNT(CASE WHEN o.order_status = 'Cancelled' THEN 1 END) AS cancelled_orders_count,
    COUNT(CASE WHEN o.order_status = 'Delivered' THEN 1 END) AS successful_orders_count,
    CASE 
        WHEN SUM(COALESCE(o.total_amount, 0.00)) > 5000.00 THEN 'Platinum Tier'
        WHEN SUM(COALESCE(o.total_amount, 0.00)) BETWEEN 2000.00 AND 5000.00 THEN 'Gold Tier'
        WHEN SUM(COALESCE(o.total_amount, 0.00)) BETWEEN 500.00 AND 2000.00 THEN 'Silver Tier'
        ELSE 'Bronze Tier'
    END AS customer_loyalty_segment,
    MAX(o.order_date) AS most_recent_order_date,
    MIN(o.order_date) AS first_order_date,
    EXTRACT(DAY FROM (MAX(o.order_date) - MIN(o.order_date))) AS customer_lifetime_days,
    (SUM(COALESCE(o.total_amount, 0.00)) / NULLIF(COUNT(o.order_id), 0)) * (1.0 - (COUNT(CASE WHEN o.order_status = 'Cancelled' THEN 1 END)::NUMERIC / NULLIF(COUNT(o.order_id), 0))) AS adjusted_value_index
FROM 
    customers c
LEFT JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, c.first_name, c.last_name, c.email;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON customer_order_summary_view TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_analyst;
GRANT SELECT ON customers TO migration_analyst;
GRANT SELECT ON orders TO migration_analyst;
GRANT SELECT ON order_items TO migration_analyst;
GRANT SELECT ON customer_order_summary_view TO migration_analyst;
GRANT SELECT, INSERT ON complex_audit_log TO migration_analyst;