-- ============================================================
-- COMPLEX MIGRATION: Multi-Tenant E-Commerce Platform Schema
-- PostgreSQL 16 Compatible
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING USERS (IF EXIST) AND RECREATE
-- ============================================================

DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite_user;
CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_analytics_user;
CREATE ROLE app_analytics_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_account;
CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- SECTION 2: DROP EXISTING TABLES (IF EXIST) IN CORRECT ORDER
-- ============================================================

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_reviews CASCADE;
DROP TABLE IF EXISTS product_inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS tenants CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ============================================================
-- SECTION 3: CREATE TABLES
-- ============================================================

CREATE TABLE tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_name VARCHAR(255) NOT NULL,
    tenant_slug VARCHAR(100) NOT NULL UNIQUE,
    subscription_plan VARCHAR(50) NOT NULL DEFAULT 'free',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    max_users_allowed INTEGER NOT NULL DEFAULT 5,
    contact_email VARCHAR(320) NOT NULL,
    contact_phone_number VARCHAR(30),
    billing_address_line_one VARCHAR(255),
    billing_address_line_two VARCHAR(255),
    billing_city VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country_code CHAR(2),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    first_name VARCHAR(150) NOT NULL,
    last_name VARCHAR(150) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    hashed_password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points_balance INTEGER NOT NULL DEFAULT 0,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    last_login_timestamp TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_label VARCHAR(50) NOT NULL DEFAULT 'home',
    recipient_full_name VARCHAR(255) NOT NULL,
    street_address_line_one VARCHAR(255) NOT NULL,
    street_address_line_two VARCHAR(255),
    city_name VARCHAR(150) NOT NULL,
    state_or_province VARCHAR(150),
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default_shipping BOOLEAN NOT NULL DEFAULT FALSE,
    is_default_billing BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_name VARCHAR(200) NOT NULL,
    category_description TEXT,
    display_order_position INTEGER NOT NULL DEFAULT 0,
    is_visible_to_customers BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    category_id BIGINT REFERENCES categories(category_id),
    product_sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    weight_in_grams INTEGER,
    is_digital_product BOOLEAN NOT NULL DEFAULT FALSE,
    is_active_for_sale BOOLEAN NOT NULL DEFAULT TRUE,
    average_customer_rating NUMERIC(3, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE product_inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_location_code VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_threshold_level INTEGER NOT NULL DEFAULT 10,
    last_restocked_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    star_rating_value SMALLINT NOT NULL DEFAULT 5,
    review_title VARCHAR(255),
    review_body_text TEXT,
    is_verified_purchase BOOLEAN NOT NULL DEFAULT FALSE,
    helpful_votes_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    order_reference_number VARCHAR(100) NOT NULL UNIQUE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_cost_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    payment_method_type VARCHAR(50),
    order_placed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    delivered_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    line_item_total_amount NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    performed_by_user VARCHAR(255) NOT NULL,
    action_performed_type VARCHAR(100) NOT NULL,
    affected_table_name VARCHAR(100) NOT NULL,
    affected_record_id BIGINT,
    change_description_text TEXT,
    ip_address_string VARCHAR(45),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ============================================================
-- SECTION 4: GRANT SCHEMA USAGE PRIVILEGES
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_readonly_user;
GRANT USAGE ON SCHEMA public TO app_readwrite_user;
GRANT USAGE ON SCHEMA public TO app_analytics_user;
GRANT USAGE ON SCHEMA public TO app_service_account;

-- ============================================================
-- SECTION 5: GRANT TABLE-LEVEL PERMISSIONS - READONLY USER
-- ============================================================

GRANT SELECT ON tenants TO app_readonly_user;
GRANT SELECT ON customers TO app_readonly_user;
GRANT SELECT ON customer_addresses TO app_readonly_user;
GRANT SELECT ON categories TO app_readonly_user;
GRANT SELECT ON products TO app_readonly_user;
GRANT SELECT ON product_inventory TO app_readonly_user;
GRANT SELECT ON product_reviews TO app_readonly_user;
GRANT SELECT ON orders TO app_readonly_user;
GRANT SELECT ON order_items TO app_readonly_user;
GRANT SELECT ON audit_logs TO app_readonly_user;

-- ============================================================
-- SECTION 6: GRANT TABLE-LEVEL PERMISSIONS - READWRITE USER
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON tenants TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_inventory TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_reviews TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_user;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

-- ============================================================
-- SECTION 7: GRANT TABLE-LEVEL PERMISSIONS - ANALYTICS USER
-- ============================================================

GRANT SELECT ON products TO app_analytics_user;
GRANT SELECT ON product_reviews TO app_analytics_user;
GRANT SELECT ON orders TO app_analytics_user;
GRANT SELECT ON order_items TO app_analytics_user;
GRANT SELECT ON customers TO app_analytics_user;

-- ============================================================
-- SECTION 8: GRANT TABLE-LEVEL PERMISSIONS - SERVICE ACCOUNT
-- ============================================================

GRANT SELECT, INSERT, UPDATE ON orders TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_service_account;
GRANT SELECT, UPDATE ON product_inventory TO app_service_account;
GRANT SELECT ON products TO app_service_account;
GRANT INSERT ON audit_logs TO app_service_account;

-- ============================================================
-- SECTION 9: ALTER TABLE OWNERSHIP (AUTOCOMMIT-SAFE OPERATIONS)
-- ============================================================

ALTER TABLE tenants OWNER TO app_admin_user;
ALTER TABLE customers OWNER TO app_admin_user;
ALTER TABLE customer_addresses OWNER TO app_admin_user;
ALTER TABLE categories OWNER TO app_admin_user;
ALTER TABLE products OWNER TO app_admin_user;
ALTER TABLE product_inventory OWNER TO app_admin_user;
ALTER TABLE product_reviews OWNER TO app_admin_user;
ALTER TABLE orders OWNER TO app_admin_user;
ALTER TABLE order_items OWNER TO app_admin_user;
ALTER TABLE audit_logs OWNER TO app_admin_user;

-- ============================================================
-- SECTION 10: CREATE PERFORMANCE INDEXES
-- ============================================================

CREATE INDEX idx_customers_tenant_id ON customers (tenant_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses (customer_id);
CREATE INDEX idx_categories_tenant_id ON categories (tenant_id);
CREATE INDEX idx_categories_parent_category_id ON categories (parent_category_id);
CREATE INDEX idx_products_tenant_id ON products (tenant_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_product_inventory_product_id ON product_inventory (product_id);
CREATE INDEX idx_product_reviews_product_id ON product_reviews (product_id);
CREATE INDEX idx_product_reviews_customer_id ON product_reviews (customer_id);
CREATE INDEX idx_orders_tenant_id ON orders (tenant_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_logs_tenant_id ON audit_logs (tenant_id);