DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50),
    region VARCHAR(100),
    notes TEXT
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    supplier_id INT REFERENCES suppliers(supplier_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(50) DEFAULT 'active',
    loyalty_points INT DEFAULT 0
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Hardcover and digital books');
INSERT INTO categories (name, description) VALUES ('Home', 'Furniture and decor');
INSERT INTO suppliers (company_name, contact_name, email) VALUES ('Tech Corp', 'John Smith', 'john@techcorp.com');
INSERT INTO products (product_name, sku, unit_price, units_in_stock, category_id, supplier_id) VALUES ('Laptop', 'LAP-001', 1200.00, 50, 1, 1);
INSERT INTO products (product_name, sku, unit_price, units_in_stock, category_id, supplier_id) VALUES ('Monitor', 'MON-002', 300.00, 100, 1, 1);
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Johnson', 'alice@example.com');
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1500.00, 'shipped');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 300.00);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE suppliers ADD COLUMN fax VARCHAR(50);
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN website_url VARCHAR(255);
ALTER TABLE categories ADD COLUMN parent_category_id INT;
ALTER TABLE products ADD COLUMN warranty_months INT;
ALTER TABLE customers ADD COLUMN mailing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN currency VARCHAR(10) DEFAULT 'USD';
ALTER TABLE order_items ADD COLUMN warehouse_id INT;
ALTER TABLE suppliers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE categories ADD COLUMN display_order INT;
ALTER TABLE products ADD COLUMN clearance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE orders ADD COLUMN fulfillment_center VARCHAR(50);
ALTER TABLE order_items ADD COLUMN shipping_weight NUMERIC(8, 2);
ALTER TABLE suppliers ADD COLUMN credit_limit NUMERIC(15, 2);
ALTER TABLE categories ADD COLUMN banner_image VARCHAR(255);
ALTER TABLE products ADD COLUMN min_purchase_age INT;
ALTER TABLE customers ADD COLUMN membership_level VARCHAR(20);
ALTER TABLE orders ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(12, 2);
ALTER TABLE suppliers ADD COLUMN contract_expiry DATE;
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE customers ADD COLUMN security_question TEXT;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN country_code VARCHAR(5);
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE customers ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN shelf_location VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN payment_terms VARCHAR(100);
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE products ADD COLUMN energy_efficiency_rating VARCHAR(10);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE orders ADD COLUMN source_channel VARCHAR(50);
ALTER TABLE order_items ADD COLUMN quality_control_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE suppliers ADD COLUMN primary_contact_title VARCHAR(100);
ALTER TABLE categories ADD COLUMN keywords TEXT;
ALTER TABLE products ADD COLUMN series_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE orders ADD COLUMN priority_level INT;
ALTER TABLE order_items ADD COLUMN inspector_id INT;
ALTER TABLE suppliers ADD COLUMN alternate_phone VARCHAR(50);
ALTER TABLE categories ADD COLUMN css_class VARCHAR(100);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE customers ADD COLUMN privacy_consent_date DATE;
ALTER TABLE orders ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN original_price NUMERIC(12, 2);
ALTER TABLE suppliers ADD COLUMN rating INT;
ALTER TABLE categories ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN country_of_origin VARCHAR(100);
ALTER TABLE customers ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE orders ADD COLUMN platform_fee NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN promo_applied VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN audit_status VARCHAR(50);
ALTER TABLE categories ADD COLUMN translation_key VARCHAR(100);
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN credit_score INT;
ALTER TABLE orders ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE order_items ADD COLUMN tax_exemption_code VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN annual_spend_capacity NUMERIC(20, 2);
ALTER TABLE categories ADD COLUMN header_html TEXT;
ALTER TABLE products ADD COLUMN assembly_required BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN timezone VARCHAR(50);
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE order_items ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE suppliers ADD COLUMN delivery_lead_time_days INT;
ALTER TABLE categories ADD COLUMN canonical_url VARCHAR(500);
ALTER TABLE products ADD COLUMN manufacturer_part_number VARCHAR(100);
ALTER TABLE customers ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE orders ADD COLUMN est_delivery_date DATE;
ALTER TABLE order_items ADD COLUMN storage_temp_celsius NUMERIC(5, 2);
ALTER TABLE suppliers ADD COLUMN e_invoice_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN feed_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN sustainability_score INT;
ALTER TABLE customers ADD COLUMN bio TEXT;
ALTER TABLE orders ADD COLUMN invoice_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN insurance_fee NUMERIC(10, 2);
ALTER TABLE suppliers ADD COLUMN risk_rating VARCHAR(20)