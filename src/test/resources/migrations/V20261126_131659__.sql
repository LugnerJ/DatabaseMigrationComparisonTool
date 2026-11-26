DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER DEFAULT 0,
    metadata_info TEXT
);
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INTEGER DEFAULT 0,
    address_line1 TEXT,
    address_line2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    preferences_data TEXT
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    supplier_name VARCHAR(255),
    weight_kg NUMERIC(10, 3),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    internal_notes TEXT
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT,
    billing_address TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(15, 2) DEFAULT 0.00,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE
);
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(15, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(15, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON audit_logs TO app_user;
INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Devices and Gadgets');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Books', 'Physical and Digital Books');
INSERT INTO categories (category_id, name, description) VALUES (3, 'Home Decor', 'Items for house decoration');
INSERT INTO categories (category_id, name, description) VALUES (4, 'Sports', 'Outdoor and gym equipment');
INSERT INTO categories (category_id, name, description) VALUES (5, 'Clothing', 'Men and Women apparel');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (101, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (103, 'Bob', 'Johnson', 'bob.j@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (104, 'Alice', 'Williams', 'alice.w@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (105, 'Charlie', 'Brown', 'charlie.b@example.com');
INSERT INTO products (product_id, category_id, sku, title, unit_price) VALUES (1001, 1, 'ELEC-001', 'Smartphone', 699.99);
INSERT INTO products (product_id, category_id, sku, title, unit_price) VALUES (1002, 1, 'ELEC-002', 'Headphones', 149.50);
INSERT INTO products (product_id, category_id, sku, title, unit_price) VALUES (1003, 2, 'BOOK-001', 'Novel', 19.99);
INSERT INTO products (product_id, category_id, sku, title, unit_price) VALUES (1004, 3, 'HOME-001', 'Lamp', 45.00);
INSERT INTO products (product_id, category_id, sku, title, unit_price) VALUES (1005, 4, 'SPOR-001', 'Yoga Mat', 25.00);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(255);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE categories ADD COLUMN IF NOT EXISTS parent_category_id INTEGER;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS tax_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_period_months INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS promo_code VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS slug VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS barcode VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS internal_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_status VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS icon_path VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS newsletter_subscribed BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS rating NUMERIC(3, 2);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_message TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS account_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE products ADD COLUMN IF NOT EXISTS material VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS estimated_delivery_date DATE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS display_order INTEGER;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS ship_date DATE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS referral_code VARCHAR(20);
ALTER TABLE products ADD COLUMN IF NOT EXISTS color VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS pickup_location VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS transaction_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE products ADD COLUMN IF NOT EXISTS size VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS cancel_reason TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warehouse_location VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS country_of_origin VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS last_updated_by VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS credit_limit NUMERIC(15, 2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS energy_efficiency_class VARCHAR(10);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS express_shipping BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS seo_title VARCHAR(255);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS batch_number VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS assembly_required BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_exchange_rate NUMERIC(10, 6);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS seo_description VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS browser_agent TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS shelf_life_days INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS store_id INTEGER;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS meta_keywords VARCHAR(500);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS package_weight NUMERIC(10, 3);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS profile_picture_url TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS maintenance_instructions TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS fulfillment_center_id INTEGER;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS parent_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS source_app VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS security_question VARCHAR(255);
ALTER TABLE products ADD COLUMN IF NOT EXISTS environmental_rating VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS original_order_id INTEGER;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS thumbnail_url TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS replacement_item_id INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS identification_type VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS min_purchase_age INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS courier_service_name VARCHAR(100);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS canonical_url TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS execution_time_ms INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS status_reason TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS hazardous_material BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS affiliate_id INTEGER;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS discount_code_used VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE products ADD COLUMN IF NOT EXISTS volume_ml NUMERIC(10, 2);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS discount_applied_total NUMERIC(15, 2);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS image_alt_text VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_path TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_tier VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS clearance_price NUMERIC(15, 2);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_wrap_price NUMERIC(15, 2);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS alternate_names TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS insurance_cost NUMERIC(10, 2);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS tax_category_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS split_shipment_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS landing_page_url TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS retry_count INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS contact_preference VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS is_returnable BOOLEAN DEFAULT TRUE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS final_amount NUMERIC(15, 2);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS category_depth INTEGER;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS supplier_id INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS address_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS peak_season_demand BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_gateway_reference VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS search_rank INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_version VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS alternate_contact_phone VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS certification_standards VARCHAR(500);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS total_tax_inclusive NUMERIC(15, 2);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS custom_css_class VARCHAR(100);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS serial_number VARCHAR(100)