DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS suppliers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150),
    contact_title VARCHAR(100),
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    fax_number VARCHAR(50),
    website_url VARCHAR(255),
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    payment_terms VARCHAR(100) DEFAULT 'Net 30',
    account_balance NUMERIC(15, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE,
    internal_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    icon_url VARCHAR(255),
    display_order INTEGER DEFAULT 0,
    is_visible BOOLEAN DEFAULT TRUE,
    meta_title VARCHAR(150),
    meta_description VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    supplier_id BIGINT NOT NULL REFERENCES suppliers(supplier_id),
    category_id BIGINT NOT NULL REFERENCES categories(category_id),
    sku_code VARCHAR(100) NOT NULL UNIQUE,
    upc_code VARCHAR(12) UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    brand_name VARCHAR(100),
    short_description VARCHAR(500),
    long_description TEXT,
    cost_price NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    retail_price NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    discount_price NUMERIC(15, 4) DEFAULT 0.0000,
    tax_rate NUMERIC(5, 2) DEFAULT 19.00,
    weight_kg NUMERIC(10, 3) DEFAULT 0.000,
    dimensions_length_cm NUMERIC(10, 2) DEFAULT 0.00,
    dimensions_width_cm NUMERIC(10, 2) DEFAULT 0.00,
    dimensions_height_cm NUMERIC(10, 2) DEFAULT 0.00,
    is_discontinued BOOLEAN DEFAULT FALSE,
    minimum_stock_level INTEGER DEFAULT 5,
    reorder_quantity INTEGER DEFAULT 20,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    mobile_number VARCHAR(50),
    date_of_birth DATE,
    gender VARCHAR(20),
    billing_street VARCHAR(255) NOT NULL,
    billing_city VARCHAR(100) NOT NULL,
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20) NOT NULL,
    billing_country VARCHAR(100) NOT NULL,
    shipping_street VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    loyalty_points INTEGER DEFAULT 0,
    is_account_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'Unpaid',
    payment_method VARCHAR(100),
    transaction_reference VARCHAR(150),
    subtotal_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    shipping_cost NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    total_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    currency VARCHAR(3) NOT NULL DEFAULT 'EUR',
    shipping_method VARCHAR(100),
    shipping_notes TEXT,
    internal_comments TEXT,
    ip_address VARCHAR(45),
    user_agent VARCHAR(255),
    ordered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    cancelled_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL,
    quantity_shipped INTEGER DEFAULT 0,
    unit_cost_price NUMERIC(15, 4) NOT NULL,
    unit_retail_price NUMERIC(15, 4) NOT NULL,
    unit_discount NUMERIC(15, 4) DEFAULT 0.0000,
    tax_rate NUMERIC(5, 2) NOT NULL DEFAULT 19.00,
    tax_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    line_total_amount NUMERIC(15, 4) NOT NULL,
    is_returned BOOLEAN DEFAULT FALSE,
    return_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) UNIQUE,
    warehouse_name VARCHAR(100) NOT NULL DEFAULT 'Main Warehouse',
    bin_location VARCHAR(50),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    quantity_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 5,
    last_stock_take_at TIMESTAMP WITH TIME ZONE,
    last_stock_take_by VARCHAR(100),
    inventory_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) UNIQUE,
    carrier_name VARCHAR(100) NOT NULL,
    service_type VARCHAR(100),
    tracking_number VARCHAR(100),
    shipping_label_url VARCHAR(255),
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    shipping_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    carrier_status_description TEXT,
    package_weight_kg NUMERIC(10, 3),
    package_length_cm NUMERIC(10, 2),
    package_width_cm NUMERIC(10, 2),
    package_height_cm NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO migration_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO migration_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO migration_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO migration_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO migration_admin;