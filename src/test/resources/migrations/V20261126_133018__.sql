DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS suppliers;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS api_user;

CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    membership_level INTEGER DEFAULT 0,
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50),
    tracking_number VARCHAR(100),
    shipping_address TEXT,
    billing_address TEXT,
    internal_notes TEXT
);

CREATE TABLE inventory_items (
    item_id INTEGER PRIMARY KEY,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    item_name VARCHAR(255),
    sku VARCHAR(50) UNIQUE,
    quantity_in_stock INTEGER,
    reorder_level INTEGER,
    unit_cost NUMERIC(15, 2),
    last_restock_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE USER api_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO api_user;
GRANT SELECT, INSERT, UPDATE ON orders TO api_user;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO api_user;
GRANT SELECT ON suppliers TO api_user;
GRANT SELECT ON audit_logs TO api_user;
GRANT SELECT ON customers TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON inventory_items TO report_user;
GRANT SELECT ON suppliers TO report_user;
GRANT SELECT ON audit_logs TO report_user;

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN credit_limit NUMERIC(15, 2);
ALTER TABLE customers ADD COLUMN region VARCHAR(50);
ALTER TABLE customers ADD COLUMN segment VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN currency VARCHAR(3);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(15, 2);
ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(15, 2);
ALTER TABLE orders ADD COLUMN weight_kg NUMERIC(10, 2);
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE orders ADD COLUMN processed_by_agent_id INTEGER;
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE inventory_items ADD COLUMN category VARCHAR(100);
ALTER TABLE inventory_items ADD COLUMN shelf_location VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN aisle_number INTEGER;
ALTER TABLE inventory_items ADD COLUMN weight_unit VARCHAR(10);
ALTER TABLE inventory_items ADD COLUMN hazardous_material BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN temperature_sensitive BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN min_temp_celsius NUMERIC(5, 2);
ALTER TABLE inventory_items ADD COLUMN max_temp_celsius NUMERIC(5, 2);
ALTER TABLE inventory_items ADD COLUMN warranty_months INTEGER;
ALTER TABLE inventory_items ADD COLUMN country_of_origin VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN country VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN credit_terms_days INTEGER;
ALTER TABLE suppliers ADD COLUMN rating INTEGER;
ALTER TABLE suppliers ADD COLUMN tax_registration_number VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN notes TEXT;
ALTER TABLE suppliers ADD COLUMN website_url VARCHAR(255);
ALTER TABLE suppliers ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE suppliers ADD COLUMN office_address TEXT;
ALTER TABLE suppliers ADD COLUMN annual_revenue_estimate NUMERIC(20, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN is_system_event BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN resource_url TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;