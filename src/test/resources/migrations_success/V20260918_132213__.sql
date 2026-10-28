DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS sales_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(20) DEFAULT 'BRONZE'
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(6, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_location VARCHAR(50) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(50) NOT NULL,
    record_id INT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO categories (category_name, description) 
VALUES 
('Electronics', 'Devices, gadgets, and electronic accessories'),
('Books', 'Physical and educational literature'),
('Home & Kitchen', 'Appliances and decor for residential living'),
('Apparel', 'Clothing, footwear, and fashion accessories'),
('Sports & Outdoors', 'Equipment for athletic and outdoor activities');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier) 
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 'GOLD'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 'SILVER'),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 'PLATINUM'),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', 'BRONZE'),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '555-0505', 'GOLD');

INSERT INTO products (category_id, sku, product_name, unit_price, weight_kg, is_active) 
VALUES 
(1, 'ELEC-PHONE-001', 'Smartphone Pro X', 999.99, 0.20, TRUE),
(1, 'ELEC-LAP-002', 'Ultrabook 14-inch', 1299.50, 1.35, TRUE),
(2, 'BOOK-SQL-101', 'Mastering PostgreSQL 16', 49.99, 0.85, TRUE),
(3, 'HOME-BLEN-201', 'High-Speed Blender', 89.99, 3.10, TRUE),
(4, 'APPA-SHIRT-301', 'Merino Wool Sweater', 75.00, 0.40, TRUE),
(5, 'SPOR-TENT-401', '4-Person Camping Tent', 249.99, 5.50, TRUE);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, reorder_threshold, last_restock_date) 
VALUES 
(1, 'WH-NORTH-A1', 150, 20, CURRENT_TIMESTAMP),
(2, 'WH-NORTH-A2', 75, 15, CURRENT_TIMESTAMP),
(3, 'WH-CENTRAL-B1', 300, 50, CURRENT_TIMESTAMP),
(4, 'WH-SOUTH-C3', 120, 25, CURRENT_TIMESTAMP),
(5, 'WH-EAST-D1', 200, 40, CURRENT_TIMESTAMP),
(6, 'WH-EAST-D2', 45, 10, CURRENT_TIMESTAMP);

INSERT INTO orders (customer_id, order_date, order_status, shipping_address, billing_address, total_amount) 
VALUES 
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', 'COMPLETED', '123 Main St, Cityville', '123 Main St, Cityville', 1049.98),
(2, CURRENT_TIMESTAMP - INTERVAL '3 days', 'PROCESSING', '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 89.99),
(3, CURRENT_TIMESTAMP - INTERVAL '1 day', 'PENDING', '789 Pine Ave, Villageburg', '789 Pine Ave, Villageburg', 1299.50);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) 
VALUES 
(1, 1, 1, 999.99, 0.00),
(1, 3, 1, 49.99, 0.00),
(2, 4, 1, 89.99, 0.00),
(3, 2, 1, 1299.50, 0.00);

INSERT INTO audit_logs (action_type, table_name, record_id, details) 
VALUES 
('BULK_INSERT', 'categories', NULL, 'Initial seeding of categories table'),
('BULK_INSERT', 'customers', NULL, 'Initial seeding of customers table'),
('BULK_INSERT', 'products', NULL, 'Initial seeding of products table'),
('BULK_INSERT', 'inventory', NULL, 'Initial seeding of inventory table'),
('BULK_INSERT', 'orders', NULL, 'Initial seeding of orders table');

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO sales_analyst;
GRANT SELECT, INSERT, UPDATE ON inventory, products TO inventory_manager;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE inventory OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin