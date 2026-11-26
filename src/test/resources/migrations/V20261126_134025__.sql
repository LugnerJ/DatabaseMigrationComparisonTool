DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 0,
    internal_code VARCHAR(50),
    slug VARCHAR(255) UNIQUE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) DEFAULT 0.00,
    stock_quantity INT DEFAULT 0,
    is_taxable BOOLEAN DEFAULT TRUE,
    weight_kg DECIMAL(8, 3),
    dimensions VARCHAR(100),
    manufacturer VARCHAR(255),
    warranty_months INT,
    tags TEXT[],
    meta_data TEXT,
    is_deleted BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    loyalty_points INT DEFAULT 0,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount DECIMAL(12, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT,
    is_gift BOOLEAN DEFAULT FALSE,
    currency_code CHAR(3) DEFAULT 'USD'
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0.00,
    tax_rate DECIMAL(5, 4) DEFAULT 0.0000,
    line_total DECIMAL(12, 2),
    return_status VARCHAR(50),
    shipment_date TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON categories TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON customers TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user_write;

ALTER TABLE products ADD COLUMN discount_price DECIMAL(12,2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN supplier_id INT;
ALTER TABLE products ADD COLUMN reorder_level INT DEFAULT 10;
ALTER TABLE products ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE products ADD COLUMN display_order INT;

ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN preferences TEXT;
ALTER TABLE customers ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN security_question TEXT;

ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN actual_delivery DATE;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN discount_applied DECIMAL(12,2);

INSERT INTO categories (name, slug) VALUES ('Electronics', 'electronics');
INSERT INTO categories (name, slug) VALUES ('Books', 'books');
INSERT INTO categories (name, slug) VALUES ('Home Decor', 'home-decor');
INSERT INTO categories (name, slug) VALUES ('Apparel', 'apparel');
INSERT INTO categories (name, slug) VALUES ('Sports', 'sports');

INSERT INTO products (sku, name, price, category_id) VALUES ('E001', 'Smartphone', 699.99, 1);
INSERT INTO products (sku, name, price, category_id) VALUES ('E002', 'Laptop', 1200.00, 1);
INSERT INTO products (sku, name, price, category_id) VALUES ('B001', 'Novel', 15.50, 2);
INSERT INTO products (sku, name, price, category_id) VALUES ('H001', 'Lamp', 45.00, 3);
INSERT INTO products (sku, name, price, category_id) VALUES ('A001', 'T-Shirt', 20.00, 4);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.brown@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'White', 'bob.white@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Green', 'charlie.green@example.com');

INSERT INTO orders (customer_id, total_amount) VALUES (1, 715.49);
INSERT INTO orders (customer_id, total_amount) VALUES (2, 1200.00);
INSERT INTO orders (customer_id, total_amount) VALUES (3, 45.00);
INSERT INTO orders (customer_id, total_amount) VALUES (4, 20.00);
INSERT INTO orders (customer_id, total_amount) VALUES (5, 0.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 3, 1, 15.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 2, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 4, 1, 45.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4, 5, 1, 20.00);