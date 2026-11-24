DROP VIEW IF EXISTS order_summaries;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;

DROP USER IF EXISTS app_reader_user;
DROP USER IF EXISTS app_writer_user;

CREATE USER app_reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50),
    fax VARCHAR(50),
    homepage TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    picture BYTEA,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INTEGER NOT NULL REFERENCES suppliers(supplier_id),
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    units_in_stock INTEGER DEFAULT 0 NOT NULL,
    units_on_order INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 0 NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_code VARCHAR(10) UNIQUE NOT NULL,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50),
    email VARCHAR(150),
    preferred_language VARCHAR(10) DEFAULT 'en' NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via INTEGER,
    freight NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    ship_name VARCHAR(100),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 NOT NULL,
    tax_rate NUMERIC(4, 2) DEFAULT 0.19 NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER UNIQUE NOT NULL REFERENCES orders(order_id),
    tracking_number VARCHAR(100),
    carrier_name VARCHAR(100) NOT NULL,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    shipping_status VARCHAR(50) DEFAULT 'In Transit' NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE suppliers ADD COLUMN backup_phone VARCHAR(50);
ALTER TABLE customers ADD COLUMN segment_code VARCHAR(10);
ALTER TABLE products ADD COLUMN internal_sku VARCHAR(100);

CREATE VIEW order_summaries AS
SELECT
    o.order_id,
    c.company_name AS customer_name,
    c.city AS customer_city,
    c.country AS customer_country,
    o.order_date,
    o.status AS order_status,
    SUM(oi.unit_price * oi.quantity * (1.0 - oi.discount)) AS subtotal,
    SUM(oi.unit_price * oi.quantity * (1.0 - oi.discount) * oi.tax_rate) AS tax_amount,
    o.freight,
    (SUM(oi.unit_price * oi.quantity * (1.0 - oi.discount) * (1.0 + oi.tax_rate)) + o.freight) AS total_amount,
    COUNT(oi.product_id) AS total_items,
    AVG(oi.quantity) AS average_item_quantity,
    MAX(oi.unit_price) AS most_expensive_item,
    sd.tracking_number,
    sd.carrier_name,
    sd.shipping_status,
    CASE
        WHEN o.shipped_date IS NULL THEN 'Not Shipped'
        WHEN o.shipped_date <= o.required_date THEN 'On Time'
        ELSE 'Delayed'
    END AS delivery_performance,
    DENSE_RANK() OVER (PARTITION BY c.country ORDER BY SUM(oi.unit_price * oi.quantity * (1.0 - oi.discount)) DESC) as customer_country_rank
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN shipping_details sd ON o.order_id = sd.order_id
GROUP BY
    o.order_id,
    c.company_name,
    c.city,
    c.country,
    o.order_date,
    o.status,
    o.freight,
    o.shipped_date,
    o.required_date,
    sd.tracking_number,
    sd.carrier_name,
    sd.shipping_status;

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and electronic components'),
('Apparel', 'Clothing, footwear, and accessories'),
('Home & Kitchen', 'Furniture, cookware, and home decor'),
('Books', 'Physical books, e-books, and audiobooks'),
('Sports & Outdoors', 'Athletic gear, outdoor equipment, and sportswear');

INSERT INTO suppliers (company_name, contact_name, contact_title, address, city, country, phone) VALUES
('TechCorp Ind.', 'Alice Smith', 'Sales Manager', '123 Tech Way', 'San Jose', 'USA', '555-0192'),
('Global Threads', 'Bob Jones', 'Account Exec', '456 Fashion Ave', 'London', 'UK', '44-20-7946-0958'),
('EcoHome Co.', 'Charlie Brown', 'Director of Ops', '789 Green Rd', 'Vancouver', 'Canada', '1-604-555-0134');

INSERT INTO products (product_name, supplier_id, category_id, quantity_per_unit, unit_price, units_in_stock) VALUES
('Smartphone X', 1, 1, '1 unit per box', 799.99, 150),
('Laptop Pro', 1, 1, '1 unit per box', 1299.99, 50),
('Cotton T-Shirt', 2, 2, 'Pack of 3', 24.99, 500),
('Running Shoes', 2, 2, '1 pair', 89.99, 200),
('Ceramic Frying Pan', 3, 3, '1 unit', 45.00, 80),
('Ergonomic Chair', 3, 3, '1 unit', 250.00, 30);

INSERT INTO customers (customer_code, company_name, contact_name, city, country, email) VALUES
('CUST001', 'Alpha Retail', 'David Miller', 'New York', 'USA', 'david@alpharetail.com'),
('CUST002', 'Beta Logistics', 'Emma Watson', 'Paris', 'France', 'emma@betalogistics.fr'),
('CUST003', 'Gamma Solutions', 'Frank Castle', 'Berlin', 'Germany', 'frank@gammasol.de');

INSERT INTO orders (customer_id, order_date, required_date, shipped_date, freight, status, ship_country) VALUES
(1, '2023-10-01 10:00:00', '2023-10-10 17:00:00', '2023-10-03 14:30:00', 15.50, 'Shipped', 'USA'),
(2, '2023-10-05 11:15:00', '2023-10-15 17:00:00', '2023-10-08 12:00:00', 25.00, 'Shipped', 'France'),
(3, '2023-10-10 09:30:00', '2023-10-20 17:00:00', NULL, 50.00, 'Processing', 'Germany');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, tax_rate) VALUES
(1, 1, 799.99, 2, 0.05, 0.08),
(1, 3, 24.99, 5, 0.00, 0.08),
(2, 4, 89.99, 10, 0.10, 0.20),
(2, 6, 250.00, 1, 0.00, 0.20),
(3, 2, 1299.99, 1, 0.00, 0.19),
(3, 5, 45.00, 3, 0.00, 0.19);

INSERT INTO shipping_details (order_id, tracking_number, carrier_name, estimated_delivery, actual_delivery, shipping_cost, shipping_status) VALUES
(1, 'TRK123456789', 'FedEx', '2023-10-05 18:00:00', '2023-10-05 15:20:00', 12.00, 'Delivered'),
(2, 'TRK987654321', 'DHL', '2023-10-12 18:00:00', '2023-10-11 11:00:00', 22.50, 'Delivered');

GRANT SELECT ON suppliers, categories, products, customers, orders, order_items, shipping_details, order_summaries TO app_reader_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers, categories, products, customers, orders, order_items, shipping_details, order_summaries TO app_writer_user;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq, categories_category_id_seq, products_product_id_seq, customers_customer_id_seq, orders_order_id_seq, shipping_details_shipping_id_seq TO app_writer_user;