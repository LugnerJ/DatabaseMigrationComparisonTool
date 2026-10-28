DROP VIEW IF EXISTS order_fulfillment_summary;
DROP VIEW IF EXISTS warehouse_inventory_status;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS logistics_admin;
DROP USER IF EXISTS sales_analyst;

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_digital BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2)
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    quantity INT NOT NULL DEFAULT 0,
    reserved_quantity INT NOT NULL DEFAULT 0,
    bin_location VARCHAR(50),
    last_counted TIMESTAMP WITH TIME ZONE,
    UNIQUE(product_id, warehouse_id)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    status VARCHAR(50) NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(150),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

CREATE VIEW warehouse_inventory_status AS
WITH inventory_valuation AS (
    SELECT
        i.warehouse_id,
        w.name AS warehouse_name,
        w.city AS warehouse_city,
        i.product_id,
        p.sku AS product_sku,
        p.name AS product_name,
        i.quantity AS stock_qty,
        i.reserved_quantity AS reserved_qty,
        (i.quantity - i.reserved_quantity) AS available_qty,
        p.price AS unit_price,
        ((i.quantity - i.reserved_quantity) * p.price) AS total_valuation,
        AVG(p.price) OVER(PARTITION BY p.category_id) AS avg_category_price,
        DENSE_RANK() OVER(PARTITION BY i.warehouse_id ORDER BY ((i.quantity - i.reserved_quantity) * p.price) DESC) AS valuation_rank
    FROM inventory i
    JOIN warehouses w ON i.warehouse_id = w.warehouse_id
    JOIN products p ON i.product_id = p.product_id
)
SELECT
    warehouse_id,
    warehouse_name,
    warehouse_city,
    product_id,
    product_sku,
    product_name,
    stock_qty,
    reserved_qty,
    available_qty,
    unit_price,
    total_valuation,
    avg_category_price,
    valuation_rank,
    CASE
        WHEN available_qty = 0 THEN 'OUT_OF_STOCK'
        WHEN available_qty < 10 THEN 'CRITICAL_LOW'
        WHEN available_qty < 50 THEN 'LOW_STOCK'
        ELSE 'HEALTHY_STOCK'
    END AS inventory_health_status,
    CASE
        WHEN total_valuation > 10000.00 THEN 'HIGH_VALUE_ASSET'
        WHEN total_valuation > 2000.00 THEN 'MEDIUM_VALUE_ASSET'
        ELSE 'LOW_VALUE_ASSET'
    END AS valuation_tier
FROM inventory_valuation;

CREATE VIEW order_fulfillment_summary AS
SELECT
    o.order_id,
    o.order_date,
    o.status AS order_status,
    c.customer_id,
    (c.first_name || ' ' || c.last_name) AS customer_fullname,
    c.email AS customer_email,
    COUNT(oi.order_item_id) AS total_distinct_items,
    SUM(oi.quantity) AS total_units_ordered,
    o.total_amount AS subtotal,
    o.shipping_cost,
    o.tax_amount,
    (o.total_amount + o.shipping_cost + o.tax_amount) AS total_invoice_amount,
    s.shipment_id,
    s.carrier,
    s.tracking_number,
    s.status AS shipment_status,
    w.name AS fulfillment_warehouse,
    EXTRACT(EPOCH FROM (s.shipped_at - o.order_date)) / 3600 AS hours_to_ship,
    EXTRACT(EPOCH FROM (s.actual_delivery - s.shipped_at)) / 3600 AS transit_hours,
    CASE
        WHEN s.actual_delivery IS NULL AND CURRENT_TIMESTAMP > s.estimated_delivery THEN 'LATE'
        WHEN s.actual_delivery IS NOT NULL AND s.actual_delivery > s.estimated_delivery THEN 'DELIVERED_LATE'
        WHEN s.actual_delivery IS NOT NULL AND s.actual_delivery <= s.estimated_delivery THEN 'DELIVERED_ON_TIME'
        WHEN s.status = 'SHIPPED' THEN 'IN_TRANSIT'
        ELSE 'PENDING_FULFILLMENT'
    END AS fulfillment_performance
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN shipments s ON o.order_id = s.order_id
LEFT JOIN warehouses w ON s.warehouse_id = w.warehouse_id
GROUP BY
    o.order_id, o.order_date, o.status, c.customer_id, c.first_name, c.last_name, c.email,
    o.total_amount, o.shipping_cost, o.tax_amount, s.shipment_id, s.carrier, s.tracking_number,
    s.status, w.name, s.shipped_at, s.estimated_delivery, s.actual_delivery;

INSERT INTO app_users (username, email, password_hash) VALUES
('admin_john', 'john.doe@enterprise.com', 'scrypt_or_bcrypt_hash_placeholder_1'),
('manager_sarah', 'sarah.smith@enterprise.com', 'scrypt_or_bcrypt_hash_placeholder_2'),
('analyst_mike', 'mike.jones@enterprise.com', 'scrypt_or_bcrypt_hash_placeholder_3');

INSERT INTO categories (name, description, slug) VALUES
('Electronics', 'Consumer electronics and smart devices', 'electronics'),
('Home Appliances', 'Appliances for domestic utilities', 'home-appliances'),
('Industrial Tools', 'Heavy duty machinery and tools', 'industrial-tools');

INSERT INTO categories (parent_category_id, name, description, slug) VALUES
(1, 'Smartphones', 'Mobile cellular devices', 'smartphones'),
(1, 'Laptops', 'Portable computing devices', 'laptops'),
(2, 'Kitchen Appliances', 'Appliances specifically for kitchen usage', 'kitchen-appliances');

INSERT INTO products (category_id, sku, name, description, price, weight_kg, is_digital) VALUES
(4, 'SM-G998B', 'Galaxy S21 Ultra', 'High-end smartphone with professional camera setup', 1199.99, 0.228, FALSE),
(4, 'AP-IPH13P', 'iPhone 13 Pro', 'Apple flagship device with 120Hz display', 1099.00, 0.204, FALSE),
(5, 'AP-MBP16', 'MacBook Pro 16', 'Apple Silicon M1 Max developer machine', 3499.00, 2.100, FALSE),
(6, 'BL-VITA35', 'Vitamix Professional Blender', 'High speed kitchen blender', 450.00, 5.200, FALSE),
(NULL, 'E-GIFT100', 'Enterprise $100 Gift Card', 'Digital store credits', 100.00, NULL, TRUE);

INSERT INTO warehouses (name, address, city, country, capacity_cubic_meters) VALUES
('Central Hub East', '100 Logistics Blvd', 'New York', 'USA', 50000.00),
('Western Fulfilment', '500 Pacific Hwy', 'Seattle', 'USA', 35000.00),
('European Gateway', 'Zeppelinstrasse 12', 'Frankfurt', 'Germany', 42000.00);

INSERT INTO inventory (product_id, warehouse_id, quantity, reserved_quantity, bin_location, last_counted) VALUES
(1, 1, 150, 20, 'A-12-04', CURRENT_TIMESTAMP - INTERVAL '2 days'),
(1, 2, 80, 5, 'W-03-01', CURRENT_TIMESTAMP - INTERVAL '5 days'),
(2, 1, 200, 45, 'A-12-05', CURRENT_TIMESTAMP - INTERVAL '1 days'),
(3, 3, 40, 2, 'E-08-12', CURRENT_TIMESTAMP - INTERVAL '10 days'),
(4, 2, 60, 10, 'W-05-15', CURRENT_TIMESTAMP - INTERVAL '3 days');

INSERT INTO customers (first_name, last_name, email, phone, shipping_address, billing_address) VALUES
('Alice', 'Johnson', 'alice.j@gmail.com', '+15550192', '123 Pine St, Seattle, WA, 98101', '123 Pine St, Seattle, WA, 98101'),
('Bob', 'Miller', 'bob.miller@outlook.com', '+15550143', '456 Oak Rd, Boston, MA, 02108', NULL),
('Dieter', 'Schmidt', 'dieter.schmidt@web.de', '+4917012345', 'Kaiserstr. 50, Frankfurt, 60311', 'Kaiserstr. 50, Frankfurt, 60311');

INSERT INTO orders (customer_id, status, total_amount, shipping_cost, tax_amount) VALUES
(1, 'PROCESSING', 2298.99, 15.00, 183.92),
(3, 'COMPLETED', 3499.00, 0.00, 279.92),
(2, 'PENDING', 450.00, 25.00, 36.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 1199.99, 0.00),
(1, 2, 1, 1099.00, 5.00),
(2, 3, 1, 3499.00, 0.00),
(3, 4, 1, 450.00, 0.00);

INSERT INTO shipments (order_id, warehouse_id, carrier, tracking_number, status, shipped_at, estimated_delivery, actual_delivery) VALUES
(1, 2, 'FedEx', 'FX-987123982', 'IN_TRANSIT', CURRENT_TIMESTAMP - INTERVAL '1 days', CURRENT_TIMESTAMP + INTERVAL '2 days', NULL),
(2, 3, 'DHL Express', 'DHL-33491122', 'DELIVERED', CURRENT_TIMESTAMP - INTERVAL '4 days', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '2 days');

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO logistics_admin;

GRANT SELECT ON TABLE warehouse_inventory_status TO sales_analyst;
GRANT SELECT ON TABLE order_fulfillment_summary TO sales_analyst;
GRANT SELECT ON TABLE products TO sales_analyst;
GRANT SELECT ON TABLE categories TO sales_analyst;
GRANT SELECT ON TABLE orders TO sales_analyst;

GRANT USAGE, SELECT ON SEQUENCE app_users_user_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE warehouses_warehouse_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO logistics_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO logistics_admin;