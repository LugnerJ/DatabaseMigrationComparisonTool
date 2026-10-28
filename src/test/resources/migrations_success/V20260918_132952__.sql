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
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INT DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    preferred_language VARCHAR(10) DEFAULT 'en',
    notes TEXT
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    location_aisle VARCHAR(10),
    location_shelf VARCHAR(10),
    CONSTRAINT unique_warehouse_product UNIQUE (warehouse_code, product_id)
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 4) NOT NULL,
    tax_amount NUMERIC(14, 4) NOT NULL,
    shipping_amount NUMERIC(14, 4) NOT NULL,
    total_amount NUMERIC(14, 4) NOT NULL,
    tracking_number VARCHAR(100),
    carrier_name VARCHAR(50)
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(10, 4) DEFAULT 0.0000,
    tax_applied NUMERIC(10, 4) DEFAULT 0.0000,
    line_total NUMERIC(14, 4) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    session_info TEXT
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM inventory_manager;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM sales_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON inventory TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON products TO inventory_manager;
GRANT SELECT ON categories TO inventory_manager;
GRANT SELECT ON audit_logs TO inventory_manager;

GRANT SELECT ON orders TO sales_analyst;
GRANT SELECT ON order_items TO sales_analyst;
GRANT SELECT ON customers TO sales_analyst;
GRANT SELECT ON products TO sales_analyst;
GRANT SELECT ON categories TO sales_analyst;
GRANT SELECT ON inventory TO sales_analyst;

ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin