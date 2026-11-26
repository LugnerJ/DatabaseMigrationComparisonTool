DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS category_metadata;
DROP ROLE IF EXISTS service_app_user;
CREATE TABLE category_metadata (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 0,
    active_status BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE product_catalog (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES category_metadata(id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    label_name VARCHAR(255) NOT NULL,
    base_price NUMERIC(15, 2),
    is_taxable BOOLEAN DEFAULT TRUE,
    vendor_name VARCHAR(200),
    storage_location VARCHAR(100),
    entry_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE customer_profiles (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE NOT NULL,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(50),
    contact_phone VARCHAR(30),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customer_orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customer_profiles(customer_id),
    order_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    delivery_address TEXT,
    order_total NUMERIC(15, 2),
    discount_applied NUMERIC(5, 2),
    shipping_method VARCHAR(50),
    tracking_number VARCHAR(100)
);
CREATE TABLE product_inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES product_catalog(product_id),
    quantity_on_hand INTEGER DEFAULT 0,
    reorder_threshold INTEGER DEFAULT 10,
    last_restock_date TIMESTAMP WITHOUT TIME ZONE,
    warehouse_zone VARCHAR(10),
    qc_passed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    affected_table VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON TABLE category_metadata TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE product_catalog TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_orders TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE product_inventory TO service_app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO service_app_user;
ALTER TABLE category_metadata ADD COLUMN description TEXT;
ALTER TABLE category_metadata ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE category_metadata ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE product_catalog ADD COLUMN supplier_contact VARCHAR(255);
ALTER TABLE product_catalog ADD COLUMN weight_grams NUMERIC(10, 2);
ALTER TABLE product_catalog ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE customer_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customer_profiles ADD COLUMN mailing_address TEXT;
ALTER TABLE customer_profiles ADD COLUMN opt_in_newsletter BOOLEAN DEFAULT FALSE;
ALTER TABLE customer_orders ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE customer_orders ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE customer_orders ADD COLUMN fulfillment_notes TEXT;
ALTER TABLE product_inventory ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE product_inventory ADD COLUMN batch_number VARCHAR(100);
ALTER TABLE product_inventory ADD COLUMN inspector_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
INSERT INTO category_metadata (name, priority_level, internal_code) VALUES ('Electronics', 10, 'CAT-ELEC-001');
INSERT INTO category_metadata (name, priority_level, internal_code) VALUES ('Home Decor', 5, 'CAT-HOME-002');
INSERT INTO category_metadata (name, priority_level, internal_code) VALUES ('Books', 2, 'CAT-BOOK-003');
INSERT INTO product_catalog (category_id, sku, label_name, base_price, vendor_name) VALUES (1, 'SKU-001', 'Smartphone', 799.99, 'TechCorp');
INSERT INTO product_catalog (category_id, sku, label_name, base_price, vendor_name) VALUES (2, 'SKU-002', 'Lamp', 45.50, 'HomeGoods');
INSERT INTO customer_profiles (first_name, last_name, email_address, account_status) VALUES ('John', 'Doe', 'john.doe@example.com', 'ACTIVE');
INSERT INTO customer_profiles (first_name, last_name, email_address, account_status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'PENDING');
INSERT INTO product_inventory (product_id, quantity_on_hand, warehouse_zone) VALUES (1, 100, 'A1');
INSERT INTO product_inventory (product_id, quantity_on_hand, warehouse_zone) VALUES (2, 50, 'B2');
INSERT INTO customer_orders (customer_id, order_total, payment_status) VALUES (1, 845.49, 'PAID');
INSERT INTO audit_logs (action_type, affected_table, record_id, performed_by) VALUES ('INSERT', 'product_catalog', 1, 'admin');
INSERT INTO audit_logs (action_type, affected_table, record_id, performed_by) VALUES ('INSERT', 'customer_profiles', 1, 'system');
INSERT INTO audit_logs (action_type, affected_table, record_id, performed_by) VALUES ('INSERT', 'customer_orders', 1, 'user_1');
ALTER TABLE category_metadata ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE product_catalog ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE customer_profiles ADD COLUMN preferences VARCHAR(255)[];
ALTER TABLE customer_orders ADD COLUMN item_list VARCHAR(255)[];
ALTER TABLE product_inventory ADD COLUMN audit_trail_ids INTEGER[];
ALTER TABLE category_metadata ADD COLUMN raw_data TEXT;
ALTER TABLE product_catalog ADD COLUMN long_description TEXT;
ALTER TABLE customer_profiles ADD COLUMN security_question TEXT;
ALTER TABLE customer_profiles ADD COLUMN security_answer TEXT;
ALTER TABLE customer_orders ADD COLUMN shipping_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE product_inventory ADD COLUMN last_inspection_report TEXT;
ALTER TABLE audit_logs ADD COLUMN request_metadata TEXT;
ALTER TABLE category_metadata ADD COLUMN theme_color VARCHAR(20);
ALTER TABLE product_catalog ADD COLUMN manufacturer_url VARCHAR(500);
ALTER TABLE customer_profiles ADD COLUMN birth_date DATE;
ALTER TABLE customer_orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE product_inventory ADD COLUMN minimum_stock_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE category_metadata ADD COLUMN display_order INTEGER;
ALTER TABLE product_catalog ADD COLUMN discontinued_date DATE;
ALTER TABLE customer_profiles ADD COLUMN membership_level VARCHAR(50);
ALTER TABLE customer_orders ADD COLUMN coupon_code VARCHAR(50);
ALTER TABLE product_inventory ADD COLUMN supplier_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id_ref VARCHAR(100);