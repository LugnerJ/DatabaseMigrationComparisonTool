DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    dimensions VARCHAR(50),
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(50) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_restock_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and electronic accessories for everyday use'),
('Apparel', 'Clothing, footwear, and fashion accessories for all seasons'),
('Home & Garden', 'Furniture, tools, and decor to enhance your living space');
INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, credit_limit) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0101', 150, 2500.00),
('Jane', 'Smith', 'jane.smith@example.com', '555-0202', 320, 5000.00),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0303', 45, 1000.00);
INSERT INTO products (category_id, product_name, sku, unit_price, weight_kg, dimensions) VALUES
(1, 'Wireless Mouse', 'EL-WM-001', 29.99, 0.150, '10x5x3 cm'),
(1, 'Mechanical Keyboard', 'EL-MK-002', 89.99, 0.950, '45x15x4 cm'),
(2, 'Cotton T-Shirt', 'AP-TS-001', 19.99, 0.200, 'M'),
(3, 'LED Desk Lamp', 'HG-DL-001', 45.00, 1.200, '20x20x50 cm');
INSERT INTO orders (customer_id, shipping_address, billing_address, total_amount, tax_amount) VALUES
(1, '123 Main St, Cityville', '123 Main St, Cityville', 119.98, 9.60),
(2, '456 Oak Rd, Townsville', '456 Oak Rd, Townsville', 19.99, 1.60),
(3, '789 Pine Ave, Villageton', '789 Pine Ave, Villageton', 45.00, 3.60);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES
(1, 1, 1, 29.99, 29.99),
(1, 2, 1, 89.99, 89.99),
(2, 3, 1, 19.99, 19.99),
(3, 4, 1, 45.00, 45.00);
INSERT INTO inventory (product_id, warehouse_location, stock_quantity, reorder_threshold) VALUES
(1, 'WH-NORTH', 150, 20),
(2, 'WH-NORTH', 75, 15),
(3, 'WH-SOUTH', 300, 50),
(4, 'WH-EAST', 60, 10);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, orders, order_items, inventory TO app_user;
GRANT SELECT ON categories, products TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON categories, products, customers, orders, order_items, inventory, audit_logs TO report_user;
ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE inventory ADD COLUMN bin_location VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45)