DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_sales_performance;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

CREATE OR REPLACE FUNCTION public.clean_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'shop_admin') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM shop_admin;
        REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM shop_admin;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM shop_admin;
        DROP USER shop_admin;
    END IF;
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'shop_analyst') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM shop_analyst;
        REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM shop_analyst;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM shop_analyst;
        DROP USER shop_analyst;
    END IF;
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'shop_api') THEN
        REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM shop_api;
        REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM shop_api;
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM shop_api;
        DROP USER shop_api;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_roles();
DROP FUNCTION public.clean_roles();

CREATE USER shop_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER shop_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER shop_api WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    billing_address_line1 VARCHAR(255),
    billing_address_line2 VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    shipping_address_line1 VARCHAR(255),
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    is_vip BOOLEAN DEFAULT FALSE,
    referred_by_customer_id INT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_customer_referrer FOREIGN KEY (referred_by_customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0,
    meta_title VARCHAR(255),
    meta_description VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    barcode VARCHAR(100),
    name VARCHAR(255) NOT NULL,
    short_description VARCHAR(500),
    long_description TEXT,
    price DECIMAL(12, 2) NOT NULL,
    cost DECIMAL(12, 2) NOT NULL,
    msrp DECIMAL(12, 2),
    weight_kg DECIMAL(8, 3) DEFAULT 0.000,
    length_cm DECIMAL(8, 2) DEFAULT 0.00,
    width_cm DECIMAL(8, 2) DEFAULT 0.00,
    height_cm DECIMAL(8, 2) DEFAULT 0.00,
    stock_quantity INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    is_active BOOLEAN DEFAULT TRUE,
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    shipping_status VARCHAR(50) NOT NULL,
    subtotal DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0.00,
    shipping_amount DECIMAL(12, 2) DEFAULT 0.00,
    tax_amount DECIMAL(12, 2) DEFAULT 0.00,
    total_amount DECIMAL(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    cost_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0.00,
    tax_amount DECIMAL(12, 2) DEFAULT 0.00,
    total_amount DECIMAL(12, 2) NOT NULL,
    sku_at_sale VARCHAR(100) NOT NULL,
    name_at_sale VARCHAR(255) NOT NULL,
    is_returned BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_order_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    payment_number VARCHAR(100) NOT NULL UNIQUE,
    payment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(12, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    gateway_name VARCHAR(100),
    transaction_id VARCHAR(150),
    response_code VARCHAR(50),
    response_message TEXT,
    status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payment_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    carrier VARCHAR(100) NOT NULL,
    service_type VARCHAR(100),
    tracking_number VARCHAR(150),
    shipping_cost DECIMAL(12, 2) DEFAULT 0.00,
    shipping_status VARCHAR(50) NOT NULL,
    estimated_delivery TIMESTAMP,
    actual_delivery TIMESTAMP,
    recipient_name VARCHAR(200) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_shipping_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    change_quantity INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    reference_id INT,
    reference_type VARCHAR(50),
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE VIEW customer_order_summary AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date
FROM 
    customers c
LEFT JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_sales_performance AS
SELECT 
    p.product_id,
    p.sku,
    p.name,
    cat.name AS category_name,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.total_amount), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.quantity * oi.cost_price), 0.00) AS total_cost,
    COALESCE(SUM(oi.total_amount) - SUM(oi.quantity * oi.cost_price), 0.00) AS net_profit
FROM 
    products p
INNER JOIN 
    categories cat ON p.category_id = cat.category_id
LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id
GROUP BY 
    p.product_id, p.sku, p.name, cat.name;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;

INSERT INTO categories (name, description, is_active, display_order) VALUES
('Electronics', 'Devices, gadgets, and components', TRUE, 1),
('Books', 'Physical and electronic literature', TRUE, 2),
('Apparel', 'Clothing, shoes, and accessories', TRUE, 3);

INSERT INTO products (category_id, sku, barcode, name, short_description, price, cost, stock_quantity) VALUES
(1, 'ELEC-LAP-001', '123456789012', 'SuperBook Pro 15', 'High-performance laptop for professionals', 1299.99, 850.00, 50),
(1, 'ELEC-PHN-002', '123456789013', 'XPhone Ultra 5G', 'Latest generation smartphone with OLED display', 899.99, 520.00, 120),
(2, 'BOOK-SQL-003', '123456789014', 'Mastering PostgreSQL 16', 'Comprehensive guide to advanced SQL features', 59.99, 20.00, 200),
(3, 'APPA-TSH-004', '123456789015', 'Cotton Comfort T-Shirt', '100% organic cotton basic t-shirt', 19.99, 5.50, 500);

INSERT INTO customers (first_name, last_name, email, phone, is_vip, preferred_language) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', TRUE, 'en'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', FALSE, 'en'),
('Alice', 'Johnson', 'alice.j@example.com', '555-0102', FALSE, 'fr');

INSERT INTO orders (customer_id, order_number, status, payment_status, shipping_status, subtotal, tax_amount, total_amount) VALUES
(1, 'ORD-2023-10001', 'COMPLETED', 'PAID', 'DELIVERED', 1359.98, 108.80, 1468.78),
(2, 'ORD-2023-10002', 'PROCESSING', 'PAID', 'PENDING', 919.98, 73.60, 993.58);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, cost_price, total_amount, sku_at_sale, name_at_sale) VALUES
(1, 1, 1, 1299.99, 850.00, 1299.99, 'ELEC-LAP-001', 'SuperBook Pro 15'),
(1, 3, 1, 59.99, 20.00, 59.99, 'BOOK-SQL-003', 'Mastering PostgreSQL 16'),
(2, 2, 1, 899.99, 520.00, 899.99, 'ELEC-PHN-002', 'XPhone Ultra 5G'),
(2, 4, 1, 19.99, 5.50, 19.99, 'APPA-TSH-004', 'Cotton Comfort T-Shirt');

INSERT INTO payments (order_id, payment_number, amount, payment_method, gateway_name, transaction_id, status) VALUES
(1, 'PAY-10001', 1468.78, 'CREDIT_CARD', 'Stripe', 'ch_1Nxyz23984', 'SUCCESS'),
(2, 'PAY-10002', 993.58, 'PAYPAL', 'PayPal Express', 'PAYID-MT12345678', 'SUCCESS');

INSERT INTO shipping_details (order_id, carrier, service_type, tracking_number, shipping_cost, shipping_status, recipient_name, address_line1, city, state, postal_code, country) VALUES
(1, 'FedEx', 'Priority Overnight', '123456789012', 15.00, 'DELIVERED', 'John Doe', '123 Main St', 'Boston', 'MA', '02108', 'USA'),
(2, 'DHL', 'Express', '987654321098', 20.00, 'IN_TRANSIT', 'Jane Smith', '456 Oak Ave', 'New York', 'NY', '10001', 'USA');

INSERT INTO inventory_log (product_id, change_quantity, reason, reference_id, reference_type) VALUES
(1, -1, 'Customer Order', 1, 'order_item'),
(3, -1, 'Customer Order', 1, 'order_item'),
(2, -1, 'Customer Order', 2, 'order_item'),
(4, -1, 'Customer Order', 2, 'order_item');

GRANT USAGE ON SCHEMA public TO shop_admin, shop_analyst, shop_api;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO shop_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO shop_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE orders, order_items, payments, shipping_details TO shop_api;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO shop_admin, shop_api;