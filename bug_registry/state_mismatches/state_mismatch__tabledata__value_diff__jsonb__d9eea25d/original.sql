DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT,
    country VARCHAR(50) NOT NULL,
    registered_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    sku VARCHAR(50) UNIQUE NOT NULL,
    details JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(30) DEFAULT 'Pending' NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    carrier VARCHAR(50) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(30) NOT NULL,
    shipped_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    change_amount INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE payment_transactions (
    transaction_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    status VARCHAR(30) NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL,
    review_text TEXT,
    submitted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);
commit;
ALTER TABLE products ADD CONSTRAINT fk_products_categories FOREIGN KEY (category_id) REFERENCES categories (category_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id);
ALTER TABLE shipments ADD CONSTRAINT fk_shipments_orders FOREIGN KEY (order_id) REFERENCES orders (order_id);
ALTER TABLE inventory_logs ADD CONSTRAINT fk_inventory_logs_products FOREIGN KEY (product_id) REFERENCES products (product_id);
ALTER TABLE payment_transactions ADD CONSTRAINT fk_payment_transactions_orders FOREIGN KEY (order_id) REFERENCES orders (order_id);
ALTER TABLE customer_reviews ADD CONSTRAINT fk_customer_reviews_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
ALTER TABLE customer_reviews ADD CONSTRAINT fk_customer_reviews_products FOREIGN KEY (product_id) REFERENCES products (product_id);

GRANT SELECT ON categories TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON shipments TO app_reader;
GRANT SELECT ON inventory_logs TO app_reader;
GRANT SELECT ON payment_transactions TO app_reader;
GRANT SELECT ON customer_reviews TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_logs TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_reviews TO app_writer;

INSERT INTO categories (name, description)
SELECT 
    'Category_' || i AS name,
    'This is a long descriptive column details for category number ' || i || ' generated dynamically via SQL routines.' AS description
FROM generate_series(1, 15) i;

INSERT INTO customers (first_name, last_name, email, age, country, active)
SELECT 
    'First_' || i AS first_name,
    'Last_' || i AS last_name,
    'user_' || i || '@complex-migration-domain.org' AS email,
    (20 + (i * 7) % 55) AS age,
    CASE 
        WHEN i % 5 = 0 THEN 'Germany'
        WHEN i % 5 = 1 THEN 'United States'
        WHEN i % 5 = 2 THEN 'Canada'
        WHEN i % 5 = 3 THEN 'United Kingdom'
        ELSE 'France'
    END AS country,
    CASE WHEN i % 13 = 0 THEN FALSE ELSE TRUE END AS active
FROM generate_series(1, 100) i;

INSERT INTO products (category_id, name, price, stock, sku, details)
SELECT 
    ((i % 15) + 1) AS category_id,
    'Product_Name_' || i AS name,
    ROUND((10.50 + (i * 12.34) - (i * 2.50))::numeric % 1500.00 + 5.00, 2) AS price,
    (5 + (i * 13) % 250) AS stock,
    'SKU-' || UPPER(SUBSTRING(MD5(i::text) FROM 1 FOR 8)) || '-' || i AS sku,
    ('{"weight_grams": ' || (100 + (i * 45) % 5000) || ', "dimensions": {"width": ' || (5 + (i * 2) % 30) || ', "height": ' || (10 + (i * 3) % 40) || '}, "batch_id": ' || i || '}')::jsonb AS details
FROM generate_series(1, 150) i;

INSERT INTO orders (customer_id, order_date, total_amount, status)
SELECT 
    ((i * 7) % 100) + 1 AS customer_id,
    CURRENT_TIMESTAMP - (i || ' hours')::INTERVAL AS order_date,
    0.00 AS total_amount,
    CASE 
        WHEN i % 7 = 0 THEN 'Pending'
        WHEN i % 7 = 1 THEN 'Processing'
        WHEN i % 7 = 2 THEN 'Shipped'
        WHEN i % 7 = 3 THEN 'Delivered'
        WHEN i % 7 = 4 THEN 'Cancelled'
        ELSE 'Completed'
    END AS status
FROM generate_series(1, 120) i;
commit;
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT 
    o.order_id,
    p.product_id,
    ((o.order_id * p.product_id) % 5) + 1 AS quantity,
    p.price AS unit_price
FROM orders o
JOIN products p ON p.product_id = (((o.order_id * 17) % 150) + 1)
LIMIT 200;

UPDATE orders o
SET total_amount = COALESCE((
    SELECT SUM(oi.quantity * oi.unit_price) 
    FROM order_items oi 
    WHERE oi.order_id = o.order_id
), 0.00);

INSERT INTO shipments (order_id, carrier, tracking_number, status, shipped_at)
SELECT 
    order_id,
    CASE 
        WHEN order_id % 3 = 0 THEN 'DHL Express'
        WHEN order_id % 3 = 1 THEN 'FedEx Global'
        ELSE 'UPS Overnight'
    END AS carrier,
    'TRK-' || UPPER(SUBSTRING(MD5((order_id * 99)::text) FROM 1 FOR 12)) AS tracking_number,
    'In-Transit' AS status,
    order_date + (12 || ' hours')::INTERVAL AS shipped_at
FROM orders
WHERE status IN ('Shipped', 'Delivered', 'Completed');

INSERT INTO inventory_logs (product_id, change_amount, reason)
SELECT 
    product_id,
    -5 AS change_amount,
    'Deduction due to complex migration test scenario for product ID ' || product_id AS reason
FROM products
WHERE stock > 10
LIMIT 50;

INSERT INTO payment_transactions (order_id, amount, payment_method, status)
SELECT 
    order_id,
    total_amount,
    CASE 
        WHEN order_id % 4 = 0 THEN 'Credit Card'
        WHEN order_id % 4 = 1 THEN 'PayPal'
        WHEN order_id % 4 = 2 THEN 'Bank Transfer'
        ELSE 'Apple Pay'
    END AS payment_method,
    CASE 
        WHEN status = 'Cancelled' THEN 'Refunded'
        WHEN status = 'Pending' THEN 'Authorized'
        ELSE 'Captured'
    END AS status
FROM orders;
commit;
INSERT INTO customer_reviews (customer_id, product_id, rating, review_text)
SELECT 
    customer_id,
    ((order_id * 3) % 150) + 1 AS product_id,
    ((order_id % 5) + 1) AS rating,
    'The product was corresponding to quality score ' || ((order_id % 5) + 1) || '. Dynamic review details included.' AS review_text
FROM orders
WHERE status = 'Completed' OR status = 'Delivered';

SELECT 
    'Migration Completed Successfully!' AS status,
    (SELECT COUNT(*) FROM customers) AS customer_count,
    (SELECT COUNT(*) FROM products) AS product_count,
    (SELECT COUNT(*) FROM orders) AS order_count;