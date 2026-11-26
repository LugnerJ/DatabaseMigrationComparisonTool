DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    parent_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    notes TEXT
);

CREATE TABLE shipments (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    tracking_number VARCHAR(255),
    shipment_date TIMESTAMP WITH TIME ZONE,
    carrier VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE shipment_items (
    id SERIAL PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    operation VARCHAR(10) NOT NULL,
    changed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details JSON
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE products ADD COLUMN weight DECIMAL(10, 2);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN last_inventory_check TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN minimum_stock_level INTEGER DEFAULT 5;
ALTER TABLE products ADD COLUMN reorder_point INTEGER DEFAULT 10;
ALTER TABLE products ADD COLUMN manufacturing_lead_time_days INTEGER;
ALTER TABLE products ADD COLUMN warranty_period_months INTEGER;
ALTER TABLE products ADD COLUMN country_of_origin VARCHAR(100);

ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN profile_picture_url TEXT;
ALTER TABLE customers ADD COLUMN bio TEXT;

ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN shipping_address_id INTEGER;
ALTER TABLE orders ADD COLUMN billing_address_id INTEGER;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN tax_amount DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN shipping_cost DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN estimated_delivery TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN internal_priority_score INTEGER DEFAULT 0;

ALTER TABLE categories ADD COLUMN icon_path TEXT;
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE categories ADD COLUMN seo_title VARCHAR(255);
ALTER TABLE categories ADD COLUMN seo_description TEXT;
ALTER TABLE categories ADD COLUMN theme_color VARCHAR(7);
ALTER TABLE categories ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN banner_image_url TEXT;
ALTER TABLE categories ADD COLUMN visibility_rules JSON;
ALTER TABLE categories ADD COLUMN language_code VARCHAR(5);

ALTER TABLE audit_logs ADD COLUMN transaction_id UUID;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN tags TEXT[];
ALTER TABLE audit_logs ADD COLUMN request_path TEXT;
ALTER TABLE audit_logs ADD COLUMN response_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;