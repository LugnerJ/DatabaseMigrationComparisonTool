DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS product_variants;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_id INTEGER,
    description TEXT
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(200) NOT NULL,
    base_price NUMERIC(12, 2),
    sku VARCHAR(50) UNIQUE,
    is_discontinued BOOLEAN DEFAULT FALSE
);
CREATE TABLE product_variants (
    variant_id INTEGER PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    variant_name VARCHAR(100),
    additional_price NUMERIC(12, 2),
    stock_quantity INTEGER
);
CREATE TABLE inventory_items (
    item_id INTEGER PRIMARY KEY,
    variant_id INTEGER REFERENCES product_variants(variant_id),
    warehouse_location VARCHAR(50),
    last_restocked TIMESTAMP WITH TIME ZONE,
    batch_number VARCHAR(100)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON product_variants TO application_user;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO application_user;
GRANT INSERT ON audit_logs TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON product_variants TO reporting_user;
GRANT SELECT ON inventory_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE categories ADD COLUMN slug VARCHAR(150);
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE products ADD COLUMN weight_grams NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(150);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE product_variants ADD COLUMN color VARCHAR(30);
ALTER TABLE product_variants ADD COLUMN material VARCHAR(50);
ALTER TABLE product_variants ADD COLUMN size_dimension VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN shelf_number VARCHAR(10);
ALTER TABLE inventory_items ADD COLUMN min_threshold INTEGER;
ALTER TABLE inventory_items ADD COLUMN max_threshold INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE categories ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN icon_url TEXT;
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE products ADD COLUMN tax_rate NUMERIC(5, 4);
ALTER TABLE products ADD COLUMN shipping_weight NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE product_variants ADD COLUMN barcode VARCHAR(100);
ALTER TABLE product_variants ADD COLUMN reorder_level INTEGER;
ALTER TABLE product_variants ADD COLUMN supplier_id INTEGER;
ALTER TABLE inventory_items ADD COLUMN condition_code VARCHAR(10);
ALTER TABLE inventory_items ADD COLUMN received_by VARCHAR(100);
ALTER TABLE inventory_items ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE categories ADD COLUMN keywords TEXT;
ALTER TABLE categories ADD COLUMN seo_description TEXT;
ALTER TABLE categories ADD COLUMN template_id INTEGER;
ALTER TABLE products ADD COLUMN vendor_id INTEGER;
ALTER TABLE products ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE products ADD COLUMN is_digital BOOLEAN DEFAULT FALSE;
ALTER TABLE product_variants ADD COLUMN assembly_time_minutes INTEGER;
ALTER TABLE product_variants ADD COLUMN country_of_origin VARCHAR(50);
ALTER TABLE product_variants ADD COLUMN is_hazardous BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN storage_temp_celsius NUMERIC(5, 2);
ALTER TABLE inventory_items ADD COLUMN humidity_level NUMERIC(5, 2);
ALTER TABLE inventory_items ADD COLUMN inspection_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_id TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE categories ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE categories ADD COLUMN last_updated_by_user_id INTEGER;
ALTER TABLE categories ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN packaging_type VARCHAR(50);
ALTER TABLE products ADD COLUMN clearance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN wholesale_price NUMERIC(12, 2);
ALTER TABLE product_variants ADD COLUMN manufacturer_part_number VARCHAR(100);
ALTER TABLE product_variants ADD COLUMN warranty_type VARCHAR(50);
ALTER TABLE product_variants ADD COLUMN recycling_code VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN floor_section VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN aisle_id VARCHAR(20);
ALTER TABLE inventory_items ADD COLUMN rack_id VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN client_host_name VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN resource_uri TEXT