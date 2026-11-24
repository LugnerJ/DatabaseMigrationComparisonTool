DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    street_address VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(50) NOT NULL,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(200),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    tax_rate NUMERIC(5, 2) DEFAULT 0.00,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    is_shipped BOOLEAN DEFAULT FALSE
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(150) NOT NULL,
    tracking_number VARCHAR(100),
    shipping_method VARCHAR(100),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    package_weight NUMERIC(8, 3),
    shipping_status VARCHAR(50) NOT NULL
);

CREATE TABLE payment_transactions (
    transaction_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50) NOT NULL,
    amount_paid NUMERIC(12, 2) NOT NULL,
    transaction_reference VARCHAR(100) UNIQUE,
    gateway_response TEXT,
    is_successful BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN discount_percent NUMERIC(5, 2) DEFAULT 0.00;

GRANT USAGE ON SCHEMA public TO migration_readonly_user;
GRANT USAGE ON SCHEMA public TO migration_readwrite_user;

GRANT SELECT ON customers TO migration_readonly_user;
GRANT SELECT ON products TO migration_readonly_user;
GRANT SELECT ON orders TO migration_readonly_user;
GRANT SELECT ON order_items TO migration_readonly_user;
GRANT SELECT ON shipping_details TO migration_readonly_user;
GRANT SELECT ON payment_transactions TO migration_readonly_user;
GRANT SELECT ON audit_logs TO migration_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipping_details TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO migration_readwrite_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE shipping_details_shipping_id_seq TO migration_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_transaction_id_seq TO migration_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_readwrite_user;

INSERT INTO customers (
    first_name, 
    last_name, 
    email, 
    phone_number, 
    date_of_birth, 
    street_address, 
    city, 
    state_province, 
    postal_code, 
    country, 
    loyalty_points
) VALUES (
    'John', 
    'Doe', 
    'john.doe@example.com', 
    '123-456-7890', 
    '1985-05-15', 
    '123 Elm St', 
    'Springfield', 
    'IL', 
    '62701', 
    'USA', 
    100
), (
    'Jane', 
    'Smith', 
    'jane.smith@example.com', 
    '987-654-3210', 
    '1990-08-22', 
    '456 Oak Ave', 
    'Chicago', 
    'IL', 
    '60614', 
    'USA', 
    250
), (
    'Alice', 
    'Johnson', 
    'alice.j@example.com', 
    NULL, 
    '1978-12-01', 
    '789 Pine Rd', 
    'Seattle', 
    'WA', 
    '98101', 
    'USA', 
    50
);

INSERT INTO products (
    sku, 
    product_name, 
    product_description, 
    price, 
    cost_price, 
    quantity_in_stock, 
    reorder_level, 
    weight_kg, 
    dimensions_cm, 
    discount_percent
) VALUES (
    'PROD-001', 
    'Ergonomic Chair', 
    'High-back office chair with lumbar support', 
    199.99, 
    120.00, 5, 
    10, 12.500, 
    '65x65x120', 
    5.00
), (
    'PROD-002', 
    'Mechanical Keyboard', 
    'RGB backlit mechanical keyboard with blue switches', 
    89.99, 
    45.00, 
    150, 
    15, 
    1.100, 
    '45x15x4', 
    0.00
), (
    'PROD-003', 
    'Wireless Mouse', 
    'Ergonomic 2.4GHz wireless mouse with optical sensor', 
    29.99, 
    12.50, 
    200, 
    20, 
    0.150, 
    '12x7x4', 
    10.00
);

INSERT INTO orders (
    customer_id, 
    required_date, 
    order_status, 
    freight_charge, 
    ship_name, 
    ship_address, 
    ship_city, 
    ship_region, 
    ship_postal_code, 
    ship_country, 
    tax_rate
) VALUES (
    1, 
    CURRENT_TIMESTAMP + INTERVAL '7 days', 
    'Pending', 
    15.00, 
    'John Doe', 
    '123 Elm St', 
    'Springfield', 
    'IL', 
    '62701', 
    'USA', 
    8.25
), (
    2, 
    CURRENT_TIMESTAMP + INTERVAL '5 days', 
    'Processing', 
    12.50, 
    'Jane Smith', 
    '456 Oak Ave', 
    'Chicago', 
    'IL', 
    '60614', 
    'USA', 
    10.25
);

INSERT INTO order_items (
    order_id, 
    product_id, 
    unit_price, 
    quantity, 
    discount
) VALUES (
    1, 
    1, 
    (SELECT price FROM products WHERE product_id = 1), 
    1, 
    0.00
), (
    1, 
    3, 
    (SELECT price FROM products WHERE product_id = 3), 
    2, 
    5.00
), (
    2, 
    2, 
    (SELECT price FROM products WHERE product_id = 2), 
    1, 
    10.00
);

UPDATE products
SET price = price * 1.05,
    updated_at = CURRENT_TIMESTAMP
WHERE quantity_in_stock < reorder_level;

UPDATE orders
SET freight_charge = COALESCE(freight_charge, 0.00) + CASE WHEN ship_country <> 'USA' THEN 50.00 ELSE 10.00 END;

INSERT INTO audit_logs (
    table_name, 
    action_performed, 
    old_values, 
    new_values
) VALUES (
    'products',
    'PRICE_UPDATE',
    'All products matching criteria',
    (
        SELECT COALESCE(STRING_AGG(product_name || ': ' || price::text, ', '), 'None')
        FROM products
        WHERE quantity_in_stock < reorder_level
    )
);

WITH order_summary AS (
    SELECT 
        o.order_id,
        c.first_name || ' ' || c.last_name AS customer_full_name,
        SUM(oi.unit_price * oi.quantity * (1 - oi.discount / 100.00)) AS subtotal,
        o.freight_charge,
        o.tax_rate,
        (SUM(oi.unit_price * oi.quantity * (1 - oi.discount / 100.00)) + o.freight_charge) * (1 + o.tax_rate / 100.00) AS total_amount
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, c.first_name, c.last_name, o.freight_charge, o.tax_rate
)
SELECT 
    order_id,
    customer_full_name,
    subtotal,
    freight_charge,
    tax_rate,
    total_amount,
    CASE 
        WHEN total_amount > 150.00 THEN 'High Value Order'
        ELSE 'Standard Value Order'
    END AS value_category
FROM order_summary;