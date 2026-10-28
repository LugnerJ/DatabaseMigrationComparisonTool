DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    external_uuid UUID DEFAULT gen_random_uuid() NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    loyalty_points INT DEFAULT 0 NOT NULL,
    account_status VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    metadata JSON DEFAULT '{}'::json NOT NULL,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0 NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000 NOT NULL,
    dimensions VARCHAR(50),
    specifications JSON DEFAULT '{}'::json NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL,
    order_reference VARCHAR(64) NOT NULL UNIQUE,
    order_status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    subtotal_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    discount_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    line_total NUMERIC(14, 2) NOT NULL,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    old_state JSON DEFAULT '{}'::json NOT NULL,
    new_state JSON DEFAULT '{}'::json NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

INSERT INTO categories (category_code, category_name, description, is_active) 
VALUES ('CAT_ELEC', 'Electronics', 'Devices, gadgets, and electronic accessories of high quality', TRUE);

INSERT INTO categories (category_code, category_name, description, is_active) 
VALUES ('CAT_HOME', 'Home & Kitchen', 'Household goods, kitchen appliances, and interior decor items', TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, metadata)
VALUES ('John', 'Doe', 'john.doe.migration@example.com', '+15550192834', 150, 'ACTIVE', '{"tier": "GOLD", "preferred_language": "en_US"}'::json);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, metadata)
VALUES ('Jane', 'Smith', 'jane.smith.migration@example.com', '+15550198765', 420, 'VIP', '{"tier": "PLATINUM", "preferred_language": "en_GB"}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, dimensions, specifications)
VALUES (1, 'SKU-ELEC-001', 'Wireless Noise-Canceling Headphones', 299.99, 50, 0.350, '20x18x8 cm', '{"battery_hours": 30, "bluetooth": "5.2", "water_resistant": false}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, dimensions, specifications)
VALUES (1, 'SKU-ELEC-002', 'Ultra HD 4K Action Camera', 199.50, 120, 0.150, '6x4x3 cm', '{"resolution": "4K 60fps", "fps": 60, "waterproof_depth_m": 10}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, dimensions, specifications)
VALUES (2, 'SKU-HOME-001', 'Automatic Drip Coffee Maker', 89.99, 75, 2.100, '30x25x35 cm', '{"capacity_cups": 12, "programmable": true, "material": "stainless_steel"}'::json);

INSERT INTO orders (customer_id, order_reference, order_status, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, shipping_address, billing_address)
VALUES (1, 'ORD-2023-1101', 'COMPLETED', 389.98, 31.20, 15.00, 10.00, 426.18, '123 Main Street, Springfield, IL', '123 Main Street, Springfield, IL');

INSERT INTO orders (customer_id, order_reference, order_status, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, shipping_address, billing_address)
VALUES (2, 'ORD-2023-1102', 'PROCESSING', 89.99, 7.20, 5.00, 0.00, 102.19, '456 Oak Avenue, Shelbyville, IL', '456 Oak Avenue, Shelbyville, IL');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total)
VALUES (1, 1, 1, 299.99, 10.00, 289.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total)
VALUES (1, 3, 1, 89.99, 0.00, 89.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total)
VALUES (2, 3, 1, 89.99, 0.00, 89.99);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_state, new_state)
VALUES ('migration_admin', 'BULK_INSERT', 'categories', 1, '{}'::json, '{"status": "inserted", "category_code": "CAT_ELEC"}'::json);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_state, new_state)
VALUES ('migration_admin', 'BULK_INSERT', 'customers', 1, '{}'::json, '{"status": "inserted", "email": "john.doe.migration@example.com"}'::json);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

REVOKE ALL ON audit_logs FROM app_user;
GRANT SELECT ON audit_logs TO app_user;

ALTER TABLE customers ALTER COLUMN account_status SET DEFAULT 'PENDING_VERIFICATION';
ALTER TABLE products ALTER COLUMN unit_price SET DATA TYPE NUMERIC(14,2);
ALTER TABLE orders ALTER COLUMN order_status SET DEFAULT 'INITIALIZED';

CREATE TABLE inventory_snapshots (
    snapshot_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT NOT NULL,
    recorded_stock INT NOT NULL,
    snapshot_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_snapshot_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO inventory_snapshots (product_id, recorded_stock)
SELECT product_id, stock_quantity FROM products;

GRANT SELECT, INSERT ON inventory_snapshots TO app_user;

CREATE TABLE shipping_manifests (
    manifest_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150) NOT NULL UNIQUE,
    dispatched_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_manifest_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO shipping_manifests (order_id, carrier_name, tracking_number)
VALUES (1, 'FedEx', 'FX-9988776655-US');

GRANT SELECT, INSERT, UPDATE ON shipping_manifests TO app_user