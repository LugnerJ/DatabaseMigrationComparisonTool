DROP VIEW IF EXISTS analytics_summary_view;
DROP VIEW IF EXISTS user_activity_view;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS organization_units;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_reporter;
DROP USER IF EXISTS migration_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_units (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name varchar(255) NOT NULL,
    code varchar(50) UNIQUE NOT NULL,
    parent_id uuid REFERENCES organization_units(id),
    is_active boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT current_timestamp,
    updated_at timestamp with time zone DEFAULT current_timestamp
);

CREATE TABLE customers (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(255) UNIQUE NOT NULL,
    phone varchar(50),
    org_unit_id uuid REFERENCES organization_units(id),
    status varchar(20) DEFAULT 'active',
    metadata jsonb DEFAULT '{}'::jsonb,
    created_at timestamp with time zone DEFAULT current_timestamp
);

CREATE TABLE products (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    sku varchar(100) UNIQUE NOT NULL,
    name varchar(255) NOT NULL,
    description text,
    price numeric(12,2) NOT NULL,
    cost numeric(12,2) NOT NULL,
    status varchar(50) DEFAULT 'draft',
    created_at timestamp with time zone DEFAULT current_timestamp
);

CREATE TABLE product_inventory (
    product_id uuid PRIMARY KEY REFERENCES products(id),
    warehouse_code varchar(50) NOT NULL,
    quantity integer NOT NULL DEFAULT 0,
    reserved_quantity integer NOT NULL DEFAULT 0,
    low_stock_threshold integer DEFAULT 10
);

CREATE TABLE orders (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id uuid REFERENCES customers(id),
    order_date timestamp with time zone DEFAULT current_timestamp,
    status varchar(50) DEFAULT 'pending',
    total_amount numeric(12,2) DEFAULT 0.00,
    shipping_address text,
    billing_address text,
    tracking_number varchar(100)
);

CREATE TABLE order_items (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id uuid REFERENCES orders(id),
    product_id uuid REFERENCES products(id),
    quantity integer NOT NULL,
    unit_price numeric(12,2) NOT NULL,
    discount numeric(5,2) DEFAULT 0.00,
    tax_rate numeric(5,2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name varchar(100) NOT NULL,
    action varchar(50) NOT NULL,
    row_id uuid,
    old_values jsonb,
    new_values jsonb,
    performed_by varchar(100),
    performed_at timestamp with time zone DEFAULT current_timestamp
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_org_unit ON customers(org_unit_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_action ON audit_logs(table_name, action);

WITH inserted_orgs AS (
    INSERT INTO organization_units (id, name, code)
    VALUES
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'Global Headquarters', 'HQ-01'),
    ('b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'European Division', 'EU-02'),
    ('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'North American Division', 'NA-03')
    RETURNING id, code
),
inserted_customers AS (
    INSERT INTO customers (id, first_name, last_name, email, phone, org_unit_id, status, metadata)
    VALUES
    ('11111111-1111-1111-1111-111111111111', 'John', 'Doe', 'john.doe@hq.example.com', '+15550101', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'active', '{"segment": "enterprise", "preferences": {"marketing": true}}'::jsonb),
    ('22222222-2222-2222-2222-222222222222', 'Jane', 'Smith', 'jane.smith@eu.example.com', '+44207946', 'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'active', '{"segment": "mid-market", "preferences": {"marketing": false}}'::jsonb),
    ('33333333-3333-3333-3333-333333333333', 'Bob', 'Johnson', 'bob.johnson@na.example.com', '+15550102', 'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'suspended', '{"segment": "smb", "preferences": {}}'::jsonb)
    RETURNING id, email
),
inserted_products AS (
    INSERT INTO products (id, sku, name, description, price, cost, status)
    VALUES
    ('f1e2d3c4-b5a6-7f8e-9d0c-1b2a3f4e5d6c', 'PROD-CLOUD-01', 'Enterprise Cloud License', 'Annual subscription for enterprise cloud resources', 12000.00, 4500.00, 'active'),
    ('e2d3c4b5-a6f7-8e9d-0c1b-2a3f4e5d6c7b', 'PROD-CONS-02', 'Premium Professional Services', '100 hours of premium architecture consulting', 15000.00, 8000.00, 'active'),
    ('d3c4b5a6-f7e8-9d0c-1b2a-3f4e5d6c7b8a', 'PROD-SaaS-03', 'SaaS Basic Seats', 'Pack of 10 user licenses for SaaS software', 1200.00, 300.00, 'active')
    RETURNING id, sku
)
INSERT INTO product_inventory (product_id, warehouse_code, quantity, reserved_quantity, low_stock_threshold)
VALUES
('f1e2d3c4-b5a6-7f8e-9d0c-1b2a3f4e5d6c', 'WH-EAST', 1000, 12, 5),
('e2d3c4b5-a6f7-8e9d-0c1b-2a3f4e5d6c7b', 'WH-WEST', 500, 5, 2),
('d3c4b5a6-f7e8-9d0c-1b2a-3f4e5d6c7b8a', 'WH-EUROPE', 2500, 150, 50);

INSERT INTO orders (id, customer_id, status, total_amount, shipping_address, billing_address, tracking_number)
VALUES
('55555555-5555-5555-5555-555555555555', '11111111-1111-1111-1111-111111111111', 'completed', 28200.00, '123 HQ Way, Silicon Valley, CA', '123 HQ Way, Silicon Valley, CA', 'TRK-HQ-9988'),
('66666666-6666-6666-6666-666666666666', '22222222-2222-2222-2222-222222222222', 'processing', 1200.00, '456 London Road, London, UK', '456 London Road, London, UK', 'TRK-EU-1122');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, tax_rate)
VALUES
('55555555-5555-5555-5555-555555555555', 'f1e2d3c4-b5a6-7f8e-9d0c-1b2a3f4e5d6c', 1, 12000.00, 10.00, 8.25),
('55555555-5555-5555-5555-555555555555', 'e2d3c4b5-a6f7-8e9d-0c1b-2a3f4e5d6c7b', 1, 15000.00, 0.00, 8.25),
('55555555-5555-5555-5555-555555555555', 'd3c4b5a6-f7e8-9d0c-1b2a-3f4e5d6c7b8a', 1, 1200.00, 0.00, 8.25),
('66666666-6666-6666-6666-666666666666', 'd3c4b5a6-f7e8-9d0c-1b2a-3f4e5d6c7b8a', 1, 1200.00, 0.00, 20.00);

INSERT INTO audit_logs (table_name, action, row_id, old_values, new_values, performed_by)
VALUES
('customers', 'INSERT', '11111111-1111-1111-1111-111111111111', NULL, '{"first_name": "John", "last_name": "Doe", "email": "john.doe@hq.example.com"}'::jsonb, 'migration_admin'),
('customers', 'UPDATE', '11111111-1111-1111-1111-111111111111', '{"status": "pending"}'::jsonb, '{"status": "active"}'::jsonb, 'migration_admin'),
('products', 'INSERT', 'f1e2d3c4-b5a6-7f8e-9d0c-1b2a3f4e5d6c', NULL, '{"sku": "PROD-CLOUD-01", "name": "Enterprise Cloud License"}'::jsonb, 'system_seeder');

CREATE VIEW analytics_summary_view AS
WITH order_financials AS (
    SELECT
        oi.order_id,
        SUM(oi.quantity * oi.unit_price) AS raw_subtotal,
        SUM(oi.quantity * oi.unit_price * (oi.discount / 100.00)) AS total_discount_amount,
        SUM((oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)) * (oi.tax_rate / 100.00)) AS total_tax_amount,
        SUM((oi.quantity * oi.unit_price * (1.00 - oi.discount / 100.00)) * (1.00 + oi.tax_rate / 100.00)) AS computed_total
    FROM order_items oi
    GROUP BY oi.order_id
),
product_metrics AS (
    SELECT
        p.id AS product_id,
        p.sku AS product_sku,
        p.name AS product_name,
        p.price AS current_unit_price,
        p.cost AS unit_cost,
        (p.price - p.cost) AS nominal_margin,
        CASE
            WHEN p.price > 0 THEN ROUND(((p.price - p.cost) / p.price) * 100, 2)
            ELSE 0.00
        END AS nominal_margin_percentage,
        COALESCE(pi.quantity, 0) AS stock_on_hand,
        COALESCE(pi.reserved_quantity, 0) AS stock_reserved,
        COALESCE(pi.quantity, 0) - COALESCE(pi.reserved_quantity, 0) AS stock_available
    FROM products p
    LEFT JOIN product_inventory pi ON p.id = pi.product_id
)
SELECT
    o.id AS order_id,
    o.order_date,
    o.status AS order_status,
    c.id AS customer_id,
    CONCAT(c.last_name, ', ', c.first_name) AS customer_full_name,
    c.email AS customer_email,
    ou.name AS organization_unit_name,
    ou.code AS organization_unit_code,
    COALESCE(of.raw_subtotal, 0.00) AS raw_subtotal,
    COALESCE(of.total_discount_amount, 0.00) AS discount_amount,
    COALESCE(of.total_tax_amount, 0.00) AS tax_amount,
    COALESCE(of.computed_total, 0.00) AS calculated_grand_total,
    COALESCE(o.total_amount, 0.00) AS actual_recorded_grand_total,
    CASE
        WHEN ABS(COALESCE(of.computed_total, 0.00) - COALESCE(o.total_amount, 0.00)) > 0.01 THEN 'DISCREPANCY'
        ELSE 'MATCH'
    END AS financial_reconciliation_status,
    COUNT(oi.id) OVER (PARTITION BY o.customer_id) AS total_orders_by_this_customer,
    SUM(COALESCE(of.computed_total, 0.00)) OVER (PARTITION BY ou.id) AS total_sales_by_organization_unit,
    DENSE_RANK() OVER (ORDER BY COALESCE(of.computed_total, 0.00) DESC) AS sales_value_rank
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN organization_units ou ON c.org_unit_id = ou.id
LEFT JOIN order_financials of ON o.id = of.order_id
LEFT JOIN order_items oi ON o.id = oi.order_id;

CREATE VIEW user_activity_view AS
SELECT
    al.id AS log_id,
    al.table_name,
    al.action,
    al.row_id,
    al.performed_by,
    al.performed_at,
    COALESCE(al.old_values, '{}'::jsonb) AS previous_state,
    COALESCE(al.new_values, '{}'::jsonb) AS updated_state,
    COALESCE(al.new_values ->> 'status', al.old_values ->> 'status', 'UNKNOWN') AS affected_status,
    CASE
        WHEN al.action = 'INSERT' THEN 'Record Created'
        WHEN al.action = 'UPDATE' THEN 'Record Modified'
        WHEN al.action = 'DELETE' THEN 'Record Removed'
        ELSE 'Other Action'
    END AS action_description
FROM audit_logs al;

ALTER TABLE products ADD COLUMN internal_notes text;
ALTER TABLE customers ADD COLUMN middle_name varchar(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id uuid DEFAULT gen_random_uuid();

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_units TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_inventory TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_admin;
GRANT SELECT ON TABLE analytics_summary_view TO migration_admin;
GRANT SELECT ON TABLE user_activity_view TO migration_admin;

GRANT SELECT ON TABLE organization_units TO migration_reporter;
GRANT SELECT ON TABLE customers TO migration_reporter;
GRANT SELECT ON TABLE products TO migration_reporter;
GRANT SELECT ON TABLE product_inventory TO migration_reporter;
GRANT SELECT ON TABLE orders TO migration_reporter;
GRANT SELECT ON TABLE order_items TO migration_reporter;
GRANT SELECT ON TABLE analytics_summary_view TO migration_reporter;
GRANT SELECT ON TABLE user_activity_view TO migration_reporter;

GRANT SELECT ON TABLE products TO migration_analyst;
GRANT SELECT ON TABLE product_inventory TO migration_analyst;
GRANT SELECT ON TABLE analytics_summary_view TO migration_analyst;