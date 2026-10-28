DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    account_status VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    birth_date DATE,
    preferences TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INTEGER DEFAULT 0 NOT NULL,
    reorder_level INTEGER DEFAULT 5 NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(50),
    product_metadata TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_fee NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    taxes NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) NOT NULL,
    product_id INTEGER REFERENCES products(product_id) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER DEFAULT 1 NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00 NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED' NOT NULL,
    item_notes TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    old_values TEXT,
    new_values TEXT,
    session_details TEXT
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_names ON customers(last_name, first_name);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (category_name, description, is_active) VALUES
('Electronics', 'Devices, gadgets, and electronic accessories of all kinds', TRUE),
('Books', 'Physical books, textbooks, novels, and educational publications', TRUE),
('Apparel', 'Clothing, footwear, and fashion accessories for all seasons', TRUE),
('Home & Kitchen', 'Furniture, appliances, cookware, and domestic goods', TRUE),
('Sports & Outdoors', 'Sporting goods, camping gear, and outdoor recreation equipment', TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, birth_date) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', 150, 'ACTIVE', '1985-06-12'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 320, 'ACTIVE', '1990-11-23'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0300', 75, 'ACTIVE', '1992-02-14'),
('Bob', 'Brown', 'bob.brown@example.com', '555-0400', 0, 'SUSPENDED', '1980-09-05'),
('Charlie', 'Davis', 'charlie.davis@example.com', '555-0500', 500, 'ACTIVE', '1995-12-30');

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, reorder_level, weight_grams, dimensions) VALUES
(1, 'ELEC-PHONE-001', 'Smartphone X', 799.99, 45, 10, 180.00, '15x7x0.8 cm'),
(1, 'ELEC-LAP-002', 'Ultrabook Pro 14', 1299.50, 15, 5, 1250.00, '32x22x1.5 cm'),
(2, 'BOOK-SQL-101', 'Mastering PostgreSQL 16', 49.99, 120, 20, 850.00, '24x19x4 cm'),
(3, 'APP-JCKT-201', 'Winter Parka', 149.99, 30, 8, 1100.00, 'Standard L'),
(4, 'HOME-BLND-301', 'Countertop Blender', 89.00, 25, 6, 2500.00, '40x20x20 cm'),
(5, 'SPRT-TENT-401', '4-Person Dome Tent', 220.00, 10, 3, 4200.00, '60x20x20 cm');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, shipping_fee, taxes, discount_amount, notes) VALUES
(1, 'COMPLETED', '123 Main St, Springfield, IL', '123 Main St, Springfield, IL', 15.00, 56.00, 10.00, 'Leave package on porch'),
(2, 'PROCESSING', '456 Oak Ave, Metropolis, NY', '456 Oak Ave, Metropolis, NY', 25.00, 91.00, 0.00, 'Call before delivery'),
(3, 'SHIPPED', '789 Pine Rd, Gotham, NJ', '789 Pine Rd, Gotham, NJ', 0.00, 3.50, 5.00, 'Gift wrap requested'),
(1, 'PENDING', '123 Main St, Springfield, IL', '123 Main St, Springfield, IL', 10.00, 14.00, 0.00, 'Express delivery');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, fulfillment_status, item_notes) VALUES
(1, 1, 799.99, 1, 10.00, 'FULFILLED', 'Primary item'),
(1, 3, 49.99, 2, 0.00, 'FULFILLED', 'Book bundle'),
(2, 2, 1299.50, 1, 0.00, 'PROCESSING', 'High-value item'),
(3, 3, 49.99, 1, 5.00, 'SHIPPED', 'Single book'),
(4, 5, 89.00, 1, 0.00, 'UNFULFILLED', 'Kitchen appliance');

INSERT INTO audit_logs (table_name, record_id, action_type, old_values, new_values, session_details) VALUES
('customers', 1, 'INSERT', NULL, 'ID: 1, Email: john.doe@example.com', 'Initial seed data migration'),
('products', 1, 'INSERT', NULL, 'SKU: ELEC-PHONE-001, Price: 799.99', 'Initial catalog load'),
('orders', 1, 'INSERT', NULL, 'Order ID: 1, Status: COMPLETED', 'Initial transaction seed');

SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM audit_logs;