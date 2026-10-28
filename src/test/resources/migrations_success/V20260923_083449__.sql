DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_app;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    is_staff BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
    lockout_until TIMESTAMP WITH TIME ZONE,
    password_changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    profile_metadata JSONB DEFAULT '{}'::jsonb NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    CONSTRAINT chk_app_users_email CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_app_users_failed_attempts CHECK (failed_login_attempts >= 0)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER,
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(120) NOT NULL UNIQUE,
    category_description TEXT,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_categories_display_order CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL,
    product_sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    regular_price NUMERIC(12, 4) NOT NULL,
    sale_price NUMERIC(12, 4),
    cost_price NUMERIC(12, 4),
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    low_stock_threshold INTEGER DEFAULT 10 NOT NULL,
    is_taxable BOOLEAN DEFAULT TRUE NOT NULL,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    weight_kg NUMERIC(8, 3),
    length_cm NUMERIC(8, 2),
    width_cm NUMERIC(8, 2),
    height_cm NUMERIC(8, 2),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    product_attributes JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_products_regular_price CHECK (regular_price >= 0.0000),
    CONSTRAINT chk_products_sale_price CHECK (sale_price IS NULL OR sale_price >= 0.0000),
    CONSTRAINT chk_products_cost_price CHECK (cost_price IS NULL OR cost_price >= 0.0000),
    CONSTRAINT chk_products_qty CHECK (quantity_in_stock >= 0),
    CONSTRAINT chk_products_tax CHECK (tax_rate >= 0.00 AND tax_rate <= 100.00)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    subtotal_amount NUMERIC(14, 4) NOT NULL,
    tax_amount NUMERIC(14, 4) NOT NULL,
    shipping_amount NUMERIC(14, 4) NOT NULL,
    discount_amount NUMERIC(14, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(14, 4) NOT NULL,
    shipping_method VARCHAR(100),
    shipping_carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    billing_first_name VARCHAR(100) NOT NULL,
    billing_last_name VARCHAR(100) NOT NULL,
    billing_address_line1 VARCHAR(255) NOT NULL,
    billing_address_line2 VARCHAR(255),
    billing_city VARCHAR(100) NOT NULL,
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20) NOT NULL,
    billing_country VARCHAR(100) NOT NULL,
    shipping_first_name VARCHAR(100) NOT NULL,
    shipping_last_name VARCHAR(100) NOT NULL,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    payment_method VARCHAR(100),
    payment_transaction_id VARCHAR(255),
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    cancelled_at TIMESTAMP WITH TIME ZONE,
    cancellation_reason TEXT,
    order_notes TEXT,
    CONSTRAINT chk_orders_subtotal CHECK (subtotal_amount >= 0.0000),
    CONSTRAINT chk_orders_tax CHECK (tax_amount >= 0.0000),
    CONSTRAINT chk_orders_shipping CHECK (shipping_amount >= 0.0000),
    CONSTRAINT chk_orders_discount CHECK (discount_amount >= 0.0000),
    CONSTRAINT chk_orders_total CHECK (total_amount >= 0.0000)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(12, 4) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'Unfulfilled' NOT NULL,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT chk_order_items_qty CHECK (quantity > 0),
    CONSTRAINT chk_order_items_price CHECK (unit_price >= 0.0000),
    CONSTRAINT chk_order_items_tax CHECK (tax_rate >= 0.00 AND tax_rate <= 100.00),
    CONSTRAINT chk_order_items_tax_amt CHECK (tax_amount >= 0.0000),
    CONSTRAINT chk_order_items_discount CHECK (discount_amount >= 0.0000),
    CONSTRAINT chk_order_items_total CHECK (total_amount >= 0.0000)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    action_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE categories 
    ADD CONSTRAINT fk_categories_parent 
    FOREIGN KEY (parent_category_id) 
    REFERENCES categories (category_id);

ALTER TABLE products 
    ADD CONSTRAINT fk_products_category 
    FOREIGN KEY (category_id) 
    REFERENCES categories (category_id);

ALTER TABLE orders 
    ADD CONSTRAINT fk_orders_user 
    FOREIGN KEY (user_id) 
    REFERENCES app_users (user_id);

ALTER TABLE order_items 
    ADD CONSTRAINT fk_order_items_order 
    FOREIGN KEY (order_id) 
    REFERENCES orders (order_id);

ALTER TABLE order_items 
    ADD CONSTRAINT fk_order_items_product 
    FOREIGN KEY (product_id) 
    REFERENCES products (product_id);

ALTER TABLE audit_logs 
    ADD CONSTRAINT fk_audit_logs_user 
    FOREIGN KEY (user_id) 
    REFERENCES app_users (user_id);

ALTER TABLE app_users ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE app_users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE products ADD COLUMN internal_notes TEXT;

GRANT ALL PRIVILEGES ON TABLE app_users TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app;

GRANT SELECT ON TABLE app_users TO migration_readonly;
GRANT SELECT ON TABLE categories TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;