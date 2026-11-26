DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 0,
    parent_id INT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    brand VARCHAR(100),
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    weight NUMERIC(10, 3),
    dimensions VARCHAR(50),
    color VARCHAR(50),
    material VARCHAR(100),
    tags TEXT[],
    meta_data TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 TEXT,
    address_line2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    date_of_birth DATE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    loyalty_points INT DEFAULT 0,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(15, 2),
    shipping_fee NUMERIC(15, 2),
    currency VARCHAR(3) DEFAULT 'USD',
    payment_method VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    notes TEXT,
    is_gift BOOLEAN DEFAULT FALSE
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(10, 2) DEFAULT 0.00,
    subtotal NUMERIC(12, 2) NOT NULL
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_user_read;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

GRANT USAGE ON SCHEMA public TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Physical and digital books');
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('ELEC-001', 'Laptop', 999.99, 50);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('BOOK-001', 'Postgres Guide', 49.99, 200);

ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE customers ADD COLUMN gender VARCHAR(10);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE categories ADD COLUMN icon_url TEXT;

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'PENDING', 1049.98);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 1, 1, 999.99, 999.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 2, 1, 49.99, 49.99);

UPDATE products SET discount_price = 899.99 WHERE sku = 'ELEC-001';
UPDATE customers SET loyalty_points = 100 WHERE email = 'john.doe@example.com';
UPDATE orders SET status = 'SHIPPED' WHERE order_id = 1;

ALTER TABLE categories RENAME COLUMN description TO details;
ALTER TABLE products RENAME COLUMN name TO title;
ALTER TABLE customers RENAME COLUMN phone TO contact_number;
ALTER TABLE orders RENAME COLUMN notes TO internal_notes;
ALTER TABLE order_items RENAME COLUMN discount TO promo_discount;

ALTER TABLE products ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE customers ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE orders ALTER COLUMN currency TYPE VARCHAR(5);
ALTER TABLE categories ALTER COLUMN name TYPE VARCHAR(100);
ALTER TABLE order_items ALTER COLUMN quantity SET DEFAULT 1;

ALTER TABLE products ADD COLUMN supplier_id INT;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE orders ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE order_items ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;

UPDATE products SET supplier_id = 101 WHERE sku = 'ELEC-001';
UPDATE customers SET preferred_language = 'EN' WHERE email = 'john.doe@example.com';
UPDATE categories SET slug = 'electronics' WHERE name = 'Electronics';
UPDATE order_items SET gift_wrap = TRUE WHERE item_id = 1;

ALTER TABLE customers ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE orders ALTER COLUMN order_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE products ALTER COLUMN price SET DEFAULT 0.00;
ALTER TABLE categories ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE order_items ALTER COLUMN unit_price SET DEFAULT 0.00;

ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN is_cancelled BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;

UPDATE products SET is_discontinued = FALSE;
UPDATE customers SET is_deleted = FALSE;
UPDATE orders SET is_cancelled = FALSE;
UPDATE categories SET is_featured = TRUE WHERE name = 'Electronics';
UPDATE order_items SET is_returned = FALSE;

ALTER TABLE orders ADD COLUMN processed_by_admin_id INT;
ALTER TABLE customers ADD COLUMN address_hash VARCHAR(64);
ALTER TABLE products ADD COLUMN manufacturing_date DATE;
ALTER TABLE categories ADD COLUMN display_order INT DEFAULT 1;
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(20);

ALTER TABLE products ADD COLUMN warranty_months INT DEFAULT 12;
ALTER TABLE customers ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE orders ADD COLUMN payment_transaction_id VARCHAR(255);
ALTER TABLE categories ADD COLUMN image_path TEXT;
ALTER TABLE order_items ADD COLUMN fulfillment_date DATE;

ALTER TABLE products ADD COLUMN shipping_weight_class VARCHAR(10);
ALTER TABLE customers ADD COLUMN opt_in_marketing BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN delivery_instructions TEXT;
ALTER TABLE categories ADD COLUMN seo_title VARCHAR(255);
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);