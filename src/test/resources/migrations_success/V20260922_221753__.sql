-- ============================================================
-- COMPLEX MIGRATION: Multi-Tenant E-Commerce Platform Schema
-- PostgreSQL 16 Compatible
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING USERS/ROLES IF THEY EXIST
-- ============================================================

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_reporting_user;

-- ============================================================
-- SECTION 2: CREATE NEW USERS WITH SECURE PASSWORDS
-- ============================================================

CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- SECTION 3: DROP EXISTING TABLES IF THEY EXIST (Reverse Dependency Order)
-- ============================================================

DROP TABLE IF EXISTS order_item_reviews CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_inventory CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS vendors CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ============================================================
-- SECTION 4: CREATE CORE TABLES
-- ============================================================

CREATE TABLE vendors (
    vendor_id BIGSERIAL PRIMARY KEY,
    vendor_name VARCHAR(255) NOT NULL,
    vendor_email VARCHAR(320) NOT NULL UNIQUE,
    vendor_phone_number VARCHAR(50),
    vendor_tax_identification_number VARCHAR(100),
    vendor_registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    vendor_is_active_status BOOLEAN NOT NULL DEFAULT TRUE,
    vendor_commission_rate_percentage NUMERIC(5,2) DEFAULT 10.00,
    vendor_notes_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_first_name VARCHAR(150) NOT NULL,
    customer_last_name VARCHAR(150) NOT NULL,
    customer_email_address VARCHAR(320) NOT NULL UNIQUE,
    customer_hashed_password VARCHAR(255) NOT NULL,
    customer_phone_number VARCHAR(50),
    customer_date_of_birth DATE,
    customer_account_creation_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    customer_is_email_verified BOOLEAN NOT NULL DEFAULT FALSE,
    customer_loyalty_points_balance INTEGER NOT NULL DEFAULT 0,
    customer_preferred_language_code VARCHAR(10) DEFAULT 'en-US',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    address_city_name VARCHAR(150) NOT NULL,
    address_state_or_province_name VARCHAR(150),
    address_postal_code VARCHAR(20) NOT NULL,
    address_country_code VARCHAR(5) NOT NULL,
    address_is_default_shipping BOOLEAN NOT NULL DEFAULT FALSE,
    address_is_default_billing BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(200) NOT NULL,
    category_description_text TEXT,
    category_parent_id BIGINT REFERENCES categories(category_id),
    category_display_order_index INTEGER DEFAULT 0,
    category_is_visible_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    vendor_id BIGINT NOT NULL REFERENCES vendors(vendor_id) ON DELETE CASCADE,
    product_sku_code VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(500) NOT NULL,
    product_description_long_text TEXT,
    product_base_price_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    product_currency_code VARCHAR(5) NOT NULL DEFAULT 'USD',
    product_weight_in_kilograms NUMERIC(8,3),
    product_is_digital_product_flag BOOLEAN NOT NULL DEFAULT FALSE,
    product_average_rating_score NUMERIC(3,2) DEFAULT 0.00,
    product_total_reviews_count INTEGER NOT NULL DEFAULT 0,
    product_is_active_status BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    category_id BIGINT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    is_primary_category_flag BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_location_code VARCHAR(50) NOT NULL,
    quantity_available_units INTEGER NOT NULL DEFAULT 0,
    quantity_reserved_units INTEGER NOT NULL DEFAULT 0,
    reorder_threshold_level INTEGER DEFAULT 10,
    last_restocked_timestamp TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    order_status_code VARCHAR(50) NOT NULL DEFAULT 'PENDING_PAYMENT_CONFIRMATION',
    order_total_amount_before_tax NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_total_tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_total_shipping_cost NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_grand_total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_currency_code VARCHAR(5) NOT NULL DEFAULT 'USD',
    order_placed_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_estimated_delivery_date DATE,
    order_special_instructions_notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity_ordered_units INTEGER NOT NULL DEFAULT 1,
    unit_price_at_time_of_purchase NUMERIC(12,2) NOT NULL,
    line_item_subtotal_amount NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_item_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    order_item_id BIGINT NOT NULL REFERENCES order_items(order_item_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    review_rating_score_value INTEGER NOT NULL,
    review_title_text VARCHAR(255),
    review_body_text TEXT,
    review_is_verified_purchase_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    performed_by_user_name VARCHAR(150),
    affected_table_name VARCHAR(150) NOT NULL,
    affected_record_primary_key_value VARCHAR(150),
    action_type_performed VARCHAR(50) NOT NULL,
    action_detail_description_text TEXT,
    action_performed_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 5: CREATE INDEXES FOR PERFORMANCE OPTIMIZATION
-- ============================================================

CREATE INDEX idx_customers_email_address_lookup ON customers(customer_email_address);
CREATE INDEX idx_products_vendor_id_lookup ON products(vendor_id);
CREATE INDEX idx_products_sku_code_lookup ON products(product_sku_code);
CREATE INDEX idx_orders_customer_id_lookup ON orders(customer_id);
CREATE INDEX idx_orders_status_code_lookup ON orders(order_status_code);
CREATE INDEX idx_order_items_order_id_lookup ON order_items(order_id);
CREATE INDEX idx_order_items_product_id_lookup ON order_items(product_id);
CREATE INDEX idx_product_inventory_product_id_lookup ON product_inventory(product_id);
CREATE INDEX idx_audit_logs_table_name_lookup ON audit_logs(affected_table_name);

-- ============================================================
-- SECTION 6: GRANT SCHEMA-LEVEL PERMISSIONS
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_admin_user, app_readonly_user, app_readwrite_user, app_reporting_user;

-- ============================================================
-- SECTION 7: GRANT ADMIN USER FULL PRIVILEGES ON ALL TABLES
-- ============================================================

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

-- ============================================================
-- SECTION 8: GRANT READONLY USER SELECT-ONLY PRIVILEGES
-- ============================================================

GRANT SELECT ON vendors TO app_readonly_user;
GRANT SELECT ON customers TO app_readonly_user;
GRANT SELECT ON customer_addresses TO app_readonly_user;
GRANT SELECT ON categories TO app_readonly_user;
GRANT SELECT ON products TO app_readonly_user;
GRANT SELECT ON product_categories TO app_readonly_user;
GRANT SELECT ON product_inventory TO app_readonly_user;
GRANT SELECT ON orders TO app_readonly_user;
GRANT SELECT ON order_items TO app_readonly_user;
GRANT SELECT ON order_item_reviews TO app_readonly_user;

-- ============================================================
-- SECTION 9: GRANT READWRITE USER SELECT, INSERT, UPDATE PRIVILEGES
-- ============================================================

GRANT SELECT, INSERT, UPDATE ON vendors TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON product_inventory TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON order_item_reviews TO app_readwrite_user;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

-- ============================================================
-- SECTION 10: GRANT REPORTING USER SELECT-ONLY ON SPECIFIC TABLES
-- ============================================================

GRANT SELECT ON orders TO app_reporting_user;
GRANT SELECT ON order_items TO app_reporting_user;
GRANT SELECT ON products TO app_reporting_user;
GRANT SELECT ON customers TO app_reporting_user;
GRANT SELECT ON vendors TO app_reporting_user;

-- ============================================================
-- SECTION 11: REVOKE UNWANTED DEFAULT PUBLIC PRIVILEGES
-- ============================================================

REVOKE ALL ON audit_logs FROM app_readonly_user;
REVOKE ALL ON audit_logs FROM app_reporting_user;
REVOKE DELETE ON vendors FROM app_readwrite_user;
REVOKE DELETE ON customers FROM app_readwrite_user;
REVOKE DELETE ON orders FROM app_readwrite_user;