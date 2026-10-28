DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    parent_category_id INT REFERENCES categories(category_id),
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    preferences JSON DEFAULT '{}'::json
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    release_date DATE,
    product_attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE NOT NULL,
    quantity_available INT NOT NULL,
    quantity_reserved INT DEFAULT 0,
    reorder_threshold INT NOT NULL,
    warehouse_location VARCHAR(100) NOT NULL,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    restock_batch_size INT DEFAULT 50,
    aisle_number SMALLINT,
    shelf_number SMALLINT
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    delivery_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    payment_method VARCHAR(50) NOT NULL,
    is_paid BOOLEAN DEFAULT FALSE,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) NOT NULL,
    product_id INT REFERENCES products(product_id) NOT NULL,
    quantity_ordered INT NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    ip_address VARCHAR(45),
    session_info TEXT
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_reader, app_writer, app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

ALTER TABLE categories OWNER TO app_admin;
ALTER TABLE customers OWNER TO app_admin;
ALTER TABLE products OWNER TO app_admin;
ALTER TABLE inventory OWNER TO app_admin;
ALTER TABLE orders OWNER TO app_admin;
ALTER TABLE order_items OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin