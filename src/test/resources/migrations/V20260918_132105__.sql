DROP ROLE IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(16) NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(128) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS shipping_addresses CASCADE;
CREATE TABLE shipping_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    recipient_name VARCHAR(255) NOT NULL,
    street_address_line_one VARCHAR(255) NOT NULL,
    street_address_line_two VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS customer_profiles CASCADE;
CREATE TABLE customer_profiles (
    customer_id BIGSERIAL PRIMARY KEY,
    uuid UUID UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    account_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    preferred_language VARCHAR(10) DEFAULT 'en-US' NOT NULL,
    birth_date DATE,
    metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS product_categories CASCADE;
CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS inventory_warehouses CASCADE;
CREATE TABLE inventory_warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) UNIQUE NOT NULL,
    warehouse_name VARCHAR(150) NOT NULL,
    location_city VARCHAR(100) NOT NULL,
    max_capacity BIGINT NOT NULL,
    current_utilization BIGINT DEFAULT 0 NOT NULL,
    is_operational BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS products CASCADE;
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_title VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 4) NOT NULL,
    cost_price NUMERIC(12, 4) NOT NULL,
    weight_grams NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS warehouse_inventory CASCADE;
CREATE TABLE warehouse_inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    reserved_quantity INTEGER DEFAULT 0 NOT NULL,
    reorder_threshold INTEGER DEFAULT 10 NOT NULL,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS customer_addresses CASCADE;
CREATE TABLE customer_addresses (
    customer_id BIGINT NOT NULL,
    address_id BIGINT NOT NULL,
    address_label VARCHAR(50) DEFAULT 'Home' NOT NULL,
    PRIMARY KEY (customer_id, address_id)
);

DROP TABLE IF EXISTS orders CASCADE;
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    order_status VARCHAR(50) DEFAULT 'CREATED' NOT NULL,
    total_amount NUMERIC(14, 4) NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    customer_notes TEXT,
    internal_remarks TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    cancelled_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS order_items CASCADE;
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_ordered INTEGER NOT NULL,
    unit_sale_price NUMERIC(12, 4) NOT NULL,
    total_item_amount NUMERIC(14, 4) NOT NULL,
    tax_item_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    discount_item_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS payments CASCADE;
CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    payment_gateway VARCHAR(50) NOT NULL,
    gateway_transaction_id VARCHAR(255) UNIQUE NOT NULL,
    payment_amount NUMERIC(14, 4) NOT NULL,
    currency_code CHAR(3) DEFAULT 'USD' NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'AUTHORIZED' NOT NULL,
    failure_reason TEXT,
    processed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_log TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_addresses TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_profiles TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_warehouses TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouse_inventory TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_addresses TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payments TO migration_app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user