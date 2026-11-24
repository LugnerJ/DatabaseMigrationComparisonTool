DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS sales_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_tier VARCHAR(20) DEFAULT 'Standard',
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    preferences JSON DEFAULT '{}'::json
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    weight_grams NUMERIC(8, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    attributes JSON DEFAULT '{}'::json
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    max_stock_level INT NOT NULL DEFAULT 100,
    warehouse_location VARCHAR(50),
    last_restock_date TIMESTAMP WITH TIME ZONE,
    restock_batch_size INT DEFAULT 50,
    is_flagged_for_audit BOOLEAN DEFAULT FALSE,
    inventory_notes TEXT
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    delivery_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    payment_method VARCHAR(50),
    payment_reference VARCHAR(100),
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    fulfillment_status VARCHAR(30) DEFAULT 'Unfulfilled',
    return_reason TEXT,
    item_metadata JSON DEFAULT '{}'::json
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT '{}'::json,
    new_values JSON DEFAULT '{}'::json,
    session_info JSON DEFAULT '{}'::json,
    client_address VARCHAR(45)
);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO inventory_manager;
GRANT CONNECT ON DATABASE postgres TO sales_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON inventory, products, categories TO inventory_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;

GRANT SELECT ON customers, orders, order_items, products, categories, inventory TO sales_analyst;

REVOKE INSERT, UPDATE, DELETE ON orders FROM sales_analyst;
REVOKE INSERT, UPDATE, DELETE ON customers FROM sales_analyst;

ALTER TABLE categories ALTER COLUMN category_name SET NOT NULL;
ALTER TABLE customers ALTER COLUMN email SET NOT NULL;
ALTER TABLE products ALTER COLUMN sku SET NOT NULL;
ALTER TABLE inventory ALTER COLUMN quantity_on_hand SET DEFAULT 0;
ALTER TABLE orders ALTER COLUMN order_status SET DEFAULT 'Pending';
ALTER TABLE order_items ALTER COLUMN quantity SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN performed_at SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin