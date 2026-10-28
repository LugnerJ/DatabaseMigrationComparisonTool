DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 0.00 CHECK (credit_limit >= 0.00),
    preferences JSON,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE NOT NULL,
    display_order INT DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    summary TEXT,
    detailed_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    weight_kg NUMERIC(8, 3) CHECK (weight_kg >= 0.00),
    stock_quantity INT DEFAULT 0 NOT NULL CHECK (stock_quantity >= 0),
    reorder_threshold INT DEFAULT 5 NOT NULL,
    is_available BOOLEAN DEFAULT TRUE NOT NULL,
    attributes JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL CHECK (subtotal_amount >= 0.00),
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (tax_amount >= 0.00),
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (shipping_amount >= 0.00),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (discount_amount >= 0.00),
    total_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL CHECK (total_amount >= 0.00),
    internal_notes TEXT,
    ordered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    total_price NUMERIC(14, 2) NOT NULL CHECK (total_price >= 0.00),
    item_metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_username VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INT,
    old_values JSON,
    new_values JSON,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(120);
ALTER TABLE customers ALTER COLUMN last_name SET DATA TYPE VARCHAR(120);
ALTER TABLE products ALTER COLUMN product_name SET DATA TYPE VARCHAR(250);
ALTER TABLE orders ALTER COLUMN order_status SET DATA TYPE VARCHAR(60);
ALTER TABLE audit_logs ALTER COLUMN actor_username SET DATA TYPE VARCHAR(150);

ALTER TABLE customers ADD COLUMN internal_rank INT DEFAULT 1;
ALTER TABLE products ADD COLUMN promotional_tag VARCHAR(100);
ALTER TABLE orders ADD COLUMN tracking_code VARCHAR(150);
ALTER TABLE categories ADD COLUMN external_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN execution_context JSON;

ALTER TABLE customers DROP COLUMN internal_rank;
ALTER TABLE products DROP COLUMN promotional_tag;
ALTER TABLE orders DROP COLUMN tracking_code;
ALTER TABLE categories DROP COLUMN external_code;
ALTER TABLE audit_logs DROP COLUMN execution_context