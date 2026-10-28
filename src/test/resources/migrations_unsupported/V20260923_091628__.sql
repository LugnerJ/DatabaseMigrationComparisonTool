DROP VIEW IF EXISTS sales_summary_view;
DROP VIEW IF EXISTS customer_activity_view;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS app_executor;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_executor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    CONSTRAINT chk_email_format CHECK (
        email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
    ),
    CONSTRAINT chk_first_name_length CHECK (
        LENGTH(TRIM(first_name)) >= 2
    ),
    CONSTRAINT chk_last_name_length CHECK (
        LENGTH(TRIM(last_name)) >= 2
    )
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id BIGINT REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_category_name_length CHECK (
        LENGTH(TRIM(name)) >= 3
    )
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    category_id BIGINT REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_pricing_and_cost CHECK (
        price >= cost 
        AND price >= 0.00 
        AND cost >= 0.00
    ),
    CONSTRAINT chk_sku_format CHECK (
        sku ~* '^[A-Z]{3}-[A-Z0-9-]{1,20}$'
    )
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    net_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT chk_order_status CHECK (
        status IN ('Pending', 'Processing', 'Shipped', 'Completed', 'Cancelled', 'Refunded')
    ),
    CONSTRAINT chk_order_financials CHECK (
        total_amount >= 0.00 
        AND tax_amount >= 0.00 
        AND discount_amount >= 0.00 
        AND net_amount >= 0.00
    )
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_item_quantity CHECK (
        quantity > 0
    ),
    CONSTRAINT chk_item_pricing CHECK (
        unit_price >= 0.00 
        AND discount >= 0.00 
        AND total_price >= 0.00
    )
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    row_id BIGINT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_action_type CHECK (
        action IN ('INSERT', 'UPDATE', 'DELETE', 'STOCK_RECOVERY', 'SYSTEM_SYNC')
    )
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_active ON customers(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_action ON audit_logs(table_name, action);

CREATE VIEW sales_summary_view AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.net_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.net_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW customer_activity_view AS
SELECT
    c.customer_id,
    UPPER(c.last_name) || ', ' || INITCAP(c.first_name) AS formatted_name,
    CASE 
        WHEN COUNT(o.order_id) >= 10 THEN 'VIP'
        WHEN COUNT(o.order_id) >= 5 THEN 'Loyal'
        WHEN COUNT(o.order_id) > 0 THEN 'Active'
        ELSE 'Inactive'
    END AS customer_tier,
    COALESCE(SUM(oi.quantity), 0) AS total_items_purchased,
    STRING_AGG(DISTINCT cat.name, ', ' ORDER BY cat.name) AS categories_purchased
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
LEFT JOIN categories cat ON p.category_id = cat.category_id
GROUP BY c.customer_id, c.first_name, c.last_name;

INSERT INTO categories (name, description, parent_category_id) VALUES
('Electronics', 'Electronic devices and gadgets', NULL),
('Computers', 'Laptops, Desktops and Accessories', 1),
('Smartphones', 'Mobile phones and smart devices', 1),
('Apparel', 'Clothing and garments', NULL),
('Mens Clothing', 'Apparel designed for men', 4),
('Womens Clothing', 'Apparel designed for women', 4);

INSERT INTO products (sku, name, description, price, cost, quantity_in_stock, category_id) VALUES
('LAP-DLX-01', 'Deluxe Laptop 15"', 'High performance development laptop', 1499.99, 950.00, 50, 2),
('MOU-WRL-02', 'Wireless Ergonomic Mouse', 'Ergonomic wireless optical mouse', 49.99, 15.00, 200, 2),
('PHN-SMR-12', 'SmartPhone Pro 12', 'Flagship smartphone with triple camera', 999.99, 600.00, 120, 3),
('TSH-M-BLK-L', 'Mens Black T-Shirt L', 'Cotton premium crew neck t-shirt', 19.99, 5.50, 500, 5),
('DRS-W-RED-M', 'Womens Red Summer Dress M', 'Elegant lightweight summer dress', 59.99, 18.00, 80, 6);

INSERT INTO customers (first_name, last_name, email, phone, metadata) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550101', '{"tags": ["tech-enthusiast", "early-adopter"], "preferred_shipping": "express"}'),
('Jane', 'Smith', 'jane.smith@example.com', '+15550102', '{"tags": ["fashionista"], "preferred_shipping": "standard"}'),
('Robert', 'Johnson', 'robert.johnson@example.com', NULL, '{"tags": [], "preferred_shipping": "standard"}'),
('Emily', 'Davis', 'emily.davis@example.com', '+15550104', '{"tags": ["student"], "preferred_shipping": "economy"}');

INSERT INTO orders (customer_id, status, shipping_address, billing_address, total_amount, tax_amount, discount_amount, net_amount) VALUES
(1, 'Completed', '123 Tech Lane, Silicon Valley, CA', '123 Tech Lane, Silicon Valley, CA', 1549.98, 124.00, 50.00, 1623.98),
(2, 'Completed', '456 Fashion Ave, New York, NY', '456 Fashion Ave, New York, NY', 79.98, 6.40, 0.00, 86.38),
(3, 'Processing', '789 Elm St, Chicago, IL', '789 Elm St, Chicago, IL', 999.99, 80.00, 100.00, 979.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, total_price) VALUES
(1, 1, 1, 1499.99, 50.00, 1449.99),
(1, 2, 1, 49.99, 0.00, 49.99),
(2, 4, 1, 19.99, 0.00, 19.99),
(2, 5, 1, 59.99, 0.00, 59.99),
(3, 3, 1, 999.99, 100.00, 899.99);

INSERT INTO audit_logs (table_name, action, row_id, old_values, new_values) VALUES
('customers', 'INSERT', 1, NULL, '{"first_name": "John", "last_name": "Doe", "email": "john.doe@example.com"}'),
('customers', 'INSERT', 2, NULL, '{"first_name": "Jane", "last_name": "Smith", "email": "jane.smith@example.com"}'),
('orders', 'INSERT', 1, NULL, '{"order_id": 1, "customer_id": 1, "status": "Completed"}');

UPDATE products
SET quantity_in_stock = quantity_in_stock - COALESCE((
    SELECT SUM(oi.quantity)
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    WHERE oi.product_id = products.product_id AND o.status = 'Completed'
), 0)
WHERE product_id IN (
    SELECT DISTINCT product_id 
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status = 'Completed'
);

WITH modified_products AS (
    SELECT 
        p.product_id,
        p.sku,
        p.quantity_in_stock AS new_qty,
        (p.quantity_in_stock + 10) AS old_qty
    FROM products p
    WHERE p.quantity_in_stock < 100
)
INSERT INTO audit_logs (table_name, action, row_id, old_values, new_values)
SELECT 
    'products',
    'SYSTEM_SYNC',
    mp.product_id,
    CAST('{"quantity_in_stock": ' || mp.old_qty || '}' AS JSONB),
    CAST('{"quantity_in_stock": ' || mp.new_qty || '}' AS JSONB)
FROM modified_products mp;

GRANT ALL PRIVILEGES ON TABLE customers, categories, products, orders, order_items, audit_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers, categories, products, orders, order_items TO app_executor;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_executor;
GRANT SELECT ON TABLE sales_summary_view, customer_activity_view TO report_viewer;