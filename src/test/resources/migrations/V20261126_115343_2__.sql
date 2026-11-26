DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_service_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(12, 2) DEFAULT 0,
    shipping_address TEXT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    processed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user_role;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO app_service_user;

GRANT SELECT, INSERT, UPDATE ON categories TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON customers TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON products TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_role;
GRANT SELECT ON audit_logs TO app_user_role;

INSERT INTO categories (name, slug, description) VALUES ('Electronics', 'electronics', 'High quality electronic devices');
INSERT INTO categories (name, slug, description) VALUES ('Books', 'books', 'Paperback and Hardcover books');
INSERT INTO categories (name, slug, description) VALUES ('Home', 'home', 'Kitchen and furniture');

INSERT INTO products (category_id, sku, title, price, stock_quantity) VALUES (1, 'LAP-001', 'Laptop Pro', 1200.00, 50);
INSERT INTO products (category_id, sku, title, price, stock_quantity) VALUES (1, 'PHN-002', 'Smartphone', 800.00, 100);
INSERT INTO products (category_id, sku, title, price, stock_quantity) VALUES (2, 'BK-003', 'Database Fundamentals', 45.00, 200);

INSERT INTO customers (first_name, last_name, email, city) VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'London');

INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'shipped', 1245.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 3, 1, 45.00);

INSERT INTO audit_logs (table_name, action_type, record_id, changed_by) VALUES ('orders', 'INSERT', 1, 'system');

ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE products ALTER COLUMN title SET NOT NULL;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE customers ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE categories ADD COLUMN parent_id INTEGER;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN rating NUMERIC(3, 2);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferences TEXT;
ALTER TABLE orders ADD COLUMN delivery_date DATE;
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE products ADD COLUMN manufacturing_date DATE;
ALTER TABLE order_items ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE categories ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN origin_country VARCHAR(100);
ALTER TABLE order_items ADD COLUMN discount_applied NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20);
ALTER TABLE orders ADD COLUMN currency VARCHAR(3);
ALTER TABLE categories ADD COLUMN banner_image_url VARCHAR(500);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE orders ADD COLUMN shipping_provider VARCHAR(100);
ALTER TABLE categories ADD COLUMN seo_title VARCHAR(255);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN total_weight NUMERIC(10, 2);
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE products ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE order_items ADD COLUMN bundle_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE customers ADD COLUMN security_question TEXT;
ALTER TABLE orders ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE categories ADD COLUMN template_id VARCHAR(50);
ALTER TABLE products ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE order_items ADD COLUMN warranty_id VARCHAR(50)