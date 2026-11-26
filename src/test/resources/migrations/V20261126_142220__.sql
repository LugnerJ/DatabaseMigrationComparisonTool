DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER DEFAULT 0
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight DECIMAL(10, 2),
    dimensions VARCHAR(50),
    brand VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    birth_date DATE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount DECIMAL(12, 2) DEFAULT 0.00,
    shipping_address VARCHAR(500),
    billing_address VARCHAR(500),
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT,
    is_cancelled BOOLEAN DEFAULT FALSE
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount DECIMAL(5, 2) DEFAULT 0.00,
    tax_rate DECIMAL(5, 2) DEFAULT 0.00,
    line_total DECIMAL(12, 2) NOT NULL
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
INSERT INTO categories (name, description, priority) VALUES ('Electronics', 'Devices and gadgets', 10);
INSERT INTO categories (name, description, priority) VALUES ('Books', 'Hardcover and paperbacks', 5);
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (1, 'Smartphone', 'PHN-001', 699.99, 100);
INSERT INTO products (category_id, name, sku, price, stock_quantity) VALUES (1, 'Laptop', 'LPT-001', 1299.99, 50);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'completed', 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 699.99, 699.99);
ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN min_stock_level INTEGER DEFAULT 5;
ALTER TABLE orders ADD COLUMN processed_at TIMESTAMP;
ALTER TABLE order_items ADD COLUMN return_reason VARCHAR(255);
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE products ADD COLUMN rating DECIMAL(3, 2);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE order_items ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE products ADD COLUMN manufacture_date DATE;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN bundle_id INTEGER;
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE customers ADD COLUMN email_verified_at TIMESTAMP;
ALTER TABLE orders ADD COLUMN payment_reference VARCHAR(255);
ALTER TABLE order_items ADD COLUMN sequence_number INTEGER;
ALTER TABLE categories ADD COLUMN parent_id INTEGER;
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE customers ADD COLUMN gender VARCHAR(20);
ALTER TABLE orders ADD COLUMN shipping_cost DECIMAL(10, 2);
ALTER TABLE order_items ADD COLUMN promotion_id INTEGER;
ALTER TABLE categories ADD COLUMN seo_title VARCHAR(255);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN delivery_date DATE;
ALTER TABLE order_items ADD COLUMN custom_message TEXT;
ALTER TABLE categories ADD COLUMN meta_keywords TEXT;
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferences TEXT;
ALTER TABLE orders ADD COLUMN tax_amount DECIMAL(10, 2);
ALTER TABLE order_items ADD COLUMN stock_warehouse_id INTEGER;
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE products ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE customers ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE orders ADD COLUMN insurance_fee DECIMAL(10, 2);
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(50);
ALTER TABLE categories ADD COLUMN hidden_from_search BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN origin_country VARCHAR(100);
ALTER TABLE customers ADD COLUMN alternative_email VARCHAR(255);
ALTER TABLE orders ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE order_items ADD COLUMN tax_jurisdiction VARCHAR(50);
ALTER TABLE categories ADD COLUMN landing_page_url VARCHAR(500);
ALTER TABLE products ADD COLUMN bulk_discount_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN job_title VARCHAR(100);
ALTER TABLE orders ADD COLUMN user_agent TEXT;
ALTER TABLE order_items ADD COLUMN warranty_expiry DATE;
ALTER TABLE categories ADD COLUMN theme_color VARCHAR(10);
ALTER TABLE products ADD COLUMN clearance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE order_items ADD COLUMN inventory_batch_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN breadcrumb_label VARCHAR(100);
ALTER TABLE products ADD COLUMN feature_list TEXT;
ALTER TABLE customers ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE orders ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN item_condition VARCHAR(50);
ALTER TABLE categories ADD COLUMN css_class VARCHAR(100);
ALTER TABLE products ADD COLUMN compliance_cert_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN split_shipping_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN assembly_required BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN access_role_required VARCHAR(100);
ALTER TABLE products ADD COLUMN packaging_type VARCHAR(100);
ALTER TABLE customers ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE orders ADD COLUMN packing_list_id VARCHAR(100);
ALTER TABLE order_items ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN translation_key VARCHAR(100);
ALTER TABLE products ADD COLUMN storage_temp_range VARCHAR(50);
ALTER TABLE customers ADD COLUMN secondary_address_id INTEGER;
ALTER TABLE orders ADD COLUMN auto_renewal BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN quality_control_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN thumbnail_image_path VARCHAR(500);
ALTER TABLE products ADD COLUMN hazardous_material_class VARCHAR(50);
ALTER TABLE customers ADD COLUMN profile_privacy_level INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN invoice_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN weight_override DECIMAL(10, 2);
ALTER TABLE categories ADD COLUMN cache_timeout INTEGER;
ALTER TABLE products ADD COLUMN min_order_quantity INTEGER DEFAULT 1;
ALTER TABLE customers ADD COLUMN security_question VARCHAR(255);
ALTER TABLE orders ADD COLUMN ledger_entry_id VARCHAR(100);
ALTER TABLE order_items ADD COLUMN dimension_override VARCHAR(50);
ALTER TABLE categories ADD COLUMN auto_populate_products BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN sustainability_score INTEGER;
ALTER TABLE customers ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE orders ADD COLUMN reference_transaction_id VARCHAR(100);
ALTER TABLE order_items ADD COLUMN is_preorder BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN footer_display BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN display_order INTEGER;
ALTER TABLE customers ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN merchant_id VARCHAR(100);
ALTER TABLE order_items ADD COLUMN is_damaged BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN font_style VARCHAR(50);
ALTER TABLE products ADD COLUMN vendor_stock_code VARCHAR(100);
ALTER TABLE customers ADD COLUMN billing_cycle_day INTEGER;
ALTER TABLE orders ADD COLUMN cancellation_reason_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN shelf_location VARCHAR(50)