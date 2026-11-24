-- Drop dependent views if they exist
DROP VIEW IF EXISTS order_summaries;

-- Drop existing tables to ensure clean migration state
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

-- Drop sequences
DROP SEQUENCE IF EXISTS audit_logs_seq;

-- Drop users if they exist
DROP USER IF EXISTS shop_admin;
DROP USER IF EXISTS shop_analyst;
DROP USER IF EXISTS shop_api;

-- Create sequence for audit tracking
CREATE SEQUENCE audit_logs_seq
    START WITH 1000
    INCREMENT BY 1
    NO MAXVALUE
    NO MINVALUE
    CACHE 1;

-- Create primary core tables
CREATE TABLE customers (
    customer_id UUID NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email)
);

CREATE TABLE addresses (
    address_id UUID NOT NULL,
    customer_id UUID NOT NULL,
    address_type VARCHAR(50) DEFAULT 'Shipping' NOT NULL,
    street_line1 VARCHAR(255) NOT NULL,
    street_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default_billing BOOLEAN DEFAULT FALSE NOT NULL,
    is_default_shipping BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_addresses PRIMARY KEY (address_id),
    CONSTRAINT fk_addresses_customers FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id UUID NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    short_description VARCHAR(500),
    long_description TEXT,
    price_usd NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    cost_usd NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    weight_lbs NUMERIC(8, 2),
    is_virtual BOOLEAN DEFAULT FALSE NOT NULL,
    requires_shipping BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (sku)
);

CREATE TABLE orders (
    order_id UUID NOT NULL,
    customer_id UUID NOT NULL,
    billing_address_id UUID NOT NULL,
    shipping_address_id UUID NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Draft' NOT NULL,
    subtotal_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    payment_method VARCHAR(50),
    placed_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    CONSTRAINT fk_orders_billing_address FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id),
    CONSTRAINT fk_orders_shipping_address FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
);

CREATE TABLE order_items (
    order_item_id UUID NOT NULL,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity_ordered INTEGER NOT NULL,
    unit_price_usd NUMERIC(12, 4) NOT NULL,
    unit_discount_usd NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_item_price_usd NUMERIC(12, 4) NOT NULL,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id)
        REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id)
        REFERENCES products (product_id)
);

CREATE TABLE inventory (
    inventory_id UUID NOT NULL,
    product_id UUID NOT NULL,
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_available INTEGER DEFAULT 0 NOT NULL,
    quantity_allocated INTEGER DEFAULT 0 NOT NULL,
    reorder_point INTEGER DEFAULT 5 NOT NULL,
    replenishment_lead_time_days INTEGER DEFAULT 7 NOT NULL,
    last_counted_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT pk_inventory PRIMARY KEY (inventory_id),
    CONSTRAINT fk_inventory_products FOREIGN KEY (product_id)
        REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT uq_inventory_product_warehouse UNIQUE (product_id, warehouse_code)
);

CREATE TABLE audit_logs (
    log_id BIGINT DEFAULT nextval('audit_logs_seq') NOT NULL,
    transaction_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    db_user VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    row_identifier VARCHAR(255) NOT NULL,
    payload_before TEXT,
    payload_after TEXT,
    client_application VARCHAR(255),
    CONSTRAINT pk_audit_logs PRIMARY KEY (log_id)
);

-- Create a consolidated view of order summaries
CREATE VIEW order_summaries AS
SELECT
    o.order_id,
    o.order_status,
    o.placed_at,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_fullname,
    c.email AS customer_email,
    COUNT(oi.order_item_id) AS distinct_items_count,
    COALESCE(SUM(oi.quantity_ordered), 0) AS total_items_quantity,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    o.currency
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.order_status,
    o.placed_at,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email;

-- Create target migration users
CREATE USER shop_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER shop_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER shop_api WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Grant core permissions for shop_admin role
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO shop_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO shop_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO shop_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO shop_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO shop_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO shop_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO shop_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_seq TO shop_admin;

-- Grant core permissions for shop_analyst role
GRANT SELECT ON TABLE order_summaries TO shop_analyst;
GRANT SELECT ON TABLE products TO shop_analyst;
GRANT SELECT ON TABLE inventory TO shop_analyst;

-- Grant core permissions for shop_api role
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO shop_api;
GRANT SELECT, INSERT, UPDATE ON TABLE addresses TO shop_api;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO shop_api;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO shop_api;
GRANT SELECT, UPDATE ON TABLE inventory TO shop_api;
GRANT SELECT ON TABLE products TO shop_api;
GRANT INSERT ON TABLE audit_logs TO shop_api;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_seq TO shop_api;

-- Schema migration alterations (auto-commit transaction steps)
ALTER TABLE customers ADD COLUMN loyalty_tier VARCHAR(50) DEFAULT 'Bronze' NOT NULL;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE orders ADD COLUMN shipping_tracking_code VARCHAR(255);