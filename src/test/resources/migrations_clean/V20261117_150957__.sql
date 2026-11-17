DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(10),
    record_id INTEGER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_info VARCHAR(255)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

ALTER TABLE products ADD COLUMN discount_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN minimum_stock_level INTEGER DEFAULT 5;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN last_inventory_check TIMESTAMP;
ALTER TABLE products ADD COLUMN shipping_weight_kg NUMERIC(10, 3);
ALTER TABLE products ADD COLUMN customs_code VARCHAR(20);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;

ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN expected_delivery_date TIMESTAMP;
ALTER TABLE orders ADD COLUMN cancellation_reason TEXT;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(20);
ALTER TABLE orders ADD COLUMN currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN shipping_fee NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;

ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE customers ADD COLUMN company_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE customers ADD COLUMN billing_cycle_day INTEGER;

INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and Gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Print and Digital');
INSERT INTO categories (name, description) VALUES ('Furniture', 'Home and Office');
INSERT INTO categories (name, description) VALUES ('Apparel', 'Clothing and Accessories');
INSERT INTO categories (name, description) VALUES ('Toys', 'Games and Hobbies');
INSERT INTO categories (name, description) VALUES ('Groceries', 'Food and Drink');
INSERT INTO categories (name, description) VALUES ('Automotive', 'Car parts and accessories');
INSERT INTO categories (name, description) VALUES ('Beauty', 'Personal care items');
INSERT INTO categories (name, description) VALUES ('Sports', 'Equipment and apparel');
INSERT INTO categories (name, description) VALUES ('Music', 'Instruments and media');

INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Laptop', 'ELEC-001', 999.99, 50);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Novel', 'BOOK-001', 19.99, 200);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Desk Chair', 'FURN-001', 150.00, 30);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Running Shoes', 'APPA-001', 80.00, 100);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Action Figure', 'TOYS-001', 15.50, 500);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Organic Coffee', 'GROC-001', 12.00, 1000);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Headlights', 'AUTO-001', 45.00, 20);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Shampoo', 'BEAU-001', 8.50, 300);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Tennis Racket', 'SPRT-001', 120.00, 40);
INSERT INTO products (name, sku, price, stock_quantity) VALUES ('Guitar', 'MUSI-001', 300.00, 15)