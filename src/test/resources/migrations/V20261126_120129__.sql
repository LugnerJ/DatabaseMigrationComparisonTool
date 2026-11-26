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
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    weight DECIMAL(8, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount DECIMAL(14, 2) DEFAULT 0.00,
    shipping_address TEXT,
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    line_total DECIMAL(14, 2)
);
CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(10),
    user_name VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);
GRANT SELECT, INSERT, UPDATE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT ON audit_logs TO app_user;
INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Gadgets and hardware');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Books', 'Physical and digital books');
INSERT INTO categories (category_id, name, description) VALUES (3, 'Home', 'Appliances and decor');
INSERT INTO categories (category_id, name, description) VALUES (4, 'Sports', 'Outdoor equipment');
INSERT INTO categories (category_id, name, description) VALUES (5, 'Clothing', 'Fashion apparel');
INSERT INTO products (product_id, category_id, name, sku, price, stock_quantity) VALUES (1, 1, 'Laptop', 'LT-001', 1200.00, 50);
INSERT INTO products (product_id, category_id, name, sku, price, stock_quantity) VALUES (2, 1, 'Mouse', 'MS-001', 25.50, 200);
INSERT INTO products (product_id, category_id, name, sku, price, stock_quantity) VALUES (3, 2, 'History Book', 'BK-001', 15.99, 100);
INSERT INTO products (product_id, category_id, name, sku, price, stock_quantity) VALUES (4, 3, 'Blender', 'HM-001', 89.99, 30);
INSERT INTO products (product_id, category_id, name, sku, price, stock_quantity) VALUES (5, 5, 'T-Shirt', 'CL-001', 19.99, 500);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (order_id, customer_id, total_amount) VALUES (1, 1, 1225.50);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 1, 1200.00, 1200.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price, line_total) VALUES (2, 1, 2, 1, 25.50, 25.50);
ALTER TABLE customers ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN discount_price DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE order_items ADD COLUMN tax_amount DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE products ADD COLUMN supplier_id INT;
ALTER TABLE orders ADD COLUMN warehouse_id INT;
ALTER TABLE audit_logs ADD COLUMN event_type VARCHAR(50);
ALTER TABLE categories ADD COLUMN display_order INT DEFAULT 0;
ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE products ADD COLUMN warranty_months INT;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE categories ADD COLUMN parent_category_id INT;
ALTER TABLE customers ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE products ADD COLUMN shelf_location VARCHAR(20);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE order_items ADD COLUMN discount_applied DECIMAL(10, 2);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE products ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE orders ADD COLUMN delivery_date TIMESTAMP;
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE categories ADD COLUMN thumbnail_url TEXT;
ALTER TABLE customers ADD COLUMN gender VARCHAR(10);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE order_items ADD COLUMN item_note TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE categories ADD COLUMN canonical_url TEXT;
ALTER TABLE customers ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE products ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE orders ADD COLUMN tax_total DECIMAL(14, 2);
ALTER TABLE order_items ADD COLUMN shipping_cost DECIMAL(10, 2);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE categories ADD COLUMN icon_name VARCHAR(50);
ALTER TABLE customers ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN release_date DATE;
ALTER TABLE orders ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN return_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE categories ADD COLUMN seo_description TEXT;
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20);
ALTER TABLE products ADD COLUMN dimension_x DECIMAL(8, 2);
ALTER TABLE orders ADD COLUMN invoice_number VARCHAR(50);
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN process_id INT;
ALTER TABLE categories ADD COLUMN visibility_level INT;
ALTER TABLE customers ADD COLUMN region VARCHAR(50);
ALTER TABLE products ADD COLUMN dimension_y DECIMAL(8, 2);
ALTER TABLE orders ADD COLUMN is_express BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN discount_type VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE categories ADD COLUMN content_type VARCHAR(50);
ALTER TABLE customers ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE products ADD COLUMN dimension_z DECIMAL(8, 2);
ALTER TABLE orders ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN tax_rate DECIMAL(5, 2);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE categories ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN company_name VARCHAR(255);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE orders ADD COLUMN cancellation_reason TEXT;
ALTER TABLE order_items ADD COLUMN reorder_level INT;
ALTER TABLE audit_logs ADD COLUMN platform VARCHAR(50);
ALTER TABLE categories ADD COLUMN language_code VARCHAR(10);
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE orders ADD COLUMN partner_id INT;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(100);
ALTER TABLE categories ADD COLUMN priority_score INT DEFAULT 0;
ALTER TABLE customers ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN dispatch_date TIMESTAMP;
ALTER TABLE order_items ADD COLUMN base_price DECIMAL(12, 2);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE categories ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE customers ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE products ADD COLUMN packaging_type VARCHAR(50);
ALTER TABLE orders ADD COLUMN confirmation_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN vendor_id INT;
ALTER TABLE audit_logs ADD COLUMN client_id VARCHAR(100);
ALTER TABLE categories ADD COLUMN owner_id INT;
ALTER TABLE customers ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE products ADD COLUMN minimum_order_qty INT DEFAULT 1;
ALTER TABLE orders ADD COLUMN source_channel VARCHAR(50);
ALTER TABLE order_items ADD COLUMN replacement_id INT;
ALTER TABLE audit_logs ADD COLUMN log_level VARCHAR(20);