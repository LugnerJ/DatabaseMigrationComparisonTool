DROP TABLE IF EXISTS app_audit_logs;
DROP TABLE IF EXISTS app_order_items;
DROP TABLE IF EXISTS app_orders;
DROP TABLE IF EXISTS app_products;
DROP TABLE IF EXISTS app_customers;
DROP USER IF EXISTS app_web_user;
CREATE USER app_web_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE app_products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    added_by VARCHAR(100)
);
CREATE TABLE app_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES app_customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT,
    order_status VARCHAR(50)
);
CREATE TABLE app_order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES app_orders(order_id),
    product_id INTEGER REFERENCES app_products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE app_audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON app_customers TO app_web_user;
GRANT SELECT, INSERT, UPDATE ON app_products TO app_web_user;
GRANT SELECT, INSERT, UPDATE ON app_orders TO app_web_user;
GRANT SELECT, INSERT, UPDATE ON app_order_items TO app_web_user;
GRANT SELECT ON app_audit_logs TO app_web_user;
INSERT INTO app_products (product_id, product_name, sku, price, stock_quantity, added_by) VALUES (1, 'Widget A', 'WID-001', 19.99, 100, 'system');
INSERT INTO app_products (product_id, product_name, sku, price, stock_quantity, added_by) VALUES (2, 'Widget B', 'WID-002', 29.99, 50, 'system');
INSERT INTO app_customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO app_orders (order_id, customer_id, total_amount, shipping_address, order_status) VALUES (1, 1, 49.98, '123 Maple St', 'PENDING');
INSERT INTO app_order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1, 19.99);
INSERT INTO app_order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (2, 1, 2, 1, 29.99);
INSERT INTO app_audit_logs (log_id, table_name, action_type, changed_by, details) VALUES (1, 'app_products', 'INSERT', 'admin', 'Added new product Widget A');
ALTER TABLE app_customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE app_products ADD COLUMN category VARCHAR(50);
ALTER TABLE app_products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE app_orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE app_orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE app_order_items ADD COLUMN notes TEXT;
ALTER TABLE app_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE app_customers ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE app_products ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE app_orders ALTER COLUMN order_status SET DEFAULT 'draft';
ALTER TABLE app_order_items ALTER COLUMN discount SET DEFAULT 0.00;
ALTER TABLE app_customers RENAME COLUMN first_name TO given_name;
ALTER TABLE app_customers RENAME COLUMN last_name TO family_name;
ALTER TABLE app_products RENAME COLUMN product_name TO label;
ALTER TABLE app_products RENAME COLUMN stock_quantity TO available_stock;
ALTER TABLE app_orders RENAME COLUMN total_amount TO grand_total;
ALTER TABLE app_orders RENAME COLUMN shipping_address TO ship_to;
ALTER TABLE app_order_items RENAME COLUMN quantity TO count;
ALTER TABLE app_audit_logs RENAME COLUMN changed_by TO actor;
ALTER TABLE app_audit_logs RENAME COLUMN change_timestamp TO occurred_at;
INSERT INTO app_products (product_id, label, sku, price, available_stock, added_by, category, manufacturer) VALUES (3, 'Widget C', 'WID-003', 39.99, 20, 'admin', 'Tools', 'GlobalCorp');
INSERT INTO app_products (product_id, label, sku, price, available_stock, added_by, category, manufacturer) VALUES (4, 'Widget D', 'WID-004', 49.99, 10, 'admin', 'Tools', 'GlobalCorp');
UPDATE app_products SET category = 'General' WHERE category IS NULL;
UPDATE app_products SET manufacturer = 'Generic' WHERE manufacturer IS NULL;
UPDATE app_customers SET loyalty_points = 100 WHERE loyalty_points = 0;
UPDATE app_orders SET payment_method = 'Credit Card' WHERE grand_total > 40;
UPDATE app_orders SET payment_method = 'Cash' WHERE grand_total <= 40;
UPDATE app_order_items SET notes = 'Fragile' WHERE unit_price > 25;
UPDATE app_order_items SET notes = 'Standard' WHERE unit_price <= 25;
DELETE FROM app_audit_logs WHERE log_id = 1;
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address) VALUES (2, 'app_products', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Updated category to General', '127.0.0.1');
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address) VALUES (3, 'app_customers', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Updated loyalty points', '127.0.0.1');
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address) VALUES (4, 'app_orders', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Set payment methods', '127.0.0.1');
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address) VALUES (5, 'app_order_items', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Added shipping notes', '127.0.0.1');
ALTER TABLE app_customers ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE app_customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE app_products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE app_products ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE app_orders ADD COLUMN priority_shipping BOOLEAN DEFAULT FALSE;
ALTER TABLE app_orders ADD COLUMN cancellation_reason TEXT;
ALTER TABLE app_order_items ADD COLUMN tax_rate NUMERIC(5, 4);
ALTER TABLE app_order_items ADD COLUMN tax_amount NUMERIC(12, 2);
ALTER TABLE app_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE app_audit_logs ADD COLUMN environment VARCHAR(20);
UPDATE app_products SET weight_kg = 0.5 WHERE label LIKE 'Widget%';
UPDATE app_products SET dimensions = '10x10x10' WHERE label LIKE 'Widget%';
UPDATE app_orders SET priority_shipping = TRUE WHERE grand_total > 100;
UPDATE app_orders SET priority_shipping = FALSE WHERE grand_total <= 100;
UPDATE app_order_items SET tax_rate = 0.05, tax_amount = unit_price * 0.05;
UPDATE app_audit_logs SET environment = 'production';
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address, session_id, environment) VALUES (6, 'app_products', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Added physical metrics', '127.0.0.1', 'SESS001', 'production');
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address, session_id, environment) VALUES (7, 'app_orders', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Updated shipping logic', '127.0.0.1', 'SESS001', 'production');
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address, session_id, environment) VALUES (8, 'app_order_items', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Added tax calculations', '127.0.0.1', 'SESS001', 'production');
ALTER TABLE app_customers ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE app_products ALTER COLUMN available_stock SET DEFAULT 0;
ALTER TABLE app_orders ALTER COLUMN order_status SET DEFAULT 'confirmed';
ALTER TABLE app_order_items ALTER COLUMN discount SET DEFAULT 0;
ALTER TABLE app_audit_logs ALTER COLUMN actor SET NOT NULL;
ALTER TABLE app_customers ADD COLUMN account_balance NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE app_products ADD COLUMN supplier_id INTEGER;
ALTER TABLE app_orders ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE app_order_items ADD COLUMN subtotal NUMERIC(15, 2);
ALTER TABLE app_audit_logs ADD COLUMN severity VARCHAR(10);
UPDATE app_customers SET account_balance = 500.00 WHERE given_name = 'John';
UPDATE app_products SET supplier_id = 101 WHERE sku LIKE 'WID%';
UPDATE app_orders SET currency = 'USD';
UPDATE app_order_items SET subtotal = count * unit_price;
UPDATE app_audit_logs SET severity = 'INFO';
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address, session_id, environment, severity) VALUES (9, 'app_customers', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Initialized account balance', '127.0.0.1', 'SESS002', 'production', 'INFO');
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address, session_id, environment, severity) VALUES (10, 'app_orders', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Set currency defaults', '127.0.0.1', 'SESS002', 'production', 'INFO');
INSERT INTO app_audit_logs (log_id, table_name, action_type, actor, occurred_at, details, ip_address, session_id, environment, severity) VALUES (11, 'app_order_items', 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'Computed subtotals', '127.0.0.1', 'SESS002', 'production', 'INFO')