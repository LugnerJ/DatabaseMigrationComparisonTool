DROP VIEW IF EXISTS warehouse_utilization_view;
DROP VIEW IF EXISTS customer_analytics_view;
DROP VIEW IF EXISTS sales_summary_view;
DROP TABLE IF EXISTS inventory_levels;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS warehouses;
DROP SEQUENCE IF EXISTS order_item_seq;
DROP SEQUENCE IF EXISTS order_seq;
DROP SEQUENCE IF EXISTS product_seq;
DROP SEQUENCE IF EXISTS category_seq;
DROP SEQUENCE IF EXISTS customer_seq;
DROP SEQUENCE IF EXISTS warehouse_seq;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_readwrite;

CREATE ROLE migration_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE category_seq START WITH 100;
CREATE SEQUENCE product_seq START WITH 1000;
CREATE SEQUENCE customer_seq START WITH 5000;
CREATE SEQUENCE order_seq START WITH 10000;
CREATE SEQUENCE order_item_seq START WITH 50000;
CREATE SEQUENCE warehouse_seq START WITH 10;

CREATE TABLE categories (
    id INT DEFAULT nextval('category_seq') PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    id INT DEFAULT nextval('product_seq') PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    price NUMERIC(12,2) NOT NULL CHECK (price > 0.00),
    discount NUMERIC(5,2) DEFAULT 0.00 NOT NULL CHECK (discount >= 0.00 AND discount <= 100.00),
    weight NUMERIC(8,2) DEFAULT 0.00 CHECK (weight >= 0.00),
    dimensions VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    id INT DEFAULT nextval('customer_seq') PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    joined_date DATE DEFAULT CURRENT_DATE NOT NULL
);

CREATE TABLE customer_profiles (
    customer_id INT PRIMARY KEY REFERENCES customers(id) ON DELETE CASCADE,
    bio TEXT,
    shipping_notes TEXT,
    preferred_shipping_speed VARCHAR(50) DEFAULT 'Standard'
);

CREATE TABLE orders (
    id INT DEFAULT nextval('order_seq') PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(15,2) DEFAULT 0.00 NOT NULL CHECK (total_amount >= 0.00)
);

CREATE TABLE order_items (
    id INT DEFAULT nextval('order_item_seq') PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0.00),
    tax_rate NUMERIC(5,2) DEFAULT 0.00 NOT NULL CHECK (tax_rate >= 0.00 AND tax_rate <= 100.00)
);

CREATE TABLE warehouses (
    id INT DEFAULT nextval('warehouse_seq') PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(250) NOT NULL
);

CREATE TABLE inventory_levels (
    product_id INT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    warehouse_id INT NOT NULL REFERENCES warehouses(id) ON DELETE CASCADE,
    stock_quantity INT DEFAULT 0 NOT NULL CHECK (stock_quantity >= 0),
    reorder_point INT DEFAULT 10 NOT NULL CHECK (reorder_point >= 0),
    PRIMARY KEY (product_id, warehouse_id)
);

CREATE VIEW sales_summary_view AS
SELECT
    p.id AS product_id,
    p.name AS product_name,
    p.sku AS product_sku,
    cat.name AS category_name,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - COALESCE(p.discount, 0.00) / 100.00)), 0.00) AS net_revenue,
    COALESCE(SUM(oi.quantity * oi.unit_price * (COALESCE(p.discount, 0.00) / 100.00)), 0.00) AS total_discounts_given,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - COALESCE(p.discount, 0.00) / 100.00) * (oi.tax_rate / 100.00)), 0.00) AS total_tax_collected,
    (COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - COALESCE(p.discount, 0.00) / 100.00)), 0.00) +
     COALESCE(SUM(oi.quantity * oi.unit_price * (1.00 - COALESCE(p.discount, 0.00) / 100.00) * (oi.tax_rate / 100.00)), 0.00)) AS total_gross_inclusive,
    CASE
        WHEN COALESCE(SUM(oi.quantity), 0) > 100 THEN 'High Demand'
        WHEN COALESCE(SUM(oi.quantity), 0) BETWEEN 20 AND 100 THEN 'Moderate Demand'
        ELSE 'Low Demand'
    END AS market_velocity
FROM products p
JOIN categories cat ON p.category_id = cat.id
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name, p.sku, cat.name;

CREATE VIEW customer_analytics_view AS
SELECT
    c.id AS customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    LOWER(c.email) AS formatted_email,
    COUNT(o.id) AS total_orders,
    SUM(o.total_amount) AS lifetime_value,
    AVG(o.total_amount) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    CURRENT_DATE - MAX(o.order_date)::date AS days_since_last_order,
    CASE
        WHEN COUNT(o.id) >= 10 AND SUM(o.total_amount) >= 1000 THEN 'VIP Platinum'
        WHEN COUNT(o.id) >= 5 AND SUM(o.total_amount) >= 500 THEN 'Gold'
        WHEN COUNT(o.id) >= 2 AND SUM(o.total_amount) >= 150 THEN 'Silver'
        ELSE 'Bronze'
    END AS loyalty_tier,
    (SUM(o.total_amount) * 0.05) * (1 + CASE WHEN COUNT(o.id) > 5 THEN 0.1 ELSE 0.0 END) AS reward_points_earned
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.first_name, c.last_name, c.email;

CREATE VIEW warehouse_utilization_view AS
SELECT
    w.id AS warehouse_id,
    w.name AS warehouse_name,
    w.location AS warehouse_location,
    COUNT(il.product_id) AS unique_products_stocked,
    SUM(il.stock_quantity) AS total_items_stocked,
    AVG(il.stock_quantity) AS average_items_per_product,
    SUM(CASE WHEN il.stock_quantity <= il.reorder_point THEN 1 ELSE 0 END) AS products_requiring_reorder,
    ROUND((SUM(CASE WHEN il.stock_quantity <= il.reorder_point THEN 1.00 ELSE 0.00 END) / COUNT(il.product_id)) * 100.00, 2) AS reorder_urgency_percentage
FROM warehouses w
LEFT JOIN inventory_levels il ON w.id = il.warehouse_id
GROUP BY w.id, w.name, w.location;

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, smart hubs, and consumer tech equipment'),
('Apparel', 'Clothing, footwear, and accessory products for all ages'),
('Home & Garden', 'Furniture, decor, tools, and outdoor maintenance accessories'),
('Books', 'Physical and electronic novels, textbooks, and guides'),
('Sports & Outdoors', 'Fitness gear, camping equipment, and sports accessories');

INSERT INTO products (category_id, sku, name, price, discount, weight, dimensions) VALUES
(100, 'ELEC-SMRT-001', 'Smart Home Hub v2', 129.99, 10.00, 1.20, '12x12x5 cm'),
(100, 'ELEC-CHRG-002', 'Wireless Fast Charger 15W', 29.99, 0.00, 0.40, '8x8x1 cm'),
(101, 'APPR-JACK-003', 'All-Weather Windbreaker Jacket', 89.50, 15.00, 0.85, 'Medium'),
(101, 'APPR-SHOE-004', 'Pro-Runner Lightweight Sneakers', 110.00, 5.00, 1.10, 'US Size 10'),
(102, 'HOME-LAMP-005', 'Minimalist LED Desk Lamp', 45.00, 0.00, 1.50, '15x15x45 cm'),
(102, 'HOME-CHAIR-006', 'Ergonomic Mesh Office Chair', 249.99, 20.00, 14.20, '65x65x120 cm'),
(103, 'BOOK-SQL-007', 'Mastering PostgreSQL 16 Queries', 54.95, 0.00, 0.95, 'Paperback'),
(103, 'BOOK-HIST-008', 'A History of Modern Computing', 35.00, 10.00, 1.15, 'Hardcover'),
(104, 'SPRT-MAT-009', 'Eco-Friendly Non-Slip Yoga Mat', 39.99, 5.00, 0.90, '180x60x0.6 cm'),
(104, 'SPRT-BTTL-010', 'Insulated Stainless Steel Bottle 1L', 24.50, 0.00, 0.50, '30x8x8 cm');

INSERT INTO customers (first_name, last_name, email, phone, joined_date) VALUES
('Alexander', 'Hamilton', 'ahamilton@treasury.gov', '555-0101', '2023-01-15'),
('Elizabeth', 'Schuyler', 'eliza.schuyler@nyhistory.org', '555-0102', '2023-02-14'),
('Aaron', 'Burr', 'aburr@senate.gov', '555-0103', '2023-03-22'),
('Angelica', 'Schuyler', 'angelica.church@london.co.uk', '555-0104', '2023-04-12'),
('John', 'Laurens', 'jlaurens@carolina.org', '555-0105', '2023-05-30'),
('Marquis', 'Lafayette', 'lafayette@france.army.mil', '555-0106', '2023-06-18'),
('Hercules', 'Mulligan', 'hmulligan@tailors.com', '555-0107', '2023-07-04'),
('Thomas', 'Jefferson', 'tjefferson@monticello.org', '555-0108', '2023-08-19'),
('James', 'Madison', 'jmadison@constitution.org', '555-0109', '2023-09-11'),
('George', 'Washington', 'gwashington@mtvernon.org', '555-0110', '2023-10-24');

INSERT INTO customer_profiles (customer_id, bio, shipping_notes, preferred_shipping_speed) VALUES
(5000, 'First Secretary of the Treasury. Prefers financial notifications.', 'Leave package at front desk with security.', 'Express'),
(5001, 'Philanthropist and co-founder of New York orphanages.', 'Deliver to main lobby.', 'Standard'),
(5002, 'Attorney and former Vice President. Demands strict privacy.', 'Hand-deliver to recipient only; sign-off required.', 'Express'),
(5003, 'Socialite, intellectual, and patron of the arts.', 'Deliver to primary residence mailroom.', 'Standard'),
(5004, 'Military officer and abolitionist advocate.', 'Leave on back porch behind the planter.', 'Economy'),
(5005, 'French military officer who fought in the American Revolution.', 'Deliver to embassy reception desk.', 'Express'),
(5006, 'Tailor, spy, and patriot operative.', 'Deliver to tailoring shop storefront during business hours.', 'Standard'),
(5007, 'Third President of the United States. Architect and academic.', 'Leave at plantation gate house.', 'Standard'),
(5008, 'Father of the Constitution. Fourth President.', 'Deliver to administrative office building.', 'Economy'),
(5009, 'General of the Continental Army. First President.', 'Deliver directly to guardhouse at main entrance.', 'Express');

INSERT INTO orders (customer_id, order_date, status, shipping_address, billing_address, total_amount) VALUES
(5000, '2023-11-01 10:30:00', 'Delivered', '12 Wall St, New York, NY 10005', '12 Wall St, New York, NY 10005', 214.98),
(5001, '2023-11-05 14:15:00', 'Delivered', '42 Bowery, New York, NY 10013', '42 Bowery, New York, NY 10013', 29.99),
(5002, '2023-11-10 09:00:00', 'Shipped', '88 Nassau St, New York, NY 10038', '88 Nassau St, New York, NY 10038', 199.98),
(5003, '2023-11-12 11:45:00', 'Delivered', 'Park Lane, London, UK', 'Park Lane, London, UK', 54.95),
(5005, '2023-11-15 16:30:00', 'Processing', 'Rue Saint-Honore, Paris, France', 'Rue Saint-Honore, Paris, France', 359.99),
(5006, '2023-11-18 13:00:00', 'Delivered', '23 Queen St, New York, NY 10001', '23 Queen St, New York, NY 10001', 115.00),
(5007, '2023-11-20 15:20:00', 'Pending', 'Monticello Loop, Charlottesville, VA 22902', 'Monticello Loop, Charlottesville, VA 22902', 89.95),
(5009, '2023-11-25 08:15:00', 'Delivered', 'Mount Vernon Hwy, Mount Vernon, VA 22121', 'Mount Vernon Hwy, Mount Vernon, VA 22121', 434.98);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, tax_rate) VALUES
(10000, 1000, 1, 129.99, 8.875),
(10000, 1002, 1, 89.50, 8.875),
(10001, 1001, 1, 29.99, 8.875),
(10002, 1003, 1, 110.00, 8.875),
(10002, 1002, 1, 89.50, 8.875),
(10003, 1006, 1, 54.95, 0.00),
(10004, 1005, 1, 249.99, 20.00),
(10004, 1003, 1, 110.00, 20.00),
(10005, 1008, 1, 39.99, 8.875),
(10005, 1007, 1, 35.00, 8.875),
(10005, 1009, 2, 24.50, 8.875),
(10006, 1006, 1, 54.95, 5.30),
(10006, 1007, 1, 35.00, 5.30),
(10007, 1005, 1, 249.99, 5.30),
(10007, 1000, 1, 129.99, 5.30),
(10007, 1001, 2, 29.99, 5.30);

INSERT INTO warehouses (name, location) VALUES
('East Coast Hub', 'Port of Newark, NJ'),
('West Coast Hub', 'Port of Long Beach, CA'),
('Midwest Distribution Center', 'Chicago Logistics Corridor, IL');

INSERT INTO inventory_levels (product_id, warehouse_id, stock_quantity, reorder_point) VALUES
(1000, 10, 150, 20),
(1001, 10, 500, 50),
(1002, 10, 80, 15),
(1003, 11, 200, 30),
(1004, 11, 120, 25),
(1005, 12, 45, 10),
(1006, 12, 1000, 100),
(1007, 12, 600, 50),
(1008, 10, 350, 40),
(1009, 11, 400, 40);

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;