DROP TABLE IF EXISTS order_status_history;
DROP TABLE IF EXISTS returns;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS product_promotions;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS loyalty_tiers;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS addresses;

DROP ROLE IF EXISTS fulfillment_agent;
DROP ROLE IF EXISTS analytics_reader;

CREATE ROLE fulfillment_agent LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE addresses (
    address_id SERIAL PRIMARY KEY,
    street_address TEXT NOT NULL,
    secondary_address TEXT,
    city TEXT NOT NULL,
    state_province TEXT NOT NULL,
    postal_code TEXT NOT NULL,
    country TEXT NOT NULL,
    latitude NUMERIC(9,6),
    longitude NUMERIC(9,6),
    created_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE loyalty_tiers (
    tier_id SERIAL PRIMARY KEY,
    tier_name TEXT NOT NULL UNIQUE,
    points_required INTEGER NOT NULL DEFAULT 0,
    reward_multiplier NUMERIC(5,4) NOT NULL DEFAULT 1.0000,
    description TEXT,
    privileges JSON,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    tier_identifier TEXT NOT NULL DEFAULT (
        md5(concat(
            'LT-',
            to_char(clock_timestamp(), 'YYYYMMDDHH24MISS.US'),
            '-',
            lpad((floor(random() * 999999)::integer)::text, 6, '0')
        ))
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    CHECK (points_required >= 0 AND reward_multiplier >= 0.5000 AND reward_multiplier <= 5.0000)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    phone_number TEXT,
    billing_address_id INTEGER REFERENCES addresses(address_id),
    shipping_address_id INTEGER REFERENCES addresses(address_id),
    loyalty_tier_id INTEGER REFERENCES loyalty_tiers(tier_id),
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    preferences JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    last_login_at TIMESTAMPTZ,
    last_email_opt_in TIMESTAMPTZ,
    is_subscribed BOOLEAN NOT NULL DEFAULT TRUE,
    status TEXT NOT NULL DEFAULT 'active',
    account_secret TEXT NOT NULL DEFAULT (
        md5(
            concat(
                'CUST-',
                to_char(clock_timestamp(), 'YYYYMMDDHH24MISS.US'),
                '-',
                lpad((floor(random() * 1000000)::integer)::text, 6, '0')
            )
        )
    ),
    CHECK (status IN ('active', 'on_hold', 'suspended', 'pending_review')),
    CHECK (loyalty_points >= 0)
);

CREATE TABLE vendors (
    vendor_id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    vendor_code TEXT NOT NULL UNIQUE,
    contact_email TEXT NOT NULL,
    contact_phone TEXT,
    headquarters_address_id INTEGER REFERENCES addresses(address_id),
    legal_entity_type TEXT NOT NULL DEFAULT 'corporation',
    partner_since DATE NOT NULL DEFAULT current_date,
    risk_rating NUMERIC(3,2) NOT NULL DEFAULT 0.00,
    approved BOOLEAN NOT NULL DEFAULT FALSE,
    metadata JSON,
    vendor_stamp TEXT NOT NULL DEFAULT (
        concat(
            'VND-',
            to_char(date_trunc('second', now()), 'YYYYMMDDHH24MISS'),
            '-',
            lpad((floor(random() * 1000000)::integer)::text, 6, '0')
        )
    ),
    CHECK (risk_rating >= 0 AND risk_rating <= 10)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    vendor_id INTEGER REFERENCES vendors(vendor_id),
    sku TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    description TEXT,
    category TEXT NOT NULL,
    weight_grams INTEGER NOT NULL DEFAULT 0,
    dimensions_cubic_cm NUMERIC(10,2),
    base_price NUMERIC(14,4) NOT NULL,
    cost_price NUMERIC(14,4) NOT NULL,
    primary_warehouse_address_id INTEGER REFERENCES addresses(address_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    price_signal NUMERIC(5,2) NOT NULL DEFAULT 1.00,
    product_token TEXT NOT NULL DEFAULT (
        md5(
            concat(
                'PRD-',
                to_char(clock_timestamp(), 'YYMMDDHH24MISS'),
                '-',
                lpad((floor(random() * 999999)::integer)::text, 6, '0')
            )
        )
    ),
    metadata JSON,
    CHECK (base_price >= 0 AND cost_price >= 0 AND base_price >= cost_price)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    warehouse_location TEXT NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    minimum_safety_stock INTEGER NOT NULL DEFAULT 0,
    last_stock_take_at TIMESTAMPTZ,
    restock_lead_time_days INTEGER NOT NULL DEFAULT 0,
    replenishment_notes TEXT,
    availability_score NUMERIC(5,2) NOT NULL DEFAULT 1.00,
    restock_plan TEXT,
    CHECK (
        quantity_on_hand >= 0 AND
        quantity_reserved >= 0 AND
        minimum_safety_stock >= 0 AND
        quantity_on_hand + quantity_reserved >= minimum_safety_stock AND
        restock_lead_time_days >= 0
    )
);

CREATE TABLE product_promotions (
    promotion_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    promotion_code TEXT NOT NULL UNIQUE,
    description TEXT,
    valid_from TIMESTAMPTZ NOT NULL,
    valid_until TIMESTAMPTZ NOT NULL,
    discount_type TEXT NOT NULL,
    discount_value NUMERIC(10,4) NOT NULL,
    usage_limit INTEGER DEFAULT 0,
    times_used INTEGER DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    conditions JSON,
    promotion_signature TEXT NOT NULL DEFAULT (
        concat(
            'PROMO-',
            to_char(date_trunc('second', now()), 'YYMMDDHH24MISS'),
            '-',
            lpad((floor(random() * 10000)::integer)::text, 4, '0')
        )
    ),
    CHECK (
        discount_type IN ('percentage', 'fixed_amount') AND
        discount_value >= 0 AND
        usage_limit >= 0 AND
        times_used >= 0 AND
        valid_until > valid_from
    )
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_reference TEXT NOT NULL DEFAULT (
        concat(
            'ORD-',
            to_char(date_trunc('second', now()), 'YYYYMMDDHH24MISS'),
            '-',
            lpad((floor(random() * 1000000)::integer)::text, 6, '0')
        )
    ),
    status TEXT NOT NULL DEFAULT 'pending',
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    fulfillment_priority INTEGER NOT NULL DEFAULT 3,
    delivery_window_start TIMESTAMPTZ,
    delivery_window_end TIMESTAMPTZ,
    special_instructions TEXT,
    total_items INTEGER NOT NULL DEFAULT 0,
    total_invoiced NUMERIC(16,4) NOT NULL DEFAULT 0,
    platform TEXT NOT NULL DEFAULT 'web',
    exported BOOLEAN NOT NULL DEFAULT FALSE,
    contract_terms JSON,
    CHECK (
        status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled') AND
        total_items >= 0 AND
        total_invoiced >= 0 AND
        fulfillment_priority BETWEEN 1 AND 5 AND
        (delivery_window_end IS NULL OR delivery_window_end >= delivery_window_start)
    )
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(14,4) NOT NULL,
    tax_amount NUMERIC(14,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,4) NOT NULL DEFAULT 0,
    total_line_amount NUMERIC(16,4) NOT NULL DEFAULT 0,
    fulfillment_status TEXT NOT NULL DEFAULT 'awaiting',
    line_notes TEXT,
    line_reference TEXT NOT NULL DEFAULT (
        concat(
            'LREF-',
            to_char(clock_timestamp(), 'YYMMDDHH24MISS'),
            '-',
            lpad((floor(random() * 1000000)::integer)::text, 6, '0')
        )
    ),
    CHECK (
        quantity > 0 AND
        unit_price >= 0 AND
        tax_amount >= 0 AND
        discount_amount >= 0 AND
        total_line_amount >= 0 AND
        total_line_amount = (unit_price * quantity) + tax_amount - discount_amount AND
        fulfillment_status IN ('awaiting', 'allocated', 'picked', 'packed', 'shipped', 'returned')
    )
);

CREATE TABLE order_status_history (
    history_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    status TEXT NOT NULL,
    status_note TEXT,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    changed_by INTEGER REFERENCES customers(customer_id),
    CHECK (status IN ('pending', 'confirmed', 'processing', 'shipped', 'delivered', 'cancelled', 'returned'))
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    shipped_at TIMESTAMPTZ,
    estimated_arrival_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    carrier TEXT NOT NULL,
    tracking_code TEXT,
    ship_from_address_id INTEGER REFERENCES addresses(address_id),
    ship_to_address_id INTEGER REFERENCES addresses(address_id),
    shipment_status TEXT NOT NULL DEFAULT 'pending',
    special_instructions TEXT,
    created_by INTEGER REFERENCES customers(customer_id),
    shipment_token TEXT NOT NULL DEFAULT (
        concat(
            'SHIP-',
            to_char(date_trunc('second', now()), 'YYYYMMDDHH24MISS'),
            '-',
            lpad((floor(random() * 100000)::integer)::text, 6, '0')
        )
    ),
    CHECK (
        shipment_status IN ('pending', 'in_transit', 'delivered', 'returned', 'cancelled') AND
        (estimated_arrival_at IS NULL OR (delivered_at IS NULL OR delivered_at >= estimated_arrival_at))
    )
);

CREATE TABLE returns (
    return_id SERIAL PRIMARY KEY,
    order_item_id INTEGER NOT NULL REFERENCES order_items(order_item_id),
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    return_reason TEXT NOT NULL,
    returned_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    refund_amount NUMERIC(16,4) NOT NULL DEFAULT 0,
    return_status TEXT NOT NULL DEFAULT 'initiated',
    return_authorization_code TEXT NOT NULL DEFAULT (
        concat(
            'RET-',
            to_char(clock_timestamp(), 'YYMMDDHH24MISS'),
            '-',
            lpad((floor(random() * 100000)::integer)::text, 6, '0')
        )
    ),
    resolution_notes TEXT,
    CHECK (
        refund_amount >= 0 AND
        return_status IN ('initiated', 'received', 'inspected', 'refunded', 'denied')
    )
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    customer_id INTEGER REFERENCES customers(customer_id),
    payment_method TEXT NOT NULL,
    amount NUMERIC(14,4) NOT NULL,
    currency TEXT NOT NULL DEFAULT 'USD',
    authorized_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    settled_at TIMESTAMPTZ,
    transaction_reference TEXT,
    is_refunded BOOLEAN NOT NULL DEFAULT FALSE,
    refund_amount NUMERIC(14,4) NOT NULL DEFAULT 0,
    settlement_notes TEXT,
    payment_gateway_metadata JSON,
    CHECK (
        amount >= 0 AND
        refund_amount >= 0 AND
        refund_amount <= amount
    )
);

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    entity_name TEXT NOT NULL,
    entity_id INTEGER NOT NULL,
    action_taken TEXT NOT NULL,
    performed_by INTEGER REFERENCES customers(customer_id),
    performed_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    details JSON,
    additional_context TEXT,
    severity TEXT NOT NULL DEFAULT 'informational',
    source_system TEXT NOT NULL DEFAULT 'application',
    CHECK (severity IN ('informational', 'warning', 'critical'))
);

CREATE TABLE audit_events (
    audit_event_id SERIAL PRIMARY KEY,
    audit_id INTEGER NOT NULL REFERENCES audit_trail(audit_id),
    event_type TEXT NOT NULL,
    event_payload JSON,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT (
        date_trunc('second', now() AT TIME ZONE 'UTC')
    ),
    event_signature TEXT NOT NULL DEFAULT (
        concat(
            'EVT-',
            to_char(date_trunc('second', now()), 'YYMMDDHH24MISS'),
            '-',
            lpad((floor(random() * 999999)::integer)::text, 6, '0')
        )
    ),
    CHECK (event_type IN ('create', 'update', 'delete', 'notify'))
);

CREATE INDEX idx_customers_status_created_at ON customers (status, created_at DESC);

CREATE INDEX idx_products_category_active ON products (category, is_active);

CREATE INDEX idx_orders_customer_ordered_at ON orders (customer_id, ordered_at DESC);

CREATE INDEX idx_order_items_product_quantity ON order_items (product_id, quantity);

CREATE INDEX idx_shipments_status_carrier ON shipments (shipment_status, carrier);

CREATE INDEX idx_payments_order_amount ON payments (order_id, amount DESC);

CREATE INDEX idx_inventory_availability ON inventory (warehouse_location) WHERE quantity_on_hand > 0;

CREATE INDEX idx_returns_status_refund ON returns (return_status, refund_amount);

CREATE INDEX idx_audit_trail_entity ON audit_trail (entity_name, performed_at DESC);

GRANT SELECT, INSERT, UPDATE ON TABLE addresses TO fulfillment_agent;
GRANT SELECT ON TABLE addresses TO analytics_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO fulfillment_agent;
GRANT SELECT ON TABLE customers TO analytics_reader;
GRANT SELECT, INSERT ON TABLE products TO fulfillment_agent;
GRANT SELECT ON TABLE products TO analytics_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory TO fulfillment_agent;
GRANT SELECT ON TABLE product_promotions TO fulfillment_agent;
GRANT SELECT ON TABLE order_items TO fulfillment_agent;
GRANT SELECT, INSERT ON TABLE orders TO fulfillment_agent;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO fulfillment_agent;
GRANT SELECT, INSERT, UPDATE ON TABLE payments TO fulfillment_agent;
GRANT SELECT ON TABLE payments TO analytics_reader;
GRANT SELECT, INSERT ON TABLE returns TO fulfillment_agent;
GRANT SELECT ON TABLE returns TO analytics_reader;
GRANT SELECT, INSERT ON TABLE audit_trail TO fulfillment_agent;
GRANT SELECT ON TABLE audit_trail TO analytics_reader;
GRANT SELECT ON TABLE audit_events TO fulfillment_agent;
GRANT SELECT ON TABLE audit_events TO analytics_reader;

GRANT USAGE ON SCHEMA public TO fulfillment_agent;
GRANT USAGE ON SCHEMA public TO analytics_reader;

GRANT EXECUTE ON FUNCTION length(TEXT) TO fulfillment_agent;
GRANT EXECUTE ON FUNCTION length(TEXT) TO analytics_reader;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO fulfillment_agent;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO fulfillment_agent;