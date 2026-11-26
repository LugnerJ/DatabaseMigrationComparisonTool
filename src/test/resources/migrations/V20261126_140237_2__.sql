DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    sku VARCHAR(100) UNIQUE,
    weight_kg DECIMAL(8, 3),
    last_updated TIMESTAMP
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INT DEFAULT 0,
    billing_address TEXT
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Devices and gadgets');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Furniture', 'Home and office items');
INSERT INTO categories (category_id, name, description) VALUES (3, 'Stationery', 'Office supplies');
INSERT INTO products (product_id, category_id, name, price, stock_quantity, sku) VALUES (101, 1, 'Laptop', 1200.00, 50, 'LAP-001');
INSERT INTO products (product_id, category_id, name, price, stock_quantity, sku) VALUES (102, 1, 'Mouse', 25.00, 200, 'MOU-002');
INSERT INTO products (product_id, category_id, name, price, stock_quantity, sku) VALUES (103, 2, 'Desk', 150.00, 20, 'DSK-001');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (order_id, customer_id, total_amount, status) VALUES (1001, 1, 1225.00, 'shipped');
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (1, 1001, 101, 1, 1200.00);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES (2, 1001, 102, 1, 25.00);
GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON audit_logs TO app_user;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_period_months INT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_contact_method VARCHAR(20);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tax_amount DECIMAL(10, 2);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS tax_rate DECIMAL(5, 4);
ALTER TABLE products ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE customers ALTER COLUMN loyalty_points SET DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_email VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS manager_id INT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS schema_name VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS material_type VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE customers ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS parent_id INT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_status VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS environmental_rating VARCHAR(10);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS delivery_date DATE;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS account_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE categories ADD COLUMN IF NOT EXISTS color_code VARCHAR(7);
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimensions_cm VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warehouse_location VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE products ADD COLUMN IF NOT EXISTS is_hazardous BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS verification_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferences_json TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS version_number INT DEFAULT 1;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS shipping_priority INT DEFAULT 1;
ALTER TABLE products ADD COLUMN IF NOT EXISTS bulk_discount_threshold INT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS discount_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS referral_code VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS migration_metadata TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS origin_country VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS partner_id INT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS custom_instruction TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS application_source VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS last_login_date TIMESTAMP;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS batch_number VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS merchant_id VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS component_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS membership_level VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS sorting_order INT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS energy_consumption_kwh DECIMAL(10, 2);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS invoice_required BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS assembly_required BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS display_icon VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS replacement_part_id INT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS original_order_id INT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS quality_score INT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS performance_ms INT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS keywords TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer_website VARCHAR(255);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS packing_slip_id VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS packaging_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS transaction_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS account_manager_id INT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS css_class VARCHAR(100);
ALTER TABLE products ADD COLUMN IF NOT EXISTS tax_category_id INT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS customer_service_rep_id INT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS serial_number_required BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_path VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS subscription_end_date DATE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS visibility_mode VARCHAR(20);
ALTER TABLE products ADD COLUMN IF NOT EXISTS reorder_point INT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tax_rate_applied DECIMAL(5, 4);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS customs_declaration_value DECIMAL(12, 2);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS thread_id INT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS biometric_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS owner_group_id INT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS storage_temperature_range VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS auto_renewal_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS vendor_id INT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS system_event_id INT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS theme_color VARCHAR(20);
ALTER TABLE products ADD COLUMN IF NOT EXISTS assembly_instruction_link VARCHAR(255);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_gateway_reference VARCHAR(255);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS customs_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS node_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS translation_key VARCHAR(100);
ALTER TABLE products ADD COLUMN IF NOT EXISTS hazard_class VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS shipping_method_id INT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_authorization_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS memory_usage_mb INT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS tax_id_number VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS ui_component_id VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS shelf_life_days INT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS split_shipment_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS hazardous_material_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS retry_count INT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS contact_preferences_bitmask INT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS layout_template_id VARCHAR(50);
ALTER TABLE products ADD COLUMN IF NOT EXISTS compliance_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS priority_shipping_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS item_sequence_number INT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS correlation_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS profile_image_url VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS auto_expand BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS product_series_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS external_system_id VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS pallet_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS trace_id VARCHAR(100)