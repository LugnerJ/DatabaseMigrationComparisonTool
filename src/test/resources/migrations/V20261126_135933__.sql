DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number TEXT,
    address_line1 TEXT,
    address_line2 TEXT,
    city TEXT,
    postal_code TEXT,
    country_code CHAR(2)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku TEXT UNIQUE NOT NULL,
    product_name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(15, 2) NOT NULL,
    category TEXT,
    is_taxable BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(10, 3)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    quantity_on_hand INTEGER DEFAULT 0,
    warehouse_location TEXT,
    last_restocked TIMESTAMP WITH TIME ZONE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status TEXT DEFAULT 'pending',
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    billing_address TEXT,
    payment_method TEXT
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount_amount NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation TEXT,
    performed_by TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE inventory TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;

INSERT INTO products (sku, product_name, price) VALUES ('PRD-001', 'Widget Alpha', 19.99);
INSERT INTO products (sku, product_name, price) VALUES ('PRD-002', 'Widget Beta', 29.99);
INSERT INTO products (sku, product_name, price) VALUES ('PRD-003', 'Widget Gamma', 39.99);
INSERT INTO customers (full_name, email) VALUES ('John Doe', 'john@example.com');

ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;

ALTER TABLE products ADD COLUMN brand TEXT;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE products ADD COLUMN manufacturer_url TEXT;
ALTER TABLE products ADD COLUMN dimensions TEXT;

ALTER TABLE orders ADD COLUMN tracking_number TEXT;
ALTER TABLE orders ADD COLUMN courier_name TEXT;
ALTER TABLE orders ADD COLUMN expected_delivery_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(15, 2);
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(15, 2);

ALTER TABLE inventory ADD COLUMN min_stock_threshold INTEGER;
ALTER TABLE inventory ADD COLUMN max_stock_threshold INTEGER;
ALTER TABLE inventory ADD COLUMN reorder_date DATE;
ALTER TABLE inventory ADD COLUMN aisle_number INTEGER;
ALTER TABLE inventory ADD COLUMN bin_number INTEGER;

ALTER TABLE order_items ADD COLUMN tax_rate NUMERIC(5, 4);
ALTER TABLE order_items ADD COLUMN item_status TEXT;
ALTER TABLE order_items ADD COLUMN ship_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE order_items ADD COLUMN gift_wrap_option BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN return_eligible BOOLEAN DEFAULT TRUE;

ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN client_browser TEXT;
ALTER TABLE audit_logs ADD COLUMN application_version TEXT;
ALTER TABLE audit_logs ADD COLUMN environment TEXT;

COMMENT ON TABLE customers IS 'Customer profile information';
COMMENT ON TABLE products IS 'Master product catalog';
COMMENT ON TABLE inventory IS 'Stock levels by location';
COMMENT ON TABLE orders IS 'Customer order headers';
COMMENT ON TABLE order_items IS 'Line items for orders';
COMMENT ON TABLE audit_logs IS 'System operation records';