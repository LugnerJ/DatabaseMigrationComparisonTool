DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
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
    zip_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets'), ('Books', 'Hardcover and softcover books'), ('Home', 'Furniture and home decor'), ('Apparel', 'Clothing and accessories'), ('Sports', 'Equipment for athletic activities');
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com'), ('Jane', 'Smith', 'jane.smith@example.com'), ('Robert', 'Brown', 'robert.b@example.com'), ('Emily', 'Davis', 'emily.d@example.com'), ('Michael', 'Wilson', 'michael.w@example.com');
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50), (1, 'ELEC-002', 'Laptop', 1200.00, 20), (2, 'BOOK-001', 'Postgres Guide', 45.00, 100), (3, 'HOME-001', 'Lamp', 25.50, 75), (4, 'APPR-001', 'T-Shirt', 15.00, 200);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'completed', 744.99), (2, 'pending', 45.00), (3, 'shipped', 1200.00), (4, 'cancelled', 0.00), (5, 'completed', 40.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 699.99), (1, 3, 1, 45.00), (2, 3, 1, 45.00), (3, 2, 1, 1200.00), (5, 4, 1, 25.50), (5, 5, 1, 15.00);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE order_items ADD COLUMN discount_applied NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE products ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE order_items ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE customers ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN internal_memo TEXT;
ALTER TABLE products ADD COLUMN release_date DATE;
ALTER TABLE categories ADD COLUMN parent_category_id INTEGER;
ALTER TABLE order_items ADD COLUMN returned_quantity INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE customers ADD COLUMN account_status VARCHAR(50);
ALTER TABLE orders ADD COLUMN estimated_delivery TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN image_url VARCHAR(500);
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE order_items ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_url VARCHAR(1000);
ALTER TABLE customers ADD COLUMN registration_source VARCHAR(100);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE products ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE order_items ADD COLUMN customs_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE customers ADD COLUMN preferences_json TEXT;
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE categories ADD COLUMN meta_description VARCHAR(500);
ALTER TABLE order_items ADD COLUMN warehouse_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN tax_total NUMERIC(12, 2);
ALTER TABLE products ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE categories ADD COLUMN seo_keyword VARCHAR(255);
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(255);
ALTER TABLE customers ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE orders ADD COLUMN invoice_number VARCHAR(100);
ALTER TABLE products ADD COLUMN country_of_origin VARCHAR(100);
ALTER TABLE categories ADD COLUMN custom_css TEXT;
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN client_id VARCHAR(100)