DROP VIEW IF EXISTS customer_order_summary_view;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS supplier_contacts;
DROP TABLE IF EXISTS suppliers;

CREATE OR REPLACE FUNCTION public.clean_up_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_admin') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_admin';
        EXECUTE 'DROP USER migration_admin';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_readonly') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_readonly';
        EXECUTE 'DROP USER migration_readonly';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_up_roles();
DROP FUNCTION public.clean_up_roles();

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id UUID PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE supplier_contacts (
    contact_id UUID PRIMARY KEY,
    supplier_id UUID NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    phone VARCHAR(50),
    CONSTRAINT fk_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY,
    parent_category_id UUID,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    supplier_id UUID,
    category_id UUID,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    tax_rate NUMERIC(4, 2) DEFAULT 0.19,
    stock_quantity INT DEFAULT 0,
    attributes JSONB,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    shipping_address JSONB,
    billing_address JSONB,
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID,
    order_status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_row_data JSONB,
    new_row_data JSONB,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products ADD COLUMN discount_pct NUMERIC(4, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE;

DROP INDEX IF EXISTS idx_products_sku;
DROP INDEX IF EXISTS idx_orders_customer;
DROP INDEX IF EXISTS idx_order_items_order;
DROP INDEX IF EXISTS idx_customers_email;

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_customers_email ON customers(email);

INSERT INTO suppliers (supplier_id, company_name, contact_name, metadata)
VALUES
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'Global Tech Corp', 'Alice Smith', '{"country": "USA", "rating": 4.8}'),
    ('b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'Euro-Logistics Ltd', 'Bob Johnson', '{"country": "Germany", "rating": 4.2}'),
    ('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'Asia Source Inc.', 'Chen Wei', '{"country": "China", "rating": 4.5}');

INSERT INTO supplier_contacts (contact_id, supplier_id, first_name, last_name, email, phone)
VALUES
    ('11111111-2222-3333-4444-555555555555', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'Alice', 'Smith', 'alice.smith@globaltech.com', '+15550199'),
    ('22222222-3333-4444-5555-666666666666', 'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'Bob', 'Johnson', 'bob.j@eurologistics.de', '+493012345'),
    ('33333333-4444-5555-6666-777777777777', 'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'Chen', 'Wei', 'c.wei@asiasource.cn', '+862188889999');

INSERT INTO categories (category_id, parent_category_id, name, description)
VALUES
    ('d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a', NULL, 'Electronics', 'Electronic devices and accessories'),
    ('e5f6a7b8-c90d-1e2f-3a4b-5c6d7e8f9a0b', 'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a', 'Smartphones', 'Mobile cellular phones'),
    ('f6a7b8c9-0d1e-2f3a-4b5c-6d7e8f9a0b1c', 'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a', 'Laptops', 'Portable personal computers');

INSERT INTO products (product_id, supplier_id, category_id, sku, name, price, tax_rate, stock_quantity, attributes, is_active, discount_pct)
VALUES
    ('01234567-89ab-cdef-0123-456789abcdef', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'e5f6a7b8-c90d-1e2f-3a4b-5c6d7e8f9a0b', 'SKU-SMART-001', 'ProPhone 15', 999.99, 0.20, 150, '{"color": "space grey", "storage": "256GB"}', TRUE, 0.05),
    ('12345678-9abc-def0-1234-56789abcdef0', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'f6a7b8c9-0d1e-2f3a-4b5c-6d7e8f9a0b1c', 'SKU-LAP-002', 'UltraBook X', 1499.50, 0.20, 45, '{"color": "silver", "ram": "16GB"}', TRUE, 0.00),
    ('23456789-abcd-ef01-2345-6789abcdef01', 'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'e5f6a7b8-c90d-1e2f-3a4b-5c6d7e8f9a0b', 'SKU-SMART-003', 'BudgetDroid Lite', 249.99, 0.19, 300, '{"color": "black", "storage": "64GB"}', TRUE, 0.10);

INSERT INTO customers (customer_id, email, first_name, last_name, shipping_address, billing_address, loyalty_points)
SELECT 
    gen_random_uuid(),
    'customer' || i || '@example.com',
    (ARRAY['John', 'Jane', 'Michael', 'Emily', 'David', 'Sarah', 'James', 'Jessica', 'Robert', 'Karen'])[mod(i, 10) + 1],
    (ARRAY['Smith', 'Johnson', 'Williams', 'Brown', 'Jones', 'Miller', 'Davis', 'Garcia', 'Rodriguez', 'Wilson'])[mod(i * 3, 10) + 1],
    '{"city": "New York", "street": "Main St", "zip": "10001"}'::jsonb,
    '{"city": "New York", "street": "Main St", "zip": "10001"}'::jsonb,
    (i * 15) % 250
FROM generate_series(1, 15) AS i;

WITH customer_list AS (
    SELECT customer_id, row_number() OVER () as rnum FROM customers
)
INSERT INTO orders (order_id, customer_id, order_status, total_amount, created_at)
SELECT 
    gen_random_uuid() as order_id,
    c.customer_id,
    (ARRAY['Pending', 'Shipped', 'Delivered'])[mod(c.rnum, 3) + 1] as order_status,
    (c.rnum * 125.50) as total_amount,
    CURRENT_TIMESTAMP - (c.rnum * INTERVAL '2 days')
FROM customer_list c;

WITH order_list AS (
    SELECT order_id, row_number() OVER () as rnum FROM orders
),
product_list AS (
    SELECT product_id, price, row_number() OVER () as rnum FROM products
)
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount)
SELECT 
    gen_random_uuid(),
    o.order_id,
    p.product_id,
    (mod(o.rnum + p.rnum, 5) + 1) as quantity,
    p.price,
    CASE WHEN mod(o.rnum, 2) = 0 THEN p.price * 0.10 ELSE 0.00 END as discount
FROM order_list o
CROSS JOIN product_list p
WHERE mod(o.rnum + p.rnum, 3) = 0;

UPDATE orders o
SET total_amount = order_totals.calculated_total
FROM (
    SELECT 
        order_id, 
        SUM((unit_price - discount) * quantity) as calculated_total
    FROM order_items
    GROUP BY order_id
) AS order_totals
WHERE o.order_id = order_totals.order_id;

INSERT INTO audit_logs (log_id, table_name, action, old_row_data, new_row_data, changed_by)
SELECT 
    gen_random_uuid(),
    'suppliers',
    'INSERT',
    NULL,
    ('{"supplier_id": "' || supplier_id || '", "company_name": "' || company_name || '"}')::jsonb,
    'migration_system'
FROM suppliers;

CREATE VIEW customer_order_summary_view AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id) as total_orders,
    COALESCE(SUM(o.total_amount), 0.00) as lifetime_spend,
    COALESCE(AVG(o.total_amount), 0.00) as average_order_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON customer_order_summary_view TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;