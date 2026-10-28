DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_name VARCHAR(100),
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_code VARCHAR(20),
    reserved_quantity INTEGER DEFAULT 0,
    last_audit DATE
);

GRANT SELECT, INSERT, UPDATE ON categories, products, customers, orders, order_items TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (category_name, description) VALUES ('Books', 'Educational and entertainment');
INSERT INTO categories (category_name, description) VALUES ('Home', 'Furniture and decor');
INSERT INTO categories (category_name, description) VALUES ('Clothing', 'Apparel and footwear');
INSERT INTO categories (category_name, description) VALUES ('Toys', 'Games for all ages');
INSERT INTO categories (category_name, description) VALUES ('Sports', 'Equipment and apparel');
INSERT INTO categories (category_name, description) VALUES ('Automotive', 'Parts and accessories');
INSERT INTO categories (category_name, description) VALUES ('Health', 'Personal care items');
INSERT INTO categories (category_name, description) VALUES ('Garden', 'Plants and tools');
INSERT INTO categories (category_name, description) VALUES ('Music', 'Instruments and media');

INSERT INTO products (category_id, product_name, sku, price) VALUES (1, 'Smartphone', 'PHN-001', 699.99);
INSERT INTO products (category_id, product_name, sku, price) VALUES (1, 'Laptop', 'LPT-002', 1200.00);
INSERT INTO products (category_id, product_name, sku, price) VALUES (2, 'SQL Guide', 'BOK-001', 45.00);
INSERT INTO products (category_id, product_name, sku, price) VALUES (3, 'Desk Lamp', 'HME-001', 25.50);
INSERT INTO products (category_id, product_name, sku, price) VALUES (4, 'T-Shirt', 'CLT-001', 19.99);
INSERT INTO products (category_id, product_name, sku, price) VALUES (5, 'Puzzle', 'TOY-001', 15.00);
INSERT INTO products (category_id, product_name, sku, price) VALUES (6, 'Dumbbell', 'SPT-001', 30.00);
INSERT INTO products (category_id, product_name, sku, price) VALUES (7, 'Oil Filter', 'AUT-001', 12.00);
INSERT INTO products (category_id, product_name, sku, price) VALUES (8, 'Toothbrush', 'HLT-001', 5.00);
INSERT INTO products (category_id, product_name, sku, price) VALUES (9, 'Garden Shovel', 'GRD-001', 18.00);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.brown@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'White', 'bob.white@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com');

INSERT INTO orders (customer_id, total_amount) VALUES (1, 744.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 3, 1, 45.00);

ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE customers ADD COLUMN address TEXT;
ALTER TABLE customers ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE order_items ADD COLUMN discount_applied NUMERIC(5, 2);
ALTER TABLE product_inventory ADD COLUMN reorder_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20);