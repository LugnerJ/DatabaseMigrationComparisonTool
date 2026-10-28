DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    sku VARCHAR(50) UNIQUE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT,
    total_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

INSERT INTO categories (category_id, category_name, description) VALUES 
(1, 'Electronics', 'Devices, gadgets, and electronic components'),
(2, 'Books', 'Paperbacks, hardcovers, and e-books'),
(3, 'Clothing', 'Apparel and accessories for all ages');

INSERT INTO customers (customer_id, first_name, last_name, email, phone, loyalty_points, status) VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', '555-0101', 150, 'ACTIVE'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '555-0102', 300, 'ACTIVE'),
(3, 'Bob', 'Johnson', 'bob.johnson@example.com', '555-0103', 45, 'INACTIVE');

INSERT INTO products (product_id, product_name, category_id, unit_price, units_in_stock, sku) VALUES 
(1, 'Smartphone X', 1, 799.99, 50, 'ELEC-SMP-001'),
(2, 'Wireless Earbuds', 1, 149.99, 120, 'ELEC-AUD-002'),
(3, 'SQL Mastery Guide', 2, 45.50, 200, 'BOOK-SQL-001'),
(4, 'Cotton T-Shirt', 3, 19.99, 500, 'CLTH-TSH-001');

INSERT INTO orders (order_id, customer_id, order_date, status, shipping_address, total_amount) VALUES 
(1, 1, CURRENT_TIMESTAMP, 'COMPLETED', '123 Elm Street, Springfield, IL', 949.98),
(2, 2, CURRENT_TIMESTAMP, 'PROCESSING', '456 Oak Avenue, Shelbyville, IL', 45.50),
(3, 1, CURRENT_TIMESTAMP, 'SHIPPED', '123 Elm Street, Springfield, IL', 19.99);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount) VALUES 
(1, 1, 1, 1, 799.99, 0.00),
(2, 1, 2, 1, 149.99, 0.00),
(3, 2, 3, 1, 45.50, 0.00),
(4, 3, 4, 1, 19.99, 0.00);

GRANT CONNECT ON DATABASE postgres TO migration_user;
GRANT USAGE ON SCHEMA public TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_user;

SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;
SELECT 31;
SELECT 32;
SELECT 33;
SELECT 34;
SELECT 35;
SELECT 36;
SELECT 37;
SELECT 38;
SELECT 39;
SELECT 40;
SELECT 41;
SELECT 42;
SELECT 43;
SELECT 44;
SELECT 45;
SELECT 46;
SELECT 47;
SELECT 48;
SELECT 49;
SELECT 50;
SELECT 51;