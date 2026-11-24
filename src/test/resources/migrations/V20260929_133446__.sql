DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS coupons;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

DROP USER IF EXISTS ecommerce_admin;
DROP USER IF EXISTS ecommerce_app;
DROP USER IF EXISTS ecommerce_analyst;

CREATE USER ecommerce_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ecommerce_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ecommerce_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_category_name CHECK (char_length(category_name) >= 2)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE RESTRICT,
    price_amount NUMERIC(12, 2) NOT NULL,
    compare_at_price_amount NUMERIC(12, 2),
    cost_amount NUMERIC(12, 2),
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    height_cm NUMERIC(8, 2) DEFAULT 0.00,
    width_cm NUMERIC(8, 2) DEFAULT 0.00,
    depth_cm NUMERIC(8, 2) DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'draft',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_products_price CHECK (price_amount >= 0.00),
    CONSTRAINT chk_products_compare_price CHECK (compare_at_price_amount IS NULL OR compare_at_price_amount >= 0.00),
    CONSTRAINT chk_products_cost CHECK (cost_amount IS NULL OR cost_amount >= 0.00),
    CONSTRAINT chk_products_dimensions CHECK (weight_kg >= 0.000 AND height_cm >= 0.00 AND width_cm >= 0.00 AND depth_cm >= 0.00),
    CONSTRAINT chk_products_status CHECK (status IN ('draft', 'published', 'archived'))
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_stocked_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_inventory_qty CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0),
    CONSTRAINT chk_inventory_reserved_limit CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    billing_street VARCHAR(255) NOT NULL,
    billing_city VARCHAR(100) NOT NULL,
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20) NOT NULL,
    billing_country VARCHAR(100) NOT NULL,
    shipping_street VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_customer_email CHECK (email LIKE '%@%'),
    CONSTRAINT chk_customer_points CHECK (loyalty_points >= 0)
);

CREATE TABLE coupons (
    coupon_id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    discount_type VARCHAR(20) NOT NULL,
    discount_value NUMERIC(12, 2) NOT NULL,
    min_purchase_amount NUMERIC(12, 2) DEFAULT 0.00,
    max_discount_amount NUMERIC(12, 2),
    starts_at TIMESTAMP NOT NULL,
    expires_at TIMESTAMP NOT NULL,
    usage_limit INTEGER,
    usage_count INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_coupon_code CHECK (char_length(code) >= 3),
    CONSTRAINT chk_coupon_type CHECK (discount_type IN ('percentage', 'fixed_amount')),
    CONSTRAINT chk_coupon_value CHECK (discount_value > 0.00),
    CONSTRAINT chk_coupon_dates CHECK (expires_at > starts_at)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    coupon_id BIGINT REFERENCES coupons(coupon_id) ON DELETE RESTRICT,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) NOT NULL DEFAULT 'USD',
    shipping_method VARCHAR(100),
    tracking_number VARCHAR(100),
    notes TEXT,
    placed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_order_amounts CHECK (subtotal_amount >= 0.00 AND shipping_amount >= 0.00 AND tax_amount >= 0.00 AND discount_amount >= 0.00 AND total_amount >= 0.00),
    CONSTRAINT chk_order_status CHECK (status IN ('pending', 'processing', 'completed', 'cancelled', 'refunded'))
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    sku VARCHAR(50) NOT NULL,
    price_amount NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_order_item_qty CHECK (quantity > 0),
    CONSTRAINT chk_order_item_amounts CHECK (price_amount >= 0.00 AND discount_amount >= 0.00 AND tax_amount >= 0.00 AND total_amount >= 0.00)
);

CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_gateway VARCHAR(100) NOT NULL,
    transaction_reference VARCHAR(255) NOT NULL UNIQUE,
    payment_method VARCHAR(50) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    error_message TEXT,
    processed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_payment_amount CHECK (amount >= 0.00),
    CONSTRAINT chk_payment_status CHECK (status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded'))
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) NOT NULL,
    estimated_delivery DATE,
    actual_delivery DATE,
    status VARCHAR(50) NOT NULL,
    shipped_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_shipment_status CHECK (status IN ('manifest', 'shipped', 'in_transit', 'delivered', 'failed'))
);

CREATE TABLE reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    title VARCHAR(255),
    comment TEXT,
    is_approved BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_review_rating CHECK (rating >= 1 AND rating <= 5)
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO ecommerce_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO ecommerce_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE coupons TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payments TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE reviews TO ecommerce_app;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO ecommerce_app;

GRANT SELECT ON TABLE categories TO ecommerce_analyst;
GRANT SELECT ON TABLE products TO ecommerce_analyst;
GRANT SELECT ON TABLE inventory TO ecommerce_analyst;
GRANT SELECT ON TABLE customers TO ecommerce_analyst;
GRANT SELECT ON TABLE coupons TO ecommerce_analyst;
GRANT SELECT ON TABLE orders TO ecommerce_analyst;
GRANT SELECT ON TABLE order_items TO ecommerce_analyst;
GRANT SELECT ON TABLE payments TO ecommerce_analyst;
GRANT SELECT ON TABLE shipments TO ecommerce_analyst;
GRANT SELECT ON TABLE reviews TO ecommerce_analyst;