DROP TABLE IF EXISTS transaction_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_report_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    warehouse_id UUID PRIMARY KEY,
    warehouse_code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    address_street VARCHAR(255),
    address_city VARCHAR(100) NOT NULL,
    address_state VARCHAR(100),
    address_country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    capacity_cubic_meters NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_warehouse_coordinates CHECK (
        (latitude IS NULL AND longitude IS NULL) OR
        (latitude BETWEEN -90.00000000 AND 90.00000000 AND longitude BETWEEN -180.00000000 AND 180.00000000)
    ),
    CONSTRAINT chk_warehouse_capacity CHECK (capacity_cubic_meters > 0.00)
);

CREATE TABLE suppliers (
    supplier_id UUID PRIMARY KEY,
    supplier_code VARCHAR(50) UNIQUE NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    payment_terms_days INTEGER DEFAULT 30,
    rating NUMERIC(3, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_supplier_rating CHECK (rating IS NULL OR (rating >= 0.00 AND rating <= 5.00)),
    CONSTRAINT chk_payment_terms CHECK (payment_terms_days >= 0)
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    wholesale_cost NUMERIC(12, 4) NOT NULL,
    weight_kg NUMERIC(10, 4),
    dimensions_length_cm NUMERIC(10, 2),
    dimensions_width_cm NUMERIC(10, 2),
    dimensions_height_cm NUMERIC(10, 2),
    reorder_level INTEGER DEFAULT 10,
    lead_time_days INTEGER DEFAULT 14,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_product_pricing CHECK (
        unit_price >= 0.0000 AND
        wholesale_cost >= 0.0000 AND
        (unit_price - wholesale_cost) >= ((wholesale_cost * 0.05) - 0.0001)
    ),
    CONSTRAINT chk_product_dimensions CHECK (
        (weight_kg IS NULL OR weight_kg > 0.0000) AND
        (dimensions_length_cm IS NULL OR dimensions_length_cm > 0.00) AND
        (dimensions_width_cm IS NULL OR dimensions_width_cm > 0.00) AND
        (dimensions_height_cm IS NULL OR dimensions_height_cm > 0.00)
    )
);

CREATE TABLE inventory_items (
    inventory_item_id UUID PRIMARY KEY,
    warehouse_id UUID NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    quantity_on_order INTEGER NOT NULL DEFAULT 0,
    bin_location VARCHAR(50),
    last_counted_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_warehouse_product UNIQUE (warehouse_id, product_id),
    CONSTRAINT chk_inventory_quantities CHECK (
        quantity_on_hand >= 0 AND
        quantity_reserved >= 0 AND
        quantity_on_order >= 0 AND
        quantity_on_hand >= quantity_reserved
    )
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    customer_email VARCHAR(255) NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_country VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    subtotal_amount NUMERIC(12, 4) NOT NULL,
    tax_amount NUMERIC(12, 4) NOT NULL,
    shipping_amount NUMERIC(12, 4) NOT NULL,
    total_amount NUMERIC(12, 4) NOT NULL,
    ordered_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_order_financials CHECK (
        subtotal_amount >= 0.0000 AND
        tax_amount >= 0.0000 AND
        shipping_amount >= 0.0000 AND
        total_amount = (subtotal_amount + tax_amount + shipping_amount)
    )
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_ordered INTEGER NOT NULL,
    unit_price_at_sale NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000,
    total_item_amount NUMERIC(12, 4) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_order_item_quantities CHECK (quantity_ordered > 0),
    CONSTRAINT chk_order_item_financials CHECK (
        unit_price_at_sale >= 0.0000 AND
        discount_amount >= 0.0000 AND
        tax_amount >= 0.0000 AND
        total_item_amount = ((quantity_ordered * unit_price_at_sale) - discount_amount + tax_amount)
    )
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipment_status VARCHAR(50) NOT NULL,
    estimated_delivery_at TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery_at TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(12, 4),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_shipment_dates CHECK (
        (actual_delivery_at IS NULL) OR (actual_delivery_at >= estimated_delivery_at)
    )
);

CREATE TABLE transaction_logs (
    log_id UUID PRIMARY KEY,
    transaction_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(100) NOT NULL,
    entity_id UUID NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE warehouses ADD COLUMN internal_notes TEXT;
ALTER TABLE suppliers ADD COLUMN internal_notes TEXT;

INSERT INTO warehouses (
    warehouse_id, 
    warehouse_code, 
    name, 
    address_street, 
    address_city, 
    address_state, 
    address_country, 
    postal_code, 
    latitude, 
    longitude, 
    capacity_cubic_meters, 
    internal_notes
) VALUES (
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    UPPER(SUBSTRING(MD5('WH-NORTH-01') FROM 1 FOR 10)),
    'North Regional Distribution Center',
    '123 Logistics Way Suite ' || CAST(100 + 50 * 2 AS VARCHAR),
    'Chicago',
    'IL',
    'USA',
    '60601',
    41.87810000 + (0.000123 * 4),
    -87.62980000 - (0.000456 * 2),
    (50000.00 * 1.5) + (25000.00 / 2.0),
    'Primary midwest hub. Initialized on ' || CURRENT_TIMESTAMP::text
);

INSERT INTO warehouses (
    warehouse_id, 
    warehouse_code, 
    name, 
    address_street, 
    address_city, 
    address_state, 
    address_country, 
    postal_code, 
    latitude, 
    longitude, 
    capacity_cubic_meters, 
    internal_notes
) VALUES (
    'b10fcd88-8b0a-4df7-aa5c-5aa8bc270a22',
    UPPER(SUBSTRING(MD5('WH-SOUTH-02') FROM 1 FOR 10)),
    'South Regional Distribution Center',
    '456 Fulfillment Blvd Floor ' || CAST(3 - 1 AS VARCHAR),
    'Dallas',
    'TX',
    'USA',
    '75201',
    32.77670000 + (0.000088 * 3),
    -96.79700000 - (0.000112 * 5),
    (80000.00 * 1.25) + (5000.00 / 1.5),
    'Southern regional hub with climate control. Initialized on ' || CURRENT_TIMESTAMP::text
);

INSERT INTO products (
    product_id, 
    sku, 
    name, 
    description, 
    category, 
    unit_price, 
    wholesale_cost, 
    weight_kg, 
    dimensions_length_cm, 
    dimensions_width_cm, 
    dimensions_height_cm, 
    reorder_level, 
    lead_time_days
) VALUES (
    'c21fde77-7a0a-4cf6-bb4c-4aa7bc160a33',
    'PROD-EL-001',
    'Enterprise Network Switch 24-Port',
    'High performance managed Gigabit switch. Perfect for small-to-medium enterprise backbones.',
    'Electronics',
    1250.0000,
    850.0000,
    4.2500,
    44.00,
    30.00,
    4.40,
    15,
    21
);

INSERT INTO products (
    product_id, 
    sku, 
    name, 
    description, 
    category, 
    unit_price, 
    wholesale_cost, 
    weight_kg, 
    dimensions_length_cm, 
    dimensions_width_cm, 
    dimensions_height_cm, 
    reorder_level, 
    lead_time_days
) VALUES (
    'd32fef66-6a0a-4cf5-cc3c-3aa6bc050a44',
    'PROD-EL-002',
    'Enterprise Wireless Access Point',
    'Wi-Fi 6 compatible dual-band high-density AP.',
    'Electronics',
    350.0000,
    210.0000,
    0.8500,
    20.00,
    20.00,
    3.50,
    30,
    14
);

INSERT INTO inventory_items (
    inventory_item_id, 
    warehouse_id, 
    product_id, 
    quantity_on_hand, 
    quantity_reserved, 
    quantity_on_order, 
    bin_location
) VALUES (
    'e43ffa55-5a0a-4cf4-dd2c-2aa5bc940a55',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'c21fde77-7a0a-4cf6-bb4c-4aa7bc160a33',
    150,
    25,
    50,
    'A-12-04'
);

INSERT INTO inventory_items (
    inventory_item_id, 
    warehouse_id, 
    product_id, 
    quantity_on_hand, 
    quantity_reserved, 
    quantity_on_order, 
    bin_location
) VALUES (
    'f54ffb44-4a0a-4cf3-ee1c-1aa4bc830a66',
    'b10fcd88-8b0a-4df7-aa5c-5aa8bc270a22',
    'd32fef66-6a0a-4cf5-cc3c-3aa6bc050a44',
    500,
    120,
    100,
    'B-08-11'
);

GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON transaction_logs TO migration_app_user;

GRANT SELECT ON warehouses TO migration_report_user;
GRANT SELECT ON suppliers TO migration_report_user;
GRANT SELECT ON products TO migration_report_user;
GRANT SELECT ON inventory_items TO migration_report_user;
GRANT SELECT ON orders TO migration_report_user;
GRANT SELECT ON order_items TO migration_report_user;
GRANT SELECT ON shipments TO migration_report_user;
GRANT SELECT ON transaction_logs TO migration_report_user;