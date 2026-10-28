DROP VIEW IF EXISTS view_order_details;
DROP VIEW IF EXISTS view_product_stock;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS supplier_contacts;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP USER IF EXISTS app_migration_user;
DROP USER IF EXISTS app_readonly_user;

CREATE USER app_migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(20) UNIQUE NOT NULL,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    capacity_cubic_meters NUMERIC(12, 2) NOT NULL CHECK (capacity_cubic_meters > 0),
    active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    email VARCHAR(255) CHECK (email IS NULL OR email LIKE '%@%.%'),
    phone VARCHAR(50),
    website VARCHAR(255),
    tax_identifier VARCHAR(50) UNIQUE,
    payment_terms_days INT DEFAULT 30 CHECK (payment_terms_days >= 0),
    rating NUMERIC(3, 2) CHECK (rating IS NULL OR (rating >= 0.00 AND rating <= 5.00)),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE supplier_contacts (
    contact_id SERIAL PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    job_title VARCHAR(100),
    email VARCHAR(255) CHECK (email LIKE '%@%.%'),
    phone VARCHAR(50),
    is_primary BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(120) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE NOT NULL,
    CONSTRAINT chk_category_slug CHECK (slug ~ '^[a-z0-9\-]+$')
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    barcode VARCHAR(100),
    purchase_price NUMERIC(12, 4) NOT NULL CHECK (purchase_price >= 0),
    retail_price NUMERIC(12, 4) NOT NULL CHECK (retail_price >= 0),
    weight_kg NUMERIC(8, 3) CHECK (weight_kg > 0),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_prices CHECK (retail_price >= purchase_price)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    quantity_on_hand INT DEFAULT 0 NOT NULL CHECK (quantity_on_hand >= 0),
    quantity_reserved INT DEFAULT 0 NOT NULL CHECK (quantity_reserved >= 0),
    reorder_level INT DEFAULT 10 NOT NULL CHECK (reorder_level >= 0),
    safety_stock INT DEFAULT 5 NOT NULL CHECK (safety_stock >= 0),
    last_counted_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT chk_reserved_qty CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT uq_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL CHECK (email LIKE '%@%.%'),
    phone VARCHAR(50),
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    date_of_birth DATE CHECK (date_of_birth < CURRENT_DATE - INTERVAL '13 years'),
    loyalty_points INT DEFAULT 0 NOT NULL CHECK (loyalty_points >= 0),
    preferred_language VARCHAR(10) DEFAULT 'en' NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipping_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending' NOT NULL CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled', 'Returned')),
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_amount >= 0),
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (tax_amount >= 0),
    shipping_fee NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (shipping_fee >= 0),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (discount_amount >= 0),
    promo_code VARCHAR(50),
    payment_method VARCHAR(50) CHECK (payment_method IN ('Credit Card', 'PayPal', 'Bank Transfer', 'Cash on Delivery')),
    shipping_carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    CONSTRAINT chk_shipping_date CHECK (shipping_date IS NULL OR shipping_date >= order_date)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (discount_applied >= 0),
    tax_rate NUMERIC(5, 2) DEFAULT 0.00 NOT NULL CHECK (tax_rate >= 0),
    line_total NUMERIC(12, 2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT chk_item_discount CHECK (discount_applied <= unit_price)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id INT NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE warehouses ADD COLUMN manager_name VARCHAR(150);
ALTER TABLE warehouses ADD COLUMN contact_phone VARCHAR(50);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);

CREATE VIEW view_order_details AS
SELECT 
    o.order_id,
    o.order_number,
    o.order_date,
    o.status AS order_status,
    c.customer_id,
    c.first_name || ' ' || COALESCE(c.middle_name || ' ', '') || c.last_name AS customer_name,
    c.email AS customer_email,
    w.name AS warehouse_name,
    oi.order_item_id,
    p.product_id,
    p.name AS product_name,
    p.sku AS product_sku,
    oi.quantity,
    oi.unit_price,
    oi.discount_applied,
    oi.tax_rate,
    oi.line_total,
    (oi.unit_price - oi.discount_applied) * oi.quantity AS net_subtotal,
    o.total_amount AS order_grand_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN warehouses w ON o.warehouse_id = w.warehouse_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

CREATE VIEW view_product_stock AS
SELECT 
    p.product_id,
    p.sku,
    p.name AS product_name,
    c.name AS category_name,
    s.company_name AS supplier_name,
    w.name AS warehouse_name,
    i.quantity_on_hand,
    i.quantity_reserved,
    (i.quantity_on_hand - i.quantity_reserved) AS quantity_available,
    i.reorder_level,
    i.safety_stock,
    CASE 
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= i.safety_stock THEN 'CRITICAL'
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= i.reorder_level THEN 'REORDER'
        ELSE 'OK'
    END AS stock_status
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
JOIN inventory i ON p.product_id = i.product_id
JOIN warehouses w ON i.warehouse_id = w.warehouse_id;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_migration_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readonly_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM app_migration_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM app_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE supplier_contacts TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_migration_user;

GRANT SELECT ON TABLE warehouses TO app_readonly_user;
GRANT SELECT ON TABLE suppliers TO app_readonly_user;
GRANT SELECT ON TABLE supplier_contacts TO app_readonly_user;
GRANT SELECT ON TABLE categories TO app_readonly_user;
GRANT SELECT ON TABLE products TO app_readonly_user;
GRANT SELECT ON TABLE inventory TO app_readonly_user;
GRANT SELECT ON TABLE customers TO app_readonly_user;
GRANT SELECT ON TABLE orders TO app_readonly_user;
GRANT SELECT ON TABLE order_items TO app_readonly_user;
GRANT SELECT ON TABLE audit_logs TO app_readonly_user;

GRANT SELECT ON view_order_details TO app_readonly_user;
GRANT SELECT ON view_product_stock TO app_readonly_user;
GRANT SELECT ON view_order_details TO app_migration_user;
GRANT SELECT ON view_product_stock TO app_migration_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_migration_user;

INSERT INTO warehouses (name, code, address, city, country, capacity_cubic_meters, active, manager_name, contact_phone) VALUES
('Central Distribution Center', 'CDC-01', '100 Logistics Blvd', 'Chicago', 'USA', 50000.00, TRUE, 'Marcus Vance', '+1-555-0100'),
('West Coast Fulfillment', 'WCF-02', '500 Pacific Coast Hwy', 'Los Angeles', 'USA', 35000.00, TRUE, 'Helena Shaw', '+1-555-0200'),
('East Coast Hub', 'ECH-03', '12 Warehousing Rd', 'Newark', 'USA', 40000.00, FALSE, 'Arthur Pendelton', '+1-555-0300');

INSERT INTO suppliers (company_name, contact_name, email, phone, website, tax_identifier, payment_terms_days, rating, notes) VALUES
('Global Tech Solutions', 'Jane Smith', 'contact@globaltech.com', '+1-555-0199', 'https://www.globaltech.com', 'TX-998877', 45, 4.85, 'Preferred hardware supplier with rapid delivery agreements.'),
('Eco-Friendly Packings Ltd', 'John Doe', 'sales@ecopack.co.uk', 'sales@ecopack.co.uk', '+44-20-7946-0958', 'UK-554433', 30, 4.20, 'Supplier for sustainable wrapping and custom shipping boxes.'),
('Apex Logistics Supplies', 'Michael Chang', 'm.chang@apexsupplies.com', '+86-21-6213-4567', NULL, 'CN-112233', 60, 3.90, 'Provides high-volume raw materials; longer lead times.');

INSERT INTO categories (name, description, slug, active) VALUES
('Electronics', 'Consumer electronics, parts, and gadgets', 'electronics', TRUE),
('Office Supplies', 'Paper, pens, organizational desk items', 'office-supplies', TRUE),
('Packaging', 'Boxes, tape, bubble wrap, and other packaging materials', 'packaging', TRUE);

INSERT INTO categories (parent_category_id, name, description, slug, active) VALUES
(1, 'Smartphones', 'Mobile smart devices and accessories', 'smartphones', TRUE),
(1, 'Laptops', 'Portable personal computers and notebooks', 'laptops', TRUE);

INSERT INTO products (category_id, supplier_id, sku, name, description, barcode, purchase_price, retail_price, weight_kg, dimensions_cm, is_discontinued) VALUES
(4, 1, 'PHN-XYZ-128G', 'Quantum Phone X', 'High-end smartphone with 128GB storage and OLED screen', '0123456789012', 450.0000, 799.9900, 0.185, '15x7x0.8', FALSE),
(5, 1, 'LAP-ULTRA-15', 'Apex UltraBook 15', 'Lightweight 15-inch laptop with SSD storage and 16GB RAM', '0123456789013', 850.0000, 1299.9900, 1.450, '35x23x1.5', FALSE),
(2, 2, 'OFF-NOTE-A5', 'Eco Notebook A5', 'Recycled paper A5 dotted notebook, pack of 3', '0123456789014', 2.5000, 6.9900, 0.450, '21x14.8x2', FALSE);

INSERT INTO inventory (product_id, warehouse_id, quantity_on_hand, quantity_reserved, reorder_level, safety_stock) VALUES
(1, 1, 150, 25, 30, 10),
(1, 2, 80, 10, 20, 5),
(2, 1, 45, 12, 15, 5),
(2, 2, 30, 5, 10, 3),
(3, 1, 500, 100, 100, 30),
(3, 3, 0, 0, 50, 15);

INSERT INTO customers (first_name, last_name, middle_name, email, phone, billing_address, shipping_address, date_of_birth, loyalty_points, preferred_language, is_active) VALUES
('Alice', 'Johnson', 'Marie', 'alice.j@example.com', '+1-555-1234', '123 Pine St, Seattle, WA', '123 Pine St, Seattle, WA', '1990-05-15', 350, 'en', TRUE),
('Bob', 'Miller', NULL, 'bob.m@example.org', '+1-555-5678', '456 Oak Ave, Denver, CO', '789 Elm St, Denver, CO', '1985-11-22', 120, 'en', TRUE),
('Charlie', 'Brown', 'Linus', 'charlie.b@example.net', NULL, '789 Maple Rd, Boston, MA', '789 Maple Rd, Boston, MA', '1995-02-02', 0, 'en', FALSE);

INSERT INTO orders (customer_id, warehouse_id, order_number, order_date, status, total_amount, tax_amount, shipping_fee, discount_amount, payment_method) VALUES
(1, 1, 'ORD-2023-0001', CURRENT_TIMESTAMP - INTERVAL '10 days', 'Shipped', 1606.97, 106.98, 0.00, 50.00, 'Credit Card'),
(2, 2, 'ORD-2023-0002', CURRENT_TIMESTAMP - INTERVAL '2 days', 'Processing', 806.98, 56.99, 15.00, 0.00, 'PayPal');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, tax_rate, line_total) VALUES
(1, 1, 2, 799.99, 25.00, 10.00, 1704.98),
(2, 2, 1, 1299.99, 0.00, 8.50, 1410.49);