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
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    uuid UUID DEFAULT gen_random_uuid() UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    preferences JSON DEFAULT '{"newsletter": true, "theme": "light"}'::json,
    loyalty_points INT DEFAULT 0,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    CONSTRAINT chk_credit_limit CHECK (credit_limit >= 0.00)
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    release_date DATE,
    specifications JSON DEFAULT '{}'::json,
    search_vector TEXT
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT UNIQUE,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    max_capacity INT NOT NULL DEFAULT 1000,
    warehouse_location VARCHAR(50) NOT NULL,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_reference VARCHAR(64) NOT NULL UNIQUE,
    customer_id INT REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    subtotal_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    internal_notes TEXT
);

CREATE TABLE order_items (
    item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity_ordered INT NOT NULL,
    unit_price_at_purchase NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    total_item_price NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_username VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(50) NOT NULL,
    record_id INT,
    payload_snapshot JSON DEFAULT '{}'::json,
    ip_address VARCHAR(45)
);

ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM inventory_manager;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM sales_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON inventory, products, categories TO inventory_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO sales_analyst;

INSERT INTO categories (category_code, category_name, description, metadata) 
VALUES ('CAT-ELE-001', 'Electronics', 'Electronic devices and accessories', '{"aisle": "A1", "temperature_controlled": false}'::json);

INSERT INTO categories (category_code, category_name, description, metadata) 
VALUES ('CAT-APP-002', 'Apparel', 'Clothing and garments', '{"aisle": "B2", "temperature_controlled": false}'::json);

INSERT INTO categories (category_code, category_name, description, metadata) 
VALUES ('CAT-HOM-003', 'Home & Kitchen', 'Household goods and kitchen appliances', '{"aisle": "C3", "temperature_controlled": true}'::json);

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, credit_limit) 
VALUES ('John', 'Doe', 'john.doe.migration@example.com', '+1-555-019-2831', '1985-04-12', 2500.00);

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, credit_limit) 
VALUES ('Jane', 'Smith', 'jane.smith.migration@example.com', '+1-555-019-8822', '1990-09-24', 5000.00);

INSERT INTO products (sku, product_name, category_id, unit_price, cost_price, weight_kg, dimensions, specifications) 
VALUES ('SKU-ELEC-991', 'Ultra HD Smart Television 55-inch', 1, 699.99, 450.00, 14.50, '120x70x10 cm', '{"resolution": "4K", "smart_tv": true, "refresh_rate": "120Hz"}'::json);

INSERT INTO products (sku, product_name, category_id, unit_price, cost_price, weight_kg, dimensions, specifications) 
VALUES ('SKU-ELEC-992', 'Wireless Noise-Canceling Headphones', 1, 199.99, 90.00, 0.35, '20x18x8 cm', '{"battery_life": "30h", "bluetooth": "5.2"}'::json);

INSERT INTO products (sku, product_name, category_id, unit_price, cost_price, weight_kg, dimensions, specifications) 
VALUES ('SKU-APP-101', 'Merino Wool Thermal Pullover', 2, 89.99, 35.00, 0.45, 'Standard', '{"material": "100% Merino Wool", "wash": "Machine Washable"}'::json);

INSERT INTO inventory (product_id, quantity_on_hand, quantity_reserved, reorder_threshold, max_capacity, warehouse_location, last_restock_date) 
VALUES (1, 150, 12, 20, 500, 'WH-NORTH-BAY-1', CURRENT_TIMESTAMP);

INSERT INTO inventory (product_id, quantity_on_hand, quantity_reserved, reorder_threshold, max_capacity, warehouse_location, last_restock_date) 
VALUES (2, 300, 45, 50, 1000, 'WH-NORTH-BAY-2', CURRENT_TIMESTAMP);

INSERT INTO inventory (product_id, quantity_on_hand, quantity_reserved, reorder_threshold, max_capacity, warehouse_location, last_restock_date) 
VALUES (3, 85, 5, 15, 300, 'WH-SOUTH-BAY-1', CURRENT_TIMESTAMP);

INSERT INTO orders (order_reference, customer_id, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address, internal_notes) 
VALUES ('ORD-2023-1001', 1, 'PROCESSING', 899.98, 72.00, 15.00, 986.98, '123 Elm Street, Springfield, IL 62701', '123 Elm Street, Springfield, IL 62701', 'Express shipping requested');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_purchase, discount_applied, total_item_price, fulfillment_status) 
VALUES (1, 1, 1, 699.99, 0.00, 699.99, 'PROCESSING');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price_at_purchase, discount_applied, total_item_price, fulfillment_status) 
VALUES (1, 2, 1, 199.99, 0.00, 199.99, 'PROCESSING');

INSERT INTO audit_logs (actor_username, action_type, target_table, record_id, payload_snapshot, ip_address) 
VALUES ('migration_admin', 'INITIAL_SCHEMA_CREATION', 'system_global', 0, '{"version": "1.0.0", "status": "completed"}'::json, '127.0.0.1')