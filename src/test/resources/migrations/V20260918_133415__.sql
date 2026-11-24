DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS reporting_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY,
    category_code VARCHAR(50) NOT NULL,
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uk_categories_code UNIQUE (category_code)
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(30) NOT NULL DEFAULT 'STANDARD',
    account_balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    metadata JSON,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uk_customers_email UNIQUE (email)
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY,
    category_id INT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) NOT NULL DEFAULT 0.000,
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT uk_products_sku UNIQUE (sku)
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY,
    product_id INT NOT NULL,
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT pk_inventory PRIMARY KEY (inventory_id),
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT uk_inventory_product_warehouse UNIQUE (product_id, warehouse_code)
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY,
    customer_id INT NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    payment_reference VARCHAR(150),
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_line_amount NUMERIC(14, 2) NOT NULL,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values JSON,
    new_values JSON,
    CONSTRAINT pk_audit_logs PRIMARY KEY (log_id)
);

CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_inventory_warehouse ON inventory (warehouse_code);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_date ON orders (order_date);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs (log_timestamp);

GRANT CONNECT ON DATABASE postgres TO app_service_user;
GRANT CONNECT ON DATABASE postgres TO reporting_user;

GRANT USAGE ON SCHEMA public TO app_service_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_service_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_service_user;

GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE inventory TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user