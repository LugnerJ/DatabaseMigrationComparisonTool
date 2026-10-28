DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_admin;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    age INT NOT NULL CHECK (age >= 18 AND age <= 120),
    status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    account_balance NUMERIC(15, 4) DEFAULT 0.0000 NOT NULL CHECK (account_balance >= -1000.0000),
    loyalty_points INT DEFAULT 0 NOT NULL,
    bio TEXT,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE TABLE products (
    id UUID PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000 NOT NULL CHECK (discount_rate >= 0.0000 AND discount_rate <= 1.0000),
    stock_quantity INT DEFAULT 0 NOT NULL CHECK (stock_quantity >= 0),
    category VARCHAR(100) DEFAULT 'General' NOT NULL,
    weight_kg NUMERIC(8, 3) CHECK (weight_kg > 0),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL CHECK (shipping_cost >= 0.00),
    tax_rate NUMERIC(5, 4) DEFAULT 0.1900 NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00 NOT NULL CHECK (total_amount >= 0.00),
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    estimated_delivery_date TIMESTAMP WITH TIME ZONE,
    is_gift BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE TABLE order_items (
    id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(id),
    product_id UUID REFERENCES products(id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (discount_applied >= 0.00),
    tax_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (tax_applied >= 0.00),
    line_total NUMERIC(15, 2) NOT NULL CHECK (line_total >= 0.00)
);

CREATE TABLE inventory_log (
    id UUID PRIMARY KEY,
    product_id UUID REFERENCES products(id),
    transaction_type VARCHAR(50) NOT NULL CHECK (transaction_type IN ('RESTOCK', 'SALE', 'RETURN', 'ADJUSTMENT')),
    quantity_changed INT NOT NULL,
    previous_stock INT NOT NULL,
    new_stock INT NOT NULL,
    reason TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE support_tickets (
    id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(id),
    subject VARCHAR(255) NOT NULL,
    message_body TEXT NOT NULL,
    priority VARCHAR(20) DEFAULT 'MEDIUM' NOT NULL CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    status VARCHAR(50) DEFAULT 'OPEN' NOT NULL CHECK (status IN ('OPEN', 'ASSIGNED', 'RESOLVED', 'CLOSED')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    resolved_at TIMESTAMP WITH TIME ZONE,
    resolution_notes TEXT
);

WITH raw_customers AS (
    SELECT
        'd3b07384-d113-4956-993d-2465d6480e01'::UUID AS id,
        'John' AS f_name, 'Doe' AS l_name, 'john.doe@example.com' AS email,
        34 AS age, 'ACTIVE' AS status, 150.5000 AS balance, 120 AS points,
        'Developer and tech enthusiast who loves open source software and database design' AS bio
    UNION ALL
    SELECT
        'e4a259c8-472e-4b47-b356-9bc0a850ee02'::UUID,
        'Jane', 'Smith', 'jane.smith@example.com',
        28, 'ACTIVE', 450.0000, 340,
        'Creative designer exploring new trends in modern application design patterns'
    UNION ALL
    SELECT
        'f5c613bc-784f-4d0f-a492-f04b1263ef03'::UUID,
        'Alice', 'Johnson', 'alice.johnson@example.com',
        45, 'SUSPENDED', -15.5000, 10,
        'Legacy enterprise system administrator with a strong passion for secure infrastructures'
    UNION ALL
    SELECT
        '09a65d3d-c128-498c-851f-2e3b2e987c04'::UUID,
        'Bob', 'Miller', 'bob.miller@example.com',
        19, 'ACTIVE', 5.7500, 5,
        'Student looking for budget options and reliable quick-delivery tech solutions'
)
INSERT INTO customers (id, first_name, last_name, email, age, status, account_balance, loyalty_points, bio, is_verified)
SELECT
    id,
    UPPER(SUBSTRING(f_name FROM 1 FOR 1)) || LOWER(SUBSTRING(f_name FROM 2)),
    UPPER(SUBSTRING(l_name FROM 1 FOR 1)) || LOWER(SUBSTRING(l_name FROM 2)),
    LOWER(email),
    age,
    status,
    ROUND(balance * 0.985 + (CASE WHEN age > 30 THEN 50.00 ELSE 10.00 END), 4),
    CASE
        WHEN balance > 100 THEN points + CAST(FLOOR(balance * 0.1) AS INT)
        ELSE points
    END,
    bio,
    CASE WHEN age > 25 THEN TRUE ELSE FALSE END
FROM raw_customers;

WITH raw_products AS (
    SELECT
        'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::UUID AS id,
        'TECH-KB-091' AS sku, 'Mechanical Keyboard' AS name,
        'RGB Backlit mechanical keyboard with tactile blue switches' AS description,
        89.99 AS price, 0.0500 AS discount, 150 AS stock, 'Electronics' AS category, 1.250 AS weight
    UNION ALL
    SELECT
        'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::UUID,
        'HOME-MUG-102', 'Ceramic Coffee Mug',
        'Double-walled insulated ceramic mug to keep coffee hot',
        14.95, 0.0000, 500, 'Kitchenware', 0.450
    UNION ALL
    SELECT
        'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::UUID,
        'OFF-CHAIR-77', 'Ergonomic Office Chair',
        'Adjustable lumbar support ergonomic mesh chair for home office',
        249.99, 0.1500, 45, 'Furniture', 15.800
    UNION ALL
    SELECT
        'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a'::UUID,
        'FIT-DUMB-05', 'Adjustable Dumbbell Set',
        'Compact heavy-duty metal dumbbells ranging from 2kg to 24kg',
        180.00, 0.1000, 20, 'Fitness', 24.500
)
INSERT INTO products (id, sku, name, description, price, discount_rate, stock_quantity, category, weight_kg, is_discontinued)
SELECT
    id,
    UPPER(sku),
    name,
    description,
    price,
    discount,
    stock,
    category,
    weight,
    FALSE
FROM raw_products;

WITH order_calc AS (
    SELECT
        '11111111-2222-3333-4444-555555555555'::UUID AS order_id,
        'd3b07384-d113-4956-993d-2465d6480e01'::UUID AS customer_id,
        TIMESTAMP WITH TIME ZONE '2023-10-25 14:30:00+00' AS order_date,
        'COMPLETED' AS status,
        12.50 AS shipping_cost,
        0.1900 AS tax_rate,
        '123 Main St, New York, NY 10001' AS shipping_address,
        '123 Main St, New York, NY 10001' AS billing_address,
        FALSE AS is_gift
)
INSERT INTO orders (id, customer_id, order_date, status, shipping_cost, tax_rate, total_amount, shipping_address, billing_address, estimated_delivery_date, is_gift)
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    shipping_cost,
    tax_rate,
    ROUND(((2 * 89.99 * (1 - 0.05)) + 12.50) * (1 + tax_rate), 2),
    shipping_address,
    billing_address,
    order_date + INTERVAL '3 days',
    is_gift
FROM order_calc;

WITH order_calc2 AS (
    SELECT
        '22222222-3333-4444-5555-666666666666'::UUID AS order_id,
        'e4a259c8-472e-4b47-b356-9bc0a850ee02'::UUID AS customer_id,
        TIMESTAMP WITH TIME ZONE '2023-11-01 10:15:00+00' AS order_date,
        'SHIPPED' AS status,
        25.00 AS shipping_cost,
        0.0700 AS tax_rate,
        '456 Oak Avenue, San Francisco, CA 94102' AS shipping_address,
        '456 Oak Avenue, San Francisco, CA 94102' AS billing_address,
        TRUE AS is_gift
)
INSERT INTO orders (id, customer_id, order_date, status, shipping_cost, tax_rate, total_amount, shipping_address, billing_address, estimated_delivery_date, is_gift)
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    shipping_cost,
    tax_rate,
    ROUND(((1 * 249.99 * (1 - 0.15)) + (3 * 14.95) + 25.00) * (1 + tax_rate), 2),
    shipping_address,
    billing_address,
    order_date + INTERVAL '5 days',
    is_gift
FROM order_calc2;

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price, discount_applied, tax_applied, line_total)
SELECT
    'aa11bb22-cc33-dd44-ee55-ff6677889900'::UUID,
    o.id,
    p.id,
    2,
    p.price,
    ROUND(p.price * p.discount_rate * 2, 2),
    ROUND((p.price * (1 - p.discount_rate) * 2) * o.tax_rate, 2),
    ROUND((p.price * (1 - p.discount_rate) * 2) * (1 + o.tax_rate), 2)
FROM orders o
CROSS JOIN products p
WHERE o.id = '11111111-2222-3333-4444-555555555555'::UUID
  AND p.sku = 'TECH-KB-091';

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price, discount_applied, tax_applied, line_total)
SELECT
    'bb22cc33-dd44-ee55-ff66-77889900aa11'::UUID,
    o.id,
    p.id,
    1,
    p.price,
    ROUND(p.price * p.discount_rate * 1, 2),
    ROUND((p.price * (1 - p.discount_rate) * 1) * o.tax_rate, 2),
    ROUND((p.price * (1 - p.discount_rate) * 1) * (1 + o.tax_rate), 2)
FROM orders o
CROSS JOIN products p
WHERE o.id = '22222222-3333-4444-5555-666666666666'::UUID
  AND p.sku = 'OFF-CHAIR-77';

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price, discount_applied, tax_applied, line_total)
SELECT
    'cc33dd44-ee55-ff66-7788-9900aa11bb22'::UUID,
    o.id,
    p.id,
    3,
    p.price,
    ROUND(p.price * p.discount_rate * 3, 2),
    ROUND((p.price * (1 - p.discount_rate) * 3) * o.tax_rate, 2),
    ROUND((p.price * (1 - p.discount_rate) * 3) * (1 + o.tax_rate), 2)
FROM orders o
CROSS JOIN products p
WHERE o.id = '22222222-3333-4444-5555-666666666666'::UUID
  AND p.sku = 'HOME-MUG-102';

INSERT INTO inventory_log (id, product_id, transaction_type, quantity_changed, previous_stock, new_stock, reason, logged_at)
SELECT
    'f0f0f0f0-1111-2222-3333-444444444444'::UUID,
    id,
    'RESTOCK',
    150,
    0,
    150,
    'Initial inbound shipment from main distributor in Chicago',
    CURRENT_TIMESTAMP - INTERVAL '10 days'
FROM products WHERE sku = 'TECH-KB-091';

INSERT INTO inventory_log (id, product_id, transaction_type, quantity_changed, previous_stock, new_stock, reason, logged_at)
SELECT
    'f0f0f0f0-2222-3333-4444-555555555555'::UUID,
    id,
    'SALE',
    -2,
    150,
    148,
    'Order checkout fulfillment for order 11111111-2222-3333-4444-555555555555',
    CURRENT_TIMESTAMP - INTERVAL '2 days'
FROM products WHERE sku = 'TECH-KB-091';

INSERT INTO support_tickets (id, customer_id, subject, message_body, priority, status, created_at, resolved_at, resolution_notes)
VALUES
(
    '99999999-aaaa-bbbb-cccc-dddddddddddd'::UUID,
    'd3b07384-d113-4956-993d-2465d6480e01'::UUID,
    'Defective key cap on mechanical keyboard',
    'Hello, my new keyboard arrived today but the Escape key cap is cracked. Can I get a replacement key cap shipped?',
    'MEDIUM',
    'RESOLVED',
    CURRENT_TIMESTAMP - INTERVAL '5 days',
    CURRENT_TIMESTAMP - INTERVAL '3 days',
    'Sent a replacement mechanical key cap kit via express post. Customer tracking number: 1Z999AA10123456784.'
),
(
    '88888888-bbbb-cccc-dddd-eeeeeeeeeeee'::UUID,
    'f5c613bc-784f-4d0f-a492-f04b1263ef03'::UUID,
    'Account access suspended erroneously',
    'I am unable to login. The message says my account is suspended, but I did not do anything wrong. Please review urgently.',
    'HIGH',
    'OPEN',
    CURRENT_TIMESTAMP - INTERVAL '1 day',
    NULL,
    NULL
);

UPDATE customers
SET loyalty_points = loyalty_points + sub.additional_points
FROM (
    SELECT
        o.customer_id,
        CAST(FLOOR(SUM(oi.line_total) * 0.05) AS INT) AS additional_points
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    GROUP BY o.customer_id
) AS sub
WHERE customers.id = sub.customer_id;

UPDATE products
SET stock_quantity = stock_quantity + sub.total_change
FROM (
    SELECT
        product_id,
        SUM(quantity_changed) AS total_change
    FROM inventory_log
    GROUP BY product_id
) AS sub
WHERE products.id = sub.product_id;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON inventory_log TO app_reader;
GRANT SELECT ON support_tickets TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON inventory_log TO app_writer;
GRANT SELECT, INSERT, UPDATE ON support_tickets TO app_writer;

GRANT ALL PRIVILEGES ON customers TO app_admin;
GRANT ALL PRIVILEGES ON products TO app_admin;
GRANT ALL PRIVILEGES ON orders TO app_admin;
GRANT ALL PRIVILEGES ON order_items TO app_admin;
GRANT ALL PRIVILEGES ON inventory_log TO app_admin;
GRANT ALL PRIVILEGES ON support_tickets TO app_admin;