DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP FUNCTION IF EXISTS public.clean_up_user(TEXT);

CREATE FUNCTION public.clean_up_user(usr TEXT) RETURNS void AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = usr) THEN
    EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM ' || quote_ident(usr);
    EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM ' || quote_ident(usr);
    EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM ' || quote_ident(usr);
    EXECUTE 'DROP USER ' || quote_ident(usr);
  END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_up_user('app_developer');
SELECT public.clean_up_user('reporting_analyst');
SELECT public.clean_up_user('inventory_manager');

DROP FUNCTION public.clean_up_user(TEXT);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    account_balance NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    category_name VARCHAR(100),
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_level INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE inventory_log (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    quantity_changed INTEGER NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    performed_by VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id BIGINT,
    old_value TEXT,
    new_value TEXT,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_inventory_log_product_id ON inventory_log(product_id);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN supplier_id BIGINT;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO reporting_analyst;
GRANT USAGE ON SCHEMA public TO inventory_manager;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_log TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;

GRANT SELECT ON TABLE customers TO reporting_analyst;
GRANT SELECT ON TABLE products TO reporting_analyst;
GRANT SELECT ON TABLE orders TO reporting_analyst;
GRANT SELECT ON TABLE order_items TO reporting_analyst;
GRANT SELECT ON TABLE inventory_log TO reporting_analyst;
GRANT SELECT ON TABLE audit_logs TO reporting_analyst;

GRANT SELECT, UPDATE ON TABLE products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_log TO inventory_manager;
GRANT SELECT ON TABLE customers TO inventory_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO inventory_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_log_log_id_seq TO inventory_manager;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, account_balance, notes) VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890', '1985-05-12', 150.00, 'VIP customer since 2020'),
('Jane', 'Smith', 'jane.smith@example.com', '098-765-4321', '1990-08-23', 0.00, 'Prefers email communication'),
('Alice', 'Johnson', 'alice.j@example.com', '555-019-2834', '1978-11-02', 450.50, 'Requires signature on delivery'),
('Bob', 'Miller', 'bob.miller@example.com', '555-043-2192', '1995-03-15', 12.75, NULL),
('Charlie', 'Brown', 'charlie.b@example.com', '555-011-2233', '2000-10-10', 0.00, 'New customer promotion applied');

INSERT INTO products (sku, product_name, category_name, unit_price, stock_level, reorder_level, description, supplier_id) VALUES
('PROD-001', 'High-Performance Laptop', 'Electronics', 1299.99, 50, 5, '15 inch display, 16GB RAM, 512GB SSD', 101),
('PROD-002', 'Wireless Noise-Cancelling Headphones', 'Electronics', 199.99, 120, 15, 'Over-ear headphones with 30-hour battery life', 102),
('PROD-003', 'Ergonomic Office Chair', 'Furniture', 349.50, 30, 8, 'Lumbar support, adjustable armrests and height', 103),
('PROD-004', 'Stainless Steel Water Bottle', 'Home & Kitchen', 24.99, 500, 50, 'Double-walled vacuum insulated, 32 oz', 104),
('PROD-005', 'Mechanical Gaming Keyboard', 'Electronics', 89.99, 75, 10, 'RGB backlit, tactile blue switches', 101);

INSERT INTO orders (customer_id, order_date, shipping_address, billing_address, order_status, total_amount, tax_amount, discount_amount) VALUES
(
    (SELECT customer_id FROM customers WHERE email = 'john.doe@example.com'),
    CURRENT_TIMESTAMP - INTERVAL '10 days',
    '123 Main St, Springfield, OR 97477',
    '123 Main St, Springfield, OR 97477',
    'Delivered',
    1499.98,
    120.00,
    20.00
),
(
    (SELECT customer_id FROM customers WHERE email = 'alice.j@example.com'),
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    '456 Oak Rd, Seattle, WA 98101',
    '456 Oak Rd, Seattle, WA 98101',
    'Shipped',
    349.50,
    28.00,
    0.00
),
(
    (SELECT customer_id FROM customers WHERE email = 'bob.miller@example.com'),
    CURRENT_TIMESTAMP - INTERVAL '1 day',
    '789 Pine Ave, Portland, OR 97201',
    '789 Pine Ave, Portland, OR 97201',
    'Pending',
    114.98,
    9.20,
    5.00
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) VALUES
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'john.doe@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-001'),
    1,
    1299.99,
    0.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'john.doe@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-002'),
    1,
    199.99,
    20.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alice.j@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-003'),
    1,
    349.50,
    0.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'bob.miller@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-004'),
    1,
    24.99,
    5.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'bob.miller@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'PROD-005'),
    1,
    89.99,
    0.00
);

INSERT INTO inventory_log (product_id, quantity_changed, transaction_type, remarks) VALUES
((SELECT product_id FROM products WHERE sku = 'PROD-001'), 50, 'Restock', 'Initial stock import from manufacturer'),
((SELECT product_id FROM products WHERE sku = 'PROD-002'), 120, 'Restock', 'Bulk warehouse receipt'),
((SELECT product_id FROM products WHERE sku = 'PROD-003'), 30, 'Restock', 'Supplier delivery'),
((SELECT product_id FROM products WHERE sku = 'PROD-004'), 500, 'Restock', 'Seasonal promotion stock arrived'),
((SELECT product_id FROM products WHERE sku = 'PROD-005'), 75, 'Restock', 'New inventory line addition'),
((SELECT product_id FROM products WHERE sku = 'PROD-001'), -1, 'Order Sale', 'Deducted for order from John Doe'),
((SELECT product_id FROM products WHERE sku = 'PROD-002'), -1, 'Order Sale', 'Deducted for order from John Doe');

INSERT INTO audit_logs (performed_by, action_type, target_table, record_id, old_value, new_value) VALUES
('system_migration', 'CREATE', 'customers', NULL, NULL, 'Initial database schema and user generation migration executed successfully'),
('system_migration', 'SEED', 'products', NULL, NULL, 'Initial product catalog populated with 5 core products across electronics, furniture, and kitchen departments'),
('system_migration', 'SEED', 'customers', NULL, NULL, 'Initial database customer profiles seeded for testing environment');

UPDATE products
SET unit_price = CASE
    WHEN category_name = 'Electronics' AND stock_level > 100 THEN ROUND(unit_price * 0.95, 2)
    WHEN category_name = 'Electronics' AND stock_level <= 10 THEN ROUND(unit_price * 1.08, 2)
    WHEN category_name = 'Furniture' THEN ROUND(unit_price * 1.02, 2)
    ELSE unit_price
END,
description = description || ' - Price evaluated on: ' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS')
WHERE is_discontinued = FALSE;

UPDATE customers
SET account_balance = account_balance - (
    COALESCE(
        (
            SELECT SUM(o.total_amount - o.discount_amount + o.tax_amount)
            FROM orders o
            WHERE o.customer_id = customers.customer_id
            AND o.order_status = 'Pending'
        ),
        0.00
    )
)
WHERE is_active = TRUE;