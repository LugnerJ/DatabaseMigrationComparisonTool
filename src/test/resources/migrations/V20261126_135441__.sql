DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 0
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_kg DECIMAL(10, 3),
    dimensions_cm VARCHAR(50),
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
    postal_code VARCHAR(20),
    country VARCHAR(100),
    account_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount DECIMAL(14, 2) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT,
    processed_by VARCHAR(100),
    archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0.00,
    tax_rate DECIMAL(5, 4) DEFAULT 0.0000,
    line_total DECIMAL(14, 2) GENERATED ALWAYS AS ((quantity * unit_price) - discount_amount) STORED,
    expected_delivery DATE
);
GRANT SELECT, INSERT, UPDATE ON categories TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
INSERT INTO categories (name, description, priority) VALUES ('Electronics', 'Devices and gadgets', 10);
INSERT INTO categories (name, description, priority) VALUES ('Books', 'Hardcover and paperbacks', 5);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'ELEC-001', 'Laptop', 1200.00, 50);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'ELEC-002', 'Mouse', 25.00, 200);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (2, 'BOOK-001', 'PostgreSQL Guide', 45.00, 100);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'PENDING', 1225.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.00);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE products ADD COLUMN brand_id INT;
ALTER TABLE products ADD COLUMN supplier_id INT;
ALTER TABLE products ADD COLUMN warranty_months INT;
ALTER TABLE orders ADD COLUMN currency_code CHAR(3);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE categories ADD COLUMN parent_id INT;
ALTER TABLE categories ADD COLUMN display_order INT;
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE products ADD COLUMN is_taxable BOOLEAN DEFAULT TRUE;
ALTER TABLE products ADD COLUMN minimum_stock_level INT DEFAULT 10;
ALTER TABLE products ADD COLUMN reorder_point INT DEFAULT 20;
ALTER TABLE orders ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE orders ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE orders ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN gift_message TEXT;
ALTER TABLE order_items ADD COLUMN assembly_required BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE customers ADD COLUMN last_updated_ip VARCHAR(45);
ALTER TABLE customers ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN email_verification_date TIMESTAMP;
ALTER TABLE products ADD COLUMN tags TEXT[];
ALTER TABLE products ADD COLUMN specs_data TEXT;
ALTER TABLE products ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';
ALTER TABLE orders ADD COLUMN promo_code_id INT;
ALTER TABLE orders ADD COLUMN affiliate_id INT;
ALTER TABLE orders ADD COLUMN settlement_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN warranty_id INT;
ALTER TABLE order_items ADD COLUMN restocking_fee DECIMAL(12, 2) DEFAULT 0.00;
ALTER TABLE order_items ADD COLUMN supplier_cost DECIMAL(12, 2) DEFAULT 0.00;