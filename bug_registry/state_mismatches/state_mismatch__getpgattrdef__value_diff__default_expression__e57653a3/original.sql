DROP TABLE IF EXISTS order_line_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS promotions CASCADE;
DROP TABLE IF EXISTS payment_methods CASCADE;
DROP TABLE IF EXISTS invoices CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP ROLE IF EXISTS manager;
DROP ROLE IF EXISTS analyst;
CREATE ROLE manager LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_code TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    email_address TEXT NOT NULL UNIQUE,
    phone_number TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    status TEXT NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(16,2) NOT NULL DEFAULT 1000.00,
    loyalty_points BIGINT NOT NULL DEFAULT 0,
    preferred_language TEXT NOT NULL DEFAULT 'en-US',
    billing_address TEXT,
    shipping_address TEXT,
    metadata TEXT DEFAULT COALESCE(NULLIF('default_metadata_value', ''), 'default_metadata_value'),
    check_digit CHAR(1),
    CHECK (credit_limit >= 0),
    CHECK (loyalty_points >= 0)
);
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    description TEXT,
    list_price NUMERIC(18,4) NOT NULL,
    cost_price NUMERIC(18,4) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    average_lead_time INTERVAL NOT NULL DEFAULT '7 days',
    weight NUMERIC(10,3) NOT NULL DEFAULT 0.000,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    category TEXT NOT NULL DEFAULT 'general',
    inventory_level BIGINT NOT NULL DEFAULT 0,
    reorder_point BIGINT NOT NULL DEFAULT 10,
    dimensional_weight NUMERIC(10,4) NOT NULL DEFAULT 0.0000,
    base_currency TEXT NOT NULL DEFAULT 'USD',
    CHECK (list_price >= cost_price),
    CHECK (inventory_level >= 0),
    CHECK (reorder_point >= 0)
);
CREATE TABLE promotions (
    promotion_id BIGSERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    discount_type TEXT NOT NULL DEFAULT 'percentage',
    discount_value NUMERIC(8,4) NOT NULL DEFAULT 0.00,
    is_stackable BOOLEAN NOT NULL DEFAULT FALSE,
    start_date TIMESTAMPTZ NOT NULL DEFAULT now(),
    end_date TIMESTAMPTZ NOT NULL DEFAULT (now() + INTERVAL '30 days'),
    minimum_order_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    maximum_discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (discount_value >= 0),
    CHECK (minimum_order_amount >= 0),
    CHECK (maximum_discount_amount >= 0),
    CHECK (end_date >= start_date)
);
CREATE TABLE payment_methods (
    payment_method_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    method_type TEXT NOT NULL DEFAULT 'card',
    provider TEXT NOT NULL,
    account_identifier TEXT NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    last_used_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ,
    security_hash TEXT NOT NULL,
    metadata TEXT,
    CHECK (method_type IN ('card','bank','wallet','other')),
    CHECK (provider <> '')
);
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number TEXT NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    promotion_id BIGINT REFERENCES promotions(promotion_id),
    payment_method_id BIGINT REFERENCES payment_methods(payment_method_id),
    order_status TEXT NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(16,4) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(16,4) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(16,4) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(16,4) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,4) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    requested_ship_date DATE,
    promised_delivery_date DATE,
    notes TEXT,
    shipping_instructions TEXT,
    special_handling BOOLEAN NOT NULL DEFAULT FALSE,
    CHECK (subtotal_amount >= 0),
    CHECK (discount_amount >= 0),
    CHECK (shipping_amount >= 0),
    CHECK (tax_amount >= 0),
    CHECK (total_amount >= subtotal_amount - discount_amount + shipping_amount + tax_amount),
    CHECK (order_status IN ('pending','confirmed','shipped','delivered','cancelled','returned')),
    CHECK (
        COALESCE(promised_delivery_date::TEXT, '') = '' OR
        COALESCE(requested_ship_date::TEXT, '') = '' OR
        promised_delivery_date >= requested_ship_date
    )
);
CREATE TABLE order_line_items (
    line_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity BIGINT NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,4) NOT NULL,
    line_discount NUMERIC(16,4) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    description TEXT,
    sku TEXT,
    CHECK (quantity > 0),
    CHECK (unit_price >= 0),
    CHECK (line_discount >= 0),
    CHECK (line_total >= 0),
    CHECK (line_total >= (quantity * unit_price) - line_discount)
);
CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    invoice_number TEXT NOT NULL UNIQUE,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    invoice_status TEXT NOT NULL DEFAULT 'draft',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    due_date TIMESTAMPTZ NOT NULL DEFAULT (now() + INTERVAL '30 days'),
    paid_at TIMESTAMPTZ,
    invoice_amount NUMERIC(18,4) NOT NULL,
    balance_due NUMERIC(18,4) NOT NULL DEFAULT 0.00,
    currency TEXT NOT NULL DEFAULT 'USD',
    notes TEXT,
    CHECK (invoice_amount >= 0),
    CHECK (balance_due >= 0),
    CHECK (balance_due <= invoice_amount),
    CHECK (invoice_status IN ('draft','issued','paid','voided'))
);
CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    shipped_at TIMESTAMPTZ,
    expected_delivery TIMESTAMPTZ,
    actual_delivery TIMESTAMPTZ,
    carrier TEXT NOT NULL DEFAULT 'generic',
    tracking_number TEXT,
    tracking_url TEXT,
    shipment_status TEXT NOT NULL DEFAULT 'preparing',
    carrier_contact TEXT,
    ship_to_address TEXT,
    ship_from_address TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (shipment_status IN ('preparing','shipped','in_transit','delivered','returned','cancelled')),
    CHECK (
        COALESCE(actual_delivery, expected_delivery) IS NULL OR
        COALESCE(actual_delivery, expected_delivery) >= shipped_at
    )
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE promotions TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_methods TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_line_items TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoices TO manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO manager;
GRANT SELECT ON TABLE customers TO analyst;
GRANT SELECT ON TABLE products TO analyst;
GRANT SELECT ON TABLE promotions TO analyst;
GRANT SELECT ON TABLE orders TO analyst;
GRANT SELECT ON TABLE invoices TO analyst;
GRANT SELECT ON TABLE shipments TO analyst;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO manager;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO analyst;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO manager;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO analyst;
GRANT USAGE, SELECT ON SEQUENCE promotions_promotion_id_seq TO manager;
GRANT USAGE, SELECT ON SEQUENCE promotions_promotion_id_seq TO analyst;
GRANT USAGE, SELECT ON SEQUENCE payment_methods_payment_method_id_seq TO manager;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO manager;
GRANT USAGE, SELECT ON SEQUENCE order_line_items_line_item_id_seq TO manager;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO manager;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO manager;