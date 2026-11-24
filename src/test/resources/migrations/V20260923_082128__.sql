DROP VIEW IF EXISTS v_customer_order_summary;
DROP VIEW IF EXISTS v_product_financial_metrics;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_suppliers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_write;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    category_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000 CHECK (discount_rate >= 0.0000 AND discount_rate <= 1.0000),
    attributes JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_complex_prices CHECK ((price * (1.0000 - discount_rate)) >= 0.00)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    street_address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'United States',
    performance_rating NUMERIC(3, 2) DEFAULT 5.00 CHECK (performance_rating >= 0.00 AND performance_rating <= 5.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_suppliers (
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    supplier_id INTEGER NOT NULL REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    lead_time_days INTEGER NOT NULL DEFAULT 7 CHECK (lead_time_days >= 0),
    unit_cost NUMERIC(12, 2) NOT NULL CHECK (unit_cost >= 0.00),
    is_primary_supplier BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (product_id, supplier_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    loyalty_tier VARCHAR(50) DEFAULT 'BRONZE' CHECK (loyalty_tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM')),
    metadata JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_tax_rate NUMERIC(5, 4) DEFAULT 0.0825,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_amount >= 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    quantity_reserved INTEGER NOT NULL DEFAULT 0 CHECK (quantity_reserved >= 0),
    last_stock_take TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT chk_reserved_lte_on_hand CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(12, 2) CHECK (shipping_cost >= 0.00),
    status VARCHAR(50) DEFAULT 'MANIFEST' CHECK (status IN ('MANIFEST', 'IN_TRANSIT', 'OUT_FOR_DELIVERY', 'DELIVERED', 'EXCEPTION')),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_date ON orders(customer_id, order_date);
CREATE INDEX idx_order_items_order_product ON order_items(order_id, product_id);
CREATE INDEX idx_inventory_product_qty ON inventory(product_id, quantity_on_hand);

CREATE VIEW v_customer_order_summary AS
SELECT 
    c.customer_id,
    COALESCE(TRIM(BOTH ' ' FROM CONCAT_WS(' ', UPPER(c.last_name), c.first_name)), 'UNKNOWN CUSTOMER') AS formatted_name,
    c.email,
    c.loyalty_tier,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_amount)), 0.00) AS gross_sales,
    COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_amount) * (1.0000 + o.total_tax_rate)), 0.00) AS net_sales_with_tax,
    COALESCE(AVG(oi.quantity), 0.00) AS avg_items_per_order,
    MAX(o.order_date) AS last_order_date,
    CASE 
        WHEN COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_amount)), 0.00) > 10000.00 THEN 'PLATINUM_VIP'
        WHEN COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_amount)), 0.00) BETWEEN 5000.00 AND 10000.00 THEN 'GOLD_VIP'
        WHEN COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_amount)), 0.00) BETWEEN 1000.00 AND 5000.00 THEN 'SILVER_VIP'
        ELSE 'STANDARD'
    END AS calculated_vip_status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.loyalty_tier;

CREATE VIEW v_product_financial_metrics AS
SELECT 
    p.product_id,
    p.product_name,
    p.sku,
    p.price,
    p.discount_rate,
    (p.price * (1.0000 - p.discount_rate)) AS discounted_price,
    COALESCE(ps.unit_cost, 0.00) AS primary_supplier_cost,
    ((p.price * (1.0000 - p.discount_rate)) - COALESCE(ps.unit_cost, 0.00)) AS gross_margin_per_unit,
    CASE 
        WHEN (p.price * (1.0000 - p.discount_rate)) > 0 
        THEN (((p.price * (1.0000 - p.discount_rate)) - COALESCE(ps.unit_cost, 0.00)) / (p.price * (1.0000 - p.discount_rate))) * 100.00
        ELSE 0.00
    END AS margin_percentage,
    COALESCE(i.quantity_on_hand, 0) AS quantity_on_hand,
    (COALESCE(i.quantity_on_hand, 0) * COALESCE(ps.unit_cost, 0.00)) AS inventory_valuation_at_cost,
    (COALESCE(i.quantity_on_hand, 0) * (p.price * (1.0000 - p.discount_rate))) AS inventory_valuation_at_retail
FROM products p
LEFT JOIN inventory i ON p.product_id = i.product_id
LEFT JOIN product_suppliers ps ON p.product_id = ps.product_id AND ps.is_primary_supplier = TRUE;

INSERT INTO categories (category_name, category_description) VALUES
('Electronics', 'High-end consumer electronics, gadgets, and components'),
('Apparel', 'Designer clothing, footwear, and accessory lines'),
('Home & Living', 'Premium furniture, lighting, and kitchenware products');

INSERT INTO suppliers (supplier_name, contact_name, contact_email, performance_rating) VALUES
('Apex Global Distributors', 'John Doe', 'john.doe@apexglobal.com', 4.85),
('Vertex Clothing Mfg', 'Sarah Jenkins', 'sjenkins@vertexclothing.com', 4.20),
('Omni Logistics & Supplies', 'Michael Chang', 'mchang@omnisupplies.com', 4.90);

INSERT INTO products (category_id, product_name, sku, price, discount_rate, attributes) VALUES
((SELECT category_id FROM categories WHERE category_name = 'Electronics' LIMIT 1), 'Pro Wireless Headphones', 'ELEC-WHP-001', 199.99, 0.1000, '{"color": "space_gray", "noise_cancelling": true}'),
((SELECT category_id FROM categories WHERE category_name = 'Electronics' LIMIT 1), 'Smart Fitness Watch', 'ELEC-SFW-002', 249.99, 0.0500, '{"waterproof": "50m", "heart_rate_monitor": true}'),
((SELECT category_id FROM categories WHERE category_name = 'Apparel' LIMIT 1), 'Merino Wool Sweater', 'APP-MWS-003', 89.50, 0.0000, '{"material": "100% merino wool", "color": "navy"}'),
((SELECT category_id FROM categories WHERE category_name = 'Home & Living' LIMIT 1), 'Ergonomic Office Chair', 'HOME-EOC-004', 349.00, 0.1500, '{"mesh_back": true, "lumbar_support": true}');

INSERT INTO product_suppliers (product_id, supplier_id, lead_time_days, unit_cost, is_primary_supplier) VALUES
((SELECT product_id FROM products WHERE sku = 'ELEC-WHP-001'), (SELECT supplier_id FROM suppliers WHERE supplier_name = 'Apex Global Distributors'), 5, 85.00, TRUE),
((SELECT product_id FROM products WHERE sku = 'ELEC-SFW-002'), (SELECT supplier_id FROM suppliers WHERE supplier_name = 'Apex Global Distributors'), 5, 110.00, TRUE),
((SELECT product_id FROM products WHERE sku = 'APP-MWS-003'), (SELECT supplier_id FROM suppliers WHERE supplier_name = 'Vertex Clothing Mfg'), 10, 30.00, TRUE),
((SELECT product_id FROM products WHERE sku = 'HOME-EOC-004'), (SELECT supplier_id FROM suppliers WHERE supplier_name = 'Omni Logistics & Supplies'), 14, 150.00, TRUE);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, quantity_reserved) VALUES
((SELECT product_id FROM products WHERE sku = 'ELEC-WHP-001'), 'WH-A-Row3-Shelf2', 150, 12),
((SELECT product_id FROM products WHERE sku = 'ELEC-SFW-002'), 'WH-A-Row3-Shelf4', 85, 5),
((SELECT product_id FROM products WHERE sku = 'APP-MWS-003'), 'WH-B-Row1-Shelf1', 300, 45),
((SELECT product_id FROM products WHERE sku = 'HOME-EOC-004'), 'WH-C-Row5-Shelf9', 40, 2);

INSERT INTO customers (first_name, last_name, email, loyalty_tier) VALUES
('Alice', 'Smith', 'alice.smith@example.com', 'GOLD'),
('Bob', 'Johnson', 'bob.johnson@example.com', 'SILVER'),
('Charlie', 'Brown', 'charlie.brown@example.com', 'BRONZE');

INSERT INTO orders (customer_id, status, shipping_address, billing_address, total_tax_rate, notes) VALUES
((SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com'), 'PROCESSING', '123 Pine St, Seattle, WA 98101', '123 Pine St, Seattle, WA 98101', 0.1010, 'Leave package at front door please.'),
((SELECT customer_id FROM customers WHERE email = 'bob.johnson@example.com'), 'PENDING', '456 Oak Rd, Portland, OR 97201', '456 Oak Rd, Portland, OR 97201', 0.0000, 'Requires signature upon delivery.');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'ELEC-WHP-001'),
    1,
    199.99,
    19.99
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'APP-MWS-003'),
    2,
    89.50,
    0.00
),
(
    (SELECT order_id FROM orders WHERE customer_id = (SELECT customer_id FROM customers WHERE email = 'bob.johnson@example.com') LIMIT 1),
    (SELECT product_id FROM products WHERE sku = 'HOME-EOC-004'),
    1,
    349.00,
    52.35
);

WITH inventory_valuation AS (
    SELECT 
        i.inventory_id,
        p.price,
        p.discount_rate,
        (i.quantity_on_hand * (p.price * (1.0000 - p.discount_rate))) AS calculated_value
    FROM inventory i
    JOIN products p ON i.product_id = p.product_id
)
UPDATE inventory i
SET last_stock_take = CURRENT_TIMESTAMP
FROM inventory_valuation iv
WHERE i.inventory_id = iv.inventory_id
  AND iv.calculated_value > 500.00;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_write;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_write;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;