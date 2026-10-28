DROP VIEW IF EXISTS erp_core.customer_order_summary_view;
DROP VIEW IF EXISTS erp_core.product_performance_report_view;

DROP TABLE IF EXISTS erp_history.audit_logs;
DROP TABLE IF EXISTS erp_core.reviews;
DROP TABLE IF EXISTS erp_core.shipments;
DROP TABLE IF EXISTS erp_core.order_items;
DROP TABLE IF EXISTS erp_core.orders;
DROP TABLE IF EXISTS erp_core.inventory;
DROP TABLE IF EXISTS erp_core.products;
DROP TABLE IF EXISTS erp_core.categories;
DROP TABLE IF EXISTS erp_core.customers;

DROP SCHEMA IF EXISTS erp_core;
DROP SCHEMA IF EXISTS erp_history;

DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS erp_read_only;
DROP ROLE IF EXISTS erp_read_write;

CREATE ROLE erp_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE erp_read_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA erp_core;
CREATE SCHEMA erp_history;

CREATE TABLE erp_core.customers (
    customer_id UUID NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    status VARCHAR(20) DEFAULT 'active' NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email),
    CONSTRAINT chk_customer_status CHECK (status IN ('active', 'suspended', 'deleted'))
);

CREATE TABLE erp_core.categories (
    category_id UUID NOT NULL,
    parent_category_id UUID,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    slug VARCHAR(150) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uq_categories_slug UNIQUE (slug),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES erp_core.categories (category_id)
);

CREATE TABLE erp_core.products (
    product_id UUID NOT NULL,
    category_id UUID,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES erp_core.categories (category_id),
    CONSTRAINT chk_products_price CHECK (price >= 0.00),
    CONSTRAINT chk_products_compare_price CHECK (compare_at_price IS NULL OR compare_at_price >= price),
    CONSTRAINT chk_products_weight CHECK (weight_kg >= 0.000)
);

CREATE TABLE erp_core.inventory (
    inventory_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0 NOT NULL,
    quantity_reserved INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    warehouse_location VARCHAR(100),
    last_stocked_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT pk_inventory PRIMARY KEY (inventory_id),
    CONSTRAINT uq_inventory_product UNIQUE (product_id),
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES erp_core.products (product_id),
    CONSTRAINT chk_inventory_on_hand CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_inventory_reserved CHECK (quantity_reserved >= 0),
    CONSTRAINT chk_inventory_reorder CHECK (reorder_level >= 0)
);

CREATE TABLE erp_core.orders (
    order_id UUID NOT NULL,
    customer_id UUID,
    order_number VARCHAR(50) NOT NULL,
    status VARCHAR(30) DEFAULT 'draft' NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    promo_code VARCHAR(50),
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT uq_orders_number UNIQUE (order_number),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES erp_core.customers (customer_id),
    CONSTRAINT chk_orders_amounts CHECK (total_amount >= 0.00 AND tax_amount >= 0.00 AND shipping_amount >= 0.00),
    CONSTRAINT chk_orders_status CHECK (status IN ('draft', 'pending', 'paid', 'fulfilled', 'cancelled', 'refunded'))
);

CREATE TABLE erp_core.order_items (
    order_item_id UUID NOT NULL,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES erp_core.orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES erp_core.products (product_id),
    CONSTRAINT chk_order_items_qty CHECK (quantity > 0),
    CONSTRAINT chk_order_items_unit_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_order_items_discount CHECK (discount_amount >= 0.00 AND discount_amount <= (unit_price * quantity))
);

CREATE TABLE erp_core.shipments (
    shipment_id UUID NOT NULL,
    order_id UUID NOT NULL,
    tracking_number VARCHAR(100),
    carrier VARCHAR(100),
    status VARCHAR(50) DEFAULT 'label_created' NOT NULL,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery_at TIMESTAMP WITHOUT TIME ZONE,
    delivered_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT pk_shipments PRIMARY KEY (shipment_id),
    CONSTRAINT fk_shipments_order FOREIGN KEY (order_id) REFERENCES erp_core.orders (order_id),
    CONSTRAINT chk_shipments_dates CHECK (
        (shipped_at IS NULL OR estimated_delivery_at IS NULL OR estimated_delivery_at >= shipped_at) AND
        (shipped_at IS NULL OR delivered_at IS NULL OR delivered_at >= shipped_at)
    )
);

CREATE TABLE erp_core.reviews (
    review_id UUID NOT NULL,
    product_id UUID NOT NULL,
    customer_id UUID NOT NULL,
    rating INTEGER NOT NULL,
    title VARCHAR(150),
    comment TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_reviews PRIMARY KEY (review_id),
    CONSTRAINT fk_reviews_product FOREIGN KEY (product_id) REFERENCES erp_core.products (product_id),
    CONSTRAINT fk_reviews_customer FOREIGN KEY (customer_id) REFERENCES erp_core.customers (customer_id),
    CONSTRAINT chk_reviews_rating CHECK (rating BETWEEN 1 AND 5)
);

CREATE TABLE erp_history.audit_logs (
    log_id SERIAL NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(10) NOT NULL,
    row_id UUID NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100) NOT NULL,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_audit_logs PRIMARY KEY (log_id),
    CONSTRAINT chk_audit_logs_action CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE erp_core.customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE erp_core.products ADD COLUMN internal_notes TEXT;
ALTER TABLE erp_core.orders ADD COLUMN internal_comments TEXT;

CREATE INDEX idx_customers_email ON erp_core.customers (email);
CREATE INDEX idx_products_sku ON erp_core.products (sku);
CREATE INDEX idx_products_category ON erp_core.products (category_id);
CREATE INDEX idx_inventory_product ON erp_core.inventory (product_id);
CREATE INDEX idx_orders_customer ON erp_core.orders (customer_id);
CREATE INDEX idx_orders_status ON erp_core.orders (status);
CREATE INDEX idx_order_items_order ON erp_core.order_items (order_id);
CREATE INDEX idx_order_items_product ON erp_core.order_items (product_id);
CREATE INDEX idx_shipments_order ON erp_core.shipments (order_id);
CREATE INDEX idx_reviews_product ON erp_core.reviews (product_id);
CREATE INDEX idx_reviews_customer ON erp_core.reviews (customer_id);
CREATE INDEX idx_audit_logs_table_row ON erp_history.audit_logs (table_name, row_id);

CREATE VIEW erp_core.product_performance_report_view AS
SELECT
    p.product_id,
    p.sku,
    p.name AS product_name,
    c.name AS category_name,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.discount_amount), 0.00) AS total_discounts_applied,
    COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0.00) AS net_revenue,
    CASE
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) > 0
        THEN ROUND((COALESCE(SUM(oi.discount_amount), 0.00) / COALESCE(SUM(oi.quantity * oi.unit_price), 0.00)) * 100.00, 2)
        ELSE 0.00
    END AS discount_to_gross_ratio_percentage,
    COUNT(DISTINCT oi.order_id) AS distinct_orders,
    COALESCE(AVG(oi.quantity), 0) AS average_units_per_order,
    CASE
        WHEN COALESCE(SUM(oi.quantity), 0) > 0
        THEN ROUND(COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0.00) / COALESCE(SUM(oi.quantity), 0), 2)
        ELSE 0.00
    END AS effective_average_unit_price,
    (SELECT COALESCE(SUM(quantity_on_hand), 0) FROM erp_core.inventory WHERE product_id = p.product_id) AS current_stock_on_hand,
    RANK() OVER (PARTITION BY c.category_id ORDER BY COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0.00) DESC) AS category_revenue_rank,
    DENSE_RANK() OVER (ORDER BY COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0.00) DESC) AS global_revenue_rank
FROM erp_core.products p
JOIN erp_core.categories c ON p.category_id = c.category_id
LEFT JOIN erp_core.order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.name, c.category_id, c.name;

CREATE VIEW erp_core.customer_order_summary_view AS
SELECT
    cust.customer_id,
    cust.first_name,
    cust.middle_name,
    cust.last_name,
    cust.first_name || COALESCE(' ' || cust.middle_name, '') || ' ' || cust.last_name AS full_name,
    cust.email,
    cust.status AS customer_status,
    COUNT(ord.order_id) AS total_orders_placed,
    COUNT(CASE WHEN ord.status = 'cancelled' THEN 1 END) AS total_cancelled_orders,
    COUNT(CASE WHEN ord.status = 'refunded' THEN 1 END) AS total_refunded_orders,
    COALESCE(SUM(ord.total_amount), 0.00) AS total_gross_spent,
    COALESCE(SUM(ord.tax_amount), 0.00) AS total_tax_paid,
    COALESCE(SUM(ord.shipping_amount), 0.00) AS total_shipping_paid,
    COALESCE(AVG(ord.total_amount), 0.00) AS average_order_value,
    MAX(ord.total_amount) AS largest_order_value,
    MAX(ord.created_at) AS last_order_date,
    MIN(ord.created_at) AS first_order_date,
    CASE
        WHEN COUNT(ord.order_id) = 0 THEN 'NEVER_ORDERED'
        WHEN MAX(ord.created_at) < CURRENT_TIMESTAMP - INTERVAL '180 days' THEN 'LAPSED_CUSTOMER'
        WHEN COUNT(ord.order_id) >= 15 AND SUM(ord.total_amount) >= 2500.00 THEN 'VIP_TIER_3_PLATINUM'
        WHEN COUNT(ord.order_id) >= 8 AND SUM(ord.total_amount) >= 1000.00 THEN 'VIP_TIER_2_GOLD'
        WHEN COUNT(ord.order_id) >= 3 AND SUM(ord.total_amount) >= 300.00 THEN 'VIP_TIER_1_SILVER'
        ELSE 'STANDARD_ACTIVE'
    END AS loyalty_segmentation
FROM erp_core.customers cust
LEFT JOIN erp_core.orders ord ON cust.customer_id = ord.customer_id
GROUP BY cust.customer_id, cust.first_name, cust.middle_name, cust.last_name, cust.email, cust.status;

GRANT USAGE ON SCHEMA erp_core TO erp_read_only, erp_read_write, application_user;
GRANT USAGE ON SCHEMA erp_history TO erp_read_only, erp_read_write, application_user;

GRANT SELECT ON erp_core.customers TO erp_read_only;
GRANT SELECT ON erp_core.categories TO erp_read_only;
GRANT SELECT ON erp_core.products TO erp_read_only;
GRANT SELECT ON erp_core.inventory TO erp_read_only;
GRANT SELECT ON erp_core.orders TO erp_read_only;
GRANT SELECT ON erp_core.order_items TO erp_read_only;
GRANT SELECT ON erp_core.shipments TO erp_read_only;
GRANT SELECT ON erp_core.reviews TO erp_read_only;
GRANT SELECT ON erp_history.audit_logs TO erp_read_only;
GRANT SELECT ON erp_core.product_performance_report_view TO erp_read_only;
GRANT SELECT ON erp_core.customer_order_summary_view TO erp_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.customers TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.categories TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.products TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.inventory TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.orders TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.order_items TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.shipments TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.reviews TO erp_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_history.audit_logs TO erp_read_write;
GRANT SELECT ON erp_core.product_performance_report_view TO erp_read_write;
GRANT SELECT ON erp_core.customer_order_summary_view TO erp_read_write;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA erp_history TO erp_read_write;

GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.inventory TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.shipments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_core.reviews TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON erp_history.audit_logs TO application_user;
GRANT SELECT ON erp_core.product_performance_report_view TO application_user;
GRANT SELECT ON erp_core.customer_order_summary_view TO application_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA erp_history TO application_user;