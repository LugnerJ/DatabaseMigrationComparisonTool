DROP USER IF EXISTS migration_readonly_user;
DROP USER IF EXISTS migration_readwrite_user;

CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INT,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    max_capacity_units INT DEFAULT 100000,
    current_utilization_ratio NUMERIC(5, 2) DEFAULT 0.00,
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    short_description VARCHAR(500),
    long_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    unit_cost NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    warehouse_id INT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    last_stock_take TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products (product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id),
    CONSTRAINT uq_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_excluding_tax NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_charges NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    total_including_tax NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50),
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_country VARCHAR(100),
    order_placed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_shipped_at TIMESTAMP WITHOUT TIME ZONE,
    order_delivered_at TIMESTAMP WITHOUT TIME ZONE,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_ordered INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    net_line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders (order_id),
    FOREIGN KEY (product_id) REFERENCES products (product_id)
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN is_vip_member BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN internal_logistics_notes TEXT;
ALTER TABLE orders ADD COLUMN scheduled_dispatch_date DATE;
ALTER TABLE order_items ADD COLUMN backorder_flag BOOLEAN DEFAULT FALSE;

INSERT INTO categories (category_name, description) VALUES
('Consumer Electronics', 'Devices, gadgets, and microcomputers designed for personal use.'),
('Smart Appliances', 'Automated residential and domestic mechanical systems and accessories.'),
('Academic Literature', 'Scientific reviews, reference items, journals, and historical publications.'),
('Apparel & Sportswear', 'High performance textile garments and outdoor fitness accessories.');

INSERT INTO warehouses (warehouse_name, city, state_province, country, postal_code, max_capacity_units) VALUES
('Central Berlin Logistics Hub', 'Berlin', 'Berlin', 'Germany', '10115', 300000),
('Bavaria Storage Facility', 'Munich', 'Bavaria', 'Germany', '80331', 180000),
('Northern Port Depository', 'Hamburg', 'Hamburg', 'Germany', '20457', 500000);

INSERT INTO products (category_id, sku, product_name, short_description, unit_price, unit_cost, weight_kg, dimensions_cm) VALUES
(1, 'SKU-ELECT-001', 'Quantum Tablet X1', 'High-definition 10-inch portable display tablet.', 799.99, 450.00, 0.650, '24x17x0.7'),
(1, 'SKU-ELECT-002', 'Noise Shield Pro', 'Active noise cancelling wireless over-ear audio system.', 249.99, 110.00, 0.320, '20x15x8'),
(2, 'SKU-APPL-001', 'InstaBrew Smart Maker', 'WiFi enabled automated pressure brewer and grinder.', 189.50, 95.00, 4.200, '35x25x30'),
(3, 'SKU-BOOK-001', 'Principles of Relational Databases', 'Comprehensive standard textbook on modern storage mechanics.', 89.00, 40.00, 1.100, '28x21x4'),
(4, 'SKU-CLOT-001', 'AeroWeave Athletic Jacket', 'Wind-resistant and waterproof breathable outdoor garment.', 120.00, 45.00, 0.450, '30x20x5');

INSERT INTO inventory (product_id, warehouse_id, quantity_on_hand, quantity_reserved, reorder_threshold, last_stock_take)
SELECT
    p.product_id,
    w.warehouse_id,
    CAST(FLOOR(150 + (EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)::BIGINT % 100) + (p.product_id * 7) + (w.warehouse_id * 11)) AS INT) AS quantity_on_hand,
    CAST(FLOOR(5 + (p.product_id * 2)) AS INT) AS quantity_reserved,
    CAST(FLOOR(20 + (p.product_id * 3)) AS INT) AS reorder_threshold,
    CURRENT_TIMESTAMP - INTERVAL '10 days'
FROM products p
CROSS JOIN warehouses w;

UPDATE products
SET long_description = COALESCE(long_description, '') || 
    ' [Evaluation Audit Code: ' || 
    UPPER(SUBSTRING(sku FROM 5 FOR 5)) || 
    '-REV-' || 
    CAST(category_id AS VARCHAR(10)) || 
    '] Price Margin Status: ' || 
    CASE 
        WHEN (unit_price - unit_cost) / unit_price >= 0.50 THEN 'HIGH_MARGIN_ASSET'
        WHEN (unit_price - unit_cost) / unit_price >= 0.25 THEN 'STABLE_COMMODITY'
        ELSE 'LOW_MARGIN_CLEARANCE'
    END,
    unit_price = CASE 
        WHEN category_id = 1 THEN unit_price * 1.05 
        ELSE unit_price 
    END,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points) VALUES
('Alexander', 'Humboldt', 'alexander.humboldt@nature-science.org', '+491701111111', 120),
('Marie', 'Curie', 'marie.curie@sorbonne.fr', '+33140512000', 450),
('Nikola', 'Tesla', 'nikola.tesla@alternating.com', '+12125550199', 980);

INSERT INTO orders (customer_id, order_status, total_excluding_tax, tax_amount, shipping_charges, total_including_tax, payment_method, shipping_address_street, shipping_address_city, shipping_address_country) VALUES
(1, 'COMPLETED', 1049.98, 199.50, 15.00, 1264.48, 'CREDIT_CARD', 'Jägerstraße 22', 'Berlin', 'Germany'),
(2, 'PROCESSING', 89.00, 17.80, 4.90, 111.70, 'PAYPAL', 'Rue Pierre et Marie Curie 12', 'Paris', 'France');

INSERT INTO order_items (order_id, product_id, quantity_ordered, unit_price, discount_amount, net_line_total) VALUES
(1, 1, 1, 799.99, 0.00, 799.99),
(1, 2, 1, 249.99, 0.00, 249.99),
(2, 4, 1, 89.00, 0.00, 89.00);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;