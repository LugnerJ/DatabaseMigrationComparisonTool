DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL UNIQUE,
    location_address TEXT NOT NULL,
    max_capacity_units INTEGER NOT NULL CHECK (max_capacity_units > 0),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    account_balance NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL CHECK (account_balance >= 0.0000),
    customer_metadata JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    category_description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku_code VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    initial_cost NUMERIC(12, 2) NOT NULL CHECK (initial_cost >= 0.00),
    current_stock INTEGER DEFAULT 0 NOT NULL CHECK (current_stock >= 0),
    warehouse_id INTEGER NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE RESTRICT,
    attributes JSONB DEFAULT '{}'::jsonb NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_price_cost CHECK (unit_price >= initial_cost)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    stock_change INTEGER NOT NULL,
    reason_code VARCHAR(100) NOT NULL,
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    total_tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_tax_amount >= 0.00),
    total_discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_discount_amount >= 0.00),
    shipping_fee NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (shipping_fee >= 0.00),
    final_grand_total NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (final_grand_total >= 0.00),
    shipping_destination_address TEXT NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    ordered_quantity INTEGER NOT NULL CHECK (ordered_quantity > 0),
    negotiated_unit_price NUMERIC(12, 2) NOT NULL CHECK (negotiated_unit_price >= 0.00),
    item_subtotal_amount NUMERIC(12, 2) NOT NULL CHECK (item_subtotal_amount >= 0.00),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (discount_applied >= 0.00)
);

CREATE INDEX idx_customers_email ON customers (email_address);
CREATE INDEX idx_products_sku ON products (sku_code);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_inventory_logs_product ON inventory_logs (product_id);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN estimated_delivery_date TIMESTAMP WITHOUT TIME ZONE;

INSERT INTO warehouses (warehouse_name, location_address, max_capacity_units, is_active)
VALUES 
('Central Hub Alpha', '123 Main Logistics Way, Sector 4G, Industrial Zone, TX 75001', (1000 * 5) + (250 * 4) + (100 * 2) - 50, TRUE),
('Eastern Annex Beta', '987 Coastal Route, Pier 12, Logistics Bay, NY 10002', (1500 * 3) + (50 * 10) + (12 * 5), TRUE),
('Western Outpost Gamma', '456 Desert Valley Road, Suite 9, Phoenix, AZ 85001', (500 * 8) - 200 + (25 * 4), FALSE);

INSERT INTO customers (first_name, last_name, email_address, phone_number, account_balance, customer_metadata)
VALUES
('John', 'Doe', 'john.doe@enterprise-solutions.com', '+1-555-019-2834', (1500.25 * 2.5) + (2450.75 / 1.25) - (50.00 * 4.1), '{"tier": "Platinum", "preferences": {"marketing": true, "theme": "dark"}}'::jsonb),
('Jane', 'Smith', 'jane.smith@global-dynamics.net', '+1-555-014-4821', (12500.00 * 1.05) + (500.00 / 2.0) - 12.50, '{"tier": "Diamond", "preferences": {"marketing": false, "theme": "light"}}'::jsonb),
('Robert', 'Johnson', 'robert.j@tech-innovations.io', '+1-555-017-9911', (5000 / 2) + 750 - (25 * 3), '{"tier": "Gold", "preferences": {"marketing": true, "theme": "system"}}'::jsonb);

INSERT INTO categories (category_name, category_description, parent_category_id, is_visible)
VALUES
('Electronics', 'All high-end computing devices, components, and electronic accessories.', NULL, TRUE);

INSERT INTO categories (category_name, category_description, parent_category_id, is_visible)
VALUES
('Laptops', 'Portable personal computers and notebooks.', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), TRUE),
('Smartphones', 'Mobile cellular devices with advanced computing capabilities.', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), TRUE);

INSERT INTO products (category_id, sku_code, product_name, product_description, unit_price, initial_cost, current_stock, warehouse_id, attributes)
VALUES
(
    (SELECT category_id FROM categories WHERE category_name = 'Laptops'),
    'SKU-LAP-X200-PRO',
    'Quantum X200 Pro Laptop',
    'High performance developer laptop with 64GB RAM and 2TB NVMe SSD.',
    1999.99,
    1200.00,
    50 + 25 + 10,
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Central Hub Alpha'),
    '{"specs": {"ram": "64GB", "storage": "2TB SSD", "cpu": "Octa-Core"}, "warranty_months": 36}'::jsonb
),
(
    (SELECT category_id FROM categories WHERE category_name = 'Smartphones'),
    'SKU-PHN-Z5-ULTRA',
    'Zeta 5 Ultra Smartphone',
    'Flagship smartphone featuring 108MP camera and 120Hz AMOLED display.',
    999.99,
    550.00,
    150 - 30,
    (SELECT warehouse_id FROM warehouses WHERE warehouse_name = 'Eastern Annex Beta'),
    '{"specs": {"screen": "6.7 inch", "battery": "5000mAh", "os": "Android 14"}, "warranty_months": 24}'::jsonb
);

INSERT INTO inventory_logs (product_id, stock_change, reason_code)
VALUES
((SELECT product_id FROM products WHERE sku_code = 'SKU-LAP-X200-PRO'), 85, 'Initial Warehousing Import'),
((SELECT product_id FROM products WHERE sku_code = 'SKU-PHN-Z5-ULTRA'), 120, 'Initial Warehousing Import');

INSERT INTO orders (customer_id, order_status, total_tax_amount, total_discount_amount, shipping_fee, final_grand_total, shipping_destination_address, metadata)
VALUES
(
    (SELECT customer_id FROM customers WHERE email_address = 'john.doe@enterprise-solutions.com'),
    'Shipped',
    (1999.99 * 0.0825),
    50.00,
    15.00,
    1999.99 + (1999.99 * 0.0825) - 50.00 + 15.00,
    '456 Enterprise Boulevard, Suite 100, Austin, TX 78701',
    '{"carrier": "FedEx", "tracking_number": "TRK-98234-823"}'::jsonb
),
(
    (SELECT customer_id FROM customers WHERE email_address = 'jane.smith@global-dynamics.net'),
    'Pending',
    (999.99 * 2 * 0.0825),
    100.00,
    0.00,
    (999.99 * 2) + (999.99 * 2 * 0.0825) - 100.00 + 0.00,
    '789 Global Plaza, Floor 42, New York, NY 10007',
    '{"carrier": "UPS", "tracking_number": "PENDING"}'::jsonb
);

INSERT INTO order_items (order_id, product_id, ordered_quantity, negotiated_unit_price, item_subtotal_amount, discount_applied)
VALUES
(
    (SELECT order_id FROM orders WHERE shipping_destination_address LIKE '%Austin%'),
    (SELECT product_id FROM products WHERE sku_code = 'SKU-LAP-X200-PRO'),
    1,
    1999.99,
    1999.99 * 1,
    50.00
),
(
    (SELECT order_id FROM orders WHERE shipping_destination_address LIKE '%New York%'),
    (SELECT product_id FROM products WHERE sku_code = 'SKU-PHN-Z5-ULTRA'),
    2,
    999.99,
    999.99 * 2,
    100.00
);

REVOKE ALL PRIVILEGES ON TABLE warehouses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_logs FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE warehouses TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_logs TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;

GRANT SELECT ON TABLE warehouses TO migration_readonly;
GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE categories TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE inventory_logs TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_logs TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_readwrite;

GRANT USAGE, SELECT ON SEQUENCE warehouses_warehouse_id_seq TO migration_readwrite, migration_admin;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_readwrite, migration_admin;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_readwrite, migration_admin;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_readwrite, migration_admin;
GRANT USAGE, SELECT ON SEQUENCE inventory_logs_log_id_seq TO migration_readwrite, migration_admin;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_readwrite, migration_admin;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_readwrite, migration_admin;