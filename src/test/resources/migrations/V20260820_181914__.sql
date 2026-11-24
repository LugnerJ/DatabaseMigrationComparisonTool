DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INT REFERENCES regions(region_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    loyalty_points INT DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    birth_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    category_description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_status VARCHAR(30) DEFAULT 'PENDING',
    order_total NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP,
    delivered_at TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price_at_sale NUMERIC(12, 2) NOT NULL,
    item_discount NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    old_data JSON,
    new_data JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO regions (region_code, region_name, tax_rate) VALUES 
('NA-EAST', 'North America East', 0.0800),
('NA-WEST', 'North America West', 0.0725),
('EU-CENTRAL', 'Europe Central', 0.1900),
('APAC-SE', 'Asia Pacific Southeast', 0.1000);

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, loyalty_points, account_status, birth_date) VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', '555-0101', 120, 'ACTIVE', '1985-04-12'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '555-0202', 450, 'ACTIVE', '1990-09-23'),
(3, 'Hans', 'Gruber', 'hans.gruber@example.com', '555-0303', 15, 'SUSPENDED', '1978-11-05'),
(4, 'Mei', 'Lin', 'mei.lin@example.com', '555-0404', 890, 'ACTIVE', '1995-02-19');

INSERT INTO categories (parent_category_id, category_name, category_description, is_featured, display_order) VALUES 
(NULL, 'Electronics', 'Electronic devices and accessories', TRUE, 1),
(1, 'Computers', 'Laptops, desktops, and components', TRUE, 2),
(1, 'Mobile Phones', 'Smartphones and smartwatches', TRUE, 3),
(NULL, 'Home & Living', 'Furniture and home appliances', FALSE, 4);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, dimensions, attributes) VALUES 
(2, 'COMP-LAP-001', 'UltraBook Pro 15', 1299.99, 45, 1500.00, '35x24x2', '{"brand": "TechCorp", "processor": "i7", "ram": "16GB"}'),
(2, 'COMP-DESK-002', 'OfficeStation Desktop', 899.50, 12, 8500.00, '45x40x20', '{"brand": "TechCorp", "processor": "i5", "ram": "8GB"}'),
(3, 'MOB-PH-003', 'ApexPhone X', 999.00, 120, 180.00, '15x7x1', '{"brand": "Apex", "storage": "256GB", "screen": "OLED"}'),
(4, 'HOME-CH-004', 'Ergonomic Office Chair', 249.99, 30, 12000.00, '60x60x110', '{"material": "Mesh", "color": "Black"}');

INSERT INTO orders (customer_id, order_status, order_total, discount_amount, shipping_cost, shipping_address, billing_address) VALUES 
(1, 'COMPLETED', 1329.99, 50.00, 20.00, '123 Main St, New York, NY', '123 Main St, New York, NY'),
(2, 'PROCESSING', 999.00, 0.00, 15.00, '456 Market St, San Francisco, CA', '456 Market St, San Francisco, CA'),
(4, 'SHIPPED', 249.99, 10.00, 10.00, '789 Orchard Rd, Singapore', '789 Orchard Rd, Singapore');

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_sale, item_discount, line_total) VALUES 
(1, 1, 1, 1299.99, 50.00, 1249.99),
(1, 4, 1, 100.00, 0.00, 100.00),
(2, 3, 1, 999.00, 0.00, 999.00),
(3, 4, 1, 249.99, 10.00, 239.99);

INSERT INTO audit_log (table_name, operation_type, record_id, old_data, new_data) VALUES 
('customers', 'INSERT', 1, NULL, '{"customer_id": 1, "email": "john.doe@example.com"}'),
('customers', 'INSERT', 2, NULL, '{"customer_id": 2, "email": "jane.smith@example.com"}'),
('products', 'INSERT', 1, NULL, '{"product_id": 1, "sku": "COMP-LAP-001"}'),
('orders', 'INSERT', 1, NULL, '{"order_id": 1, "order_total": 1329.99}');

GRANT CONNECT ON DATABASE postgres TO app_admin_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly_user;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_log;
SELECT COUNT(*) FROM regions;
SELECT COUNT(*) FROM categories;