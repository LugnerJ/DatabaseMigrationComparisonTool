DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0
);
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price DECIMAL(15, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2) NOT NULL,
    order_status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT
);
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase DECIMAL(15, 2) NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    executed_by VARCHAR(100),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    query_details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;
GRANT SELECT ON TABLE customers TO read_only_user;
GRANT SELECT ON TABLE categories TO read_only_user;
GRANT SELECT ON TABLE products TO read_only_user;
GRANT SELECT ON TABLE orders TO read_only_user;
GRANT SELECT ON TABLE order_items TO read_only_user;
INSERT INTO categories (category_id, category_name, description) VALUES (1, 'Electronics', 'Electronic devices and gadgets');
INSERT INTO categories (category_id, category_name, description) VALUES (2, 'Books', 'Physical and digital books');
INSERT INTO products (product_id, product_name, sku, category_id, unit_price, stock_quantity) VALUES (101, 'Smartphone X', 'SMART-X-001', 1, 899.99, 50);
INSERT INTO products (product_id, product_name, sku, category_id, unit_price, stock_quantity) VALUES (102, 'Laptop Pro', 'LAPT-P-002', 1, 1500.00, 20);
INSERT INTO products (product_id, product_name, sku, category_id, unit_price, stock_quantity) VALUES (103, 'PostgreSQL Guide', 'BOOK-PG-003', 2, 45.00, 100);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (order_id, customer_id, total_amount, order_status) VALUES (5001, 1, 899.99, 'PENDING');
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price_at_purchase) VALUES (9001, 5001, 101, 1, 899.99);
INSERT INTO audit_logs (table_name, operation_type, executed_by, query_details) VALUES ('customers', 'INSERT', 'admin', 'Inserted record for John Doe');
INSERT INTO audit_logs (table_name, operation_type, executed_by, query_details) VALUES ('orders', 'INSERT', 'application_user', 'Placed order for Smartphone X');
ALTER TABLE products ADD COLUMN discount_price DECIMAL(15, 2);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN address_city VARCHAR(100);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE order_items ADD COLUMN discount_applied DECIMAL(5, 2);
ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE products ALTER COLUMN product_name SET DATA TYPE VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE categories ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE products RENAME COLUMN stock_quantity TO available_stock;
ALTER TABLE customers RENAME COLUMN account_balance TO wallet_balance;