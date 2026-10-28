DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP SEQUENCE IF EXISTS audit_logs_seq;
DROP SEQUENCE IF EXISTS inventory_logs_seq;
DROP SEQUENCE IF EXISTS order_items_seq;
DROP SEQUENCE IF EXISTS orders_seq;
DROP SEQUENCE IF EXISTS products_seq;
DROP SEQUENCE IF EXISTS categories_seq;
DROP SEQUENCE IF EXISTS customers_seq;

DROP USER IF EXISTS app_read_write_user;
DROP USER IF EXISTS app_reporting_user;

CREATE USER app_read_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE categories_seq START WITH 1000 INCREMENT BY 1;
CREATE SEQUENCE products_seq START WITH 5000 INCREMENT BY 1;
CREATE SEQUENCE customers_seq START WITH 10000 INCREMENT BY 1;
CREATE SEQUENCE orders_seq START WITH 100000 INCREMENT BY 1;
CREATE SEQUENCE order_items_seq START WITH 500000 INCREMENT BY 1;
CREATE SEQUENCE inventory_logs_seq START WITH 1000000 INCREMENT BY 1;
CREATE SEQUENCE audit_logs_seq START WITH 1 INCREMENT BY 1;

CREATE TABLE categories (
    category_id INTEGER DEFAULT nextval('categories_seq') PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_category_name CHECK (length(trim(category_name)) >= 3)
);

CREATE TABLE customers (
    customer_id INTEGER DEFAULT nextval('customers_seq') PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    tier VARCHAR(20) DEFAULT 'BRONZE',
    total_spent NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_customer_email UNIQUE (email),
    CONSTRAINT chk_customer_email CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_customer_tier CHECK (tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM'))
);

CREATE TABLE products (
    product_id INTEGER DEFAULT nextval('products_seq') PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    minimum_stock_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_product_sku UNIQUE (sku),
    CONSTRAINT chk_product_price CHECK (price >= 0.00),
    CONSTRAINT chk_product_cost CHECK (cost >= 0.00),
    CONSTRAINT chk_product_profit CHECK (price >= cost),
    CONSTRAINT chk_stock_quantity CHECK (stock_quantity >= 0),
    CONSTRAINT chk_sku_format CHECK (sku ~ '^[A-Z]{4}-[0-9]{4}$')
);

CREATE TABLE orders (
    order_id INTEGER DEFAULT nextval('orders_seq') PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_street VARCHAR(150) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(50) NOT NULL,
    shipping_zip VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_fee NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50),
    estimated_delivery_date DATE,
    CONSTRAINT chk_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED')),
    CONSTRAINT chk_positive_totals CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND shipping_fee >= 0 AND total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id INTEGER DEFAULT nextval('order_items_seq') PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_order_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_item_price CHECK (unit_price >= 0),
    CONSTRAINT chk_order_item_discount CHECK (discount_applied >= 0 AND discount_applied <= unit_price)
);

CREATE TABLE inventory_logs (
    log_id INTEGER DEFAULT nextval('inventory_logs_seq') PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_change INTEGER NOT NULL,
    reason VARCHAR(100) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_quantity_change CHECK (quantity_change <> 0)
);

CREATE TABLE audit_logs (
    log_id INTEGER DEFAULT nextval('audit_logs_seq') PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    old_state TEXT,
    new_state TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE customers ADD COLUMN nickname VARCHAR(50);
ALTER TABLE customers DROP COLUMN nickname;

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and tech hardware equipment'),
('Home & Kitchen', 'Appliances, furniture, and kitchen tools'),
('Apparel', 'Clothing, footwear, and accessories'),
('Books', 'Physical and electronic books across genres');

INSERT INTO products (category_id, product_name, sku, price, cost, stock_quantity, minimum_stock_level)
SELECT
    c.category_id,
    val.name,
    val.sku,
    val.price,
    val.cost,
    val.stock,
    val.min_stock
FROM categories c
JOIN (
    VALUES
    ('Electronics', 'Quantum Smart TV', 'ELEC-9081', 1299.99, 850.00, 45, 5),
    ('Electronics', 'Aero Wireless Earbuds', 'ELEC-4412', 149.99, 65.00, 120, 15),
    ('Home & Kitchen', 'Stainless Steel Blender', 'KITC-5521', 89.99, 40.00, 60, 10),
    ('Home & Kitchen', 'Ergonomic Office Chair', 'KITC-1109', 249.99, 110.00, 25, 5),
    ('Apparel', 'Classic Denim Jacket', 'APPA-3021', 79.99, 30.00, 85, 20),
    ('Apparel', 'Running Shoes Pro', 'APPA-8832', 120.00, 50.00, 150, 25),
    ('Books', 'Introduction to SQL', 'BOOK-7711', 49.99, 15.00, 300, 50),
    ('Books', 'The Art of Programming', 'BOOK-9900', 59.99, 22.00, 140, 30)
) AS val(cat_name, name, sku, price, cost, stock, min_stock)
ON c.category_name = val.cat_name;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, tier, total_spent) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0199', '1988-04-12', 'GOLD', 1250.50),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0144', '1992-09-25', 'SILVER', 450.00),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0177', '1975-12-05', 'PLATINUM', 3400.75),
('Diana', 'Prince', 'diana.prince@example.com', '555-0111', '1985-03-18', 'BRONZE', 50.00),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '555-0100', '1990-07-07', 'BRONZE', 0.00);

INSERT INTO orders (customer_id, order_date, order_status, shipping_street, shipping_city, shipping_state, shipping_zip, shipping_country, subtotal_amount, tax_amount, discount_amount, shipping_fee, total_amount, payment_method, estimated_delivery_date)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    'DELIVERED',
    '123 Maple St',
    'Springfield',
    'IL',
    '62701',
    'USA',
    1449.98,
    ROUND(1449.98 * 0.0825, 2),
    50.00,
    15.00,
    ROUND(1449.98 + (1449.98 * 0.0825) + 15.00 - 50.00, 2),
    'Credit Card',
    (CURRENT_DATE - INTERVAL '2 days')::date
FROM customers c WHERE c.email = 'alice.smith@example.com';

INSERT INTO orders (customer_id, order_date, order_status, shipping_street, shipping_city, shipping_state, shipping_zip, shipping_country, subtotal_amount, tax_amount, discount_amount, shipping_fee, total_amount, payment_method, estimated_delivery_date)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - INTERVAL '2 days',
    'PROCESSING',
    '456 Oak Ave',
    'Metropolis',
    'NY',
    '10001',
    'USA',
    329.98,
    ROUND(329.98 * 0.0875, 2),
    0.00,
    10.00,
    ROUND(329.98 + (329.98 * 0.0875) + 10.00 - 0.00, 2),
    'PayPal',
    (CURRENT_DATE + INTERVAL '3 days')::date
FROM customers c WHERE c.email = 'bob.johnson@example.com';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    50.00,
    (p.price - 50.00) * 1
FROM orders o, products p
WHERE o.customer_id = (SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com')
  AND p.sku = 'ELEC-9081';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    0.00,
    p.price * 1
FROM orders o, products p
WHERE o.customer_id = (SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com')
  AND p.sku = 'ELEC-4412'
  AND o.order_id = (SELECT MIN(order_id) FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com'));

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    0.00,
    p.price * 1
FROM orders o, products p
WHERE o.customer_id = (SELECT customer_id FROM customers WHERE email = 'bob.johnson@example.com')
  AND p.sku = 'KITC-1109';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price)
SELECT
    o.order_id,
    p.product_id,
    1,
    p.price,
    0.00,
    p.price * 1
FROM orders o, products p
WHERE o.customer_id = (SELECT customer_id FROM customers WHERE email = 'bob.johnson@example.com')
  AND p.sku = 'APPA-3021';

INSERT INTO inventory_logs (product_id, quantity_change, reason)
SELECT product_id, stock_quantity, 'Initial Migration Stock Load' FROM products;

UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE sku IN ('ELEC-9081', 'ELEC-4412', 'KITC-1109', 'APPA-3021');

INSERT INTO inventory_logs (product_id, quantity_change, reason)
SELECT product_id, -1, 'Migration Order Fulfillment Deduction'
FROM products
WHERE sku IN ('ELEC-9081', 'ELEC-4412', 'KITC-1109', 'APPA-3021');

INSERT INTO audit_logs (table_name, operation_type, record_id, old_state, new_state)
SELECT
    'DATABASE_INITIALIZATION',
    'SYSTEM_STARTUP',
    1,
    'PRE_MIGRATION_BLANK_DB',
    'SUCCESS: Migrated ' ||
    (SELECT COUNT(*) FROM categories)::text || ' categories, ' ||
    (SELECT COUNT(*) FROM products)::text || ' products, ' ||
    (SELECT COUNT(*) FROM customers)::text || ' customers, and ' ||
    (SELECT COUNT(*) FROM orders)::text || ' sample orders. ' ||
    'Total active inventory value: $' ||
    COALESCE((SELECT TRIM(TO_CHAR(SUM(price * stock_quantity), '999,999.99')) FROM products), '0.00') ||
    '. Highly secure permissions configured.'
;

GRANT USAGE ON SCHEMA public TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_read_write_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_read_write_user;

GRANT USAGE ON SCHEMA public TO app_reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporting_user;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public FROM app_reporting_user;