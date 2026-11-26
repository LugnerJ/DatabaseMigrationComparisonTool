DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_id INT REFERENCES categories(id)
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    category_id INT REFERENCES categories(id),
    stock_quantity INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    dimensions_width DECIMAL(10, 2),
    dimensions_height DECIMAL(10, 2),
    weight DECIMAL(10, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    manufacturer VARCHAR(255),
    warranty_period_months INT
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    shipping_address VARCHAR(255),
    billing_address VARCHAR(255),
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT,
    is_gift BOOLEAN DEFAULT FALSE,
    discount_applied DECIMAL(10, 2) DEFAULT 0.00
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(id),
    product_id INT NOT NULL REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    tax_amount DECIMAL(10, 2) NOT NULL,
    line_total DECIMAL(12, 2) NOT NULL,
    shipping_status VARCHAR(50),
    return_date TIMESTAMP WITH TIME ZONE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Laptops', 'Portable computers');
INSERT INTO products (name, sku, price, category_id, stock_quantity) VALUES ('Laptop Pro', 'LAP-001', 1200.00, 2, 50);
INSERT INTO products (name, sku, price, category_id, stock_quantity) VALUES ('Mouse', 'MSE-001', 25.00, 1, 200);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'Pending');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, tax_amount, line_total) VALUES (1, 1, 1, 1200.00, 0.00, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, tax_amount, line_total) VALUES (1, 2, 1, 25.00, 0.00, 25.00);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN rating_average DECIMAL(3, 2);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE order_items ADD COLUMN discount_percent DECIMAL(5, 2);
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN suffix VARCHAR(10);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE products ADD COLUMN energy_efficiency_class VARCHAR(5);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE order_items ADD COLUMN customs_declaration_id VARCHAR(50);
ALTER TABLE order_items ADD COLUMN package_weight DECIMAL(8, 3);
ALTER TABLE products ADD COLUMN origin_country VARCHAR(100);
ALTER TABLE products ADD COLUMN hazard_type VARCHAR(50);
ALTER TABLE customers ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE orders ADD COLUMN payment_transaction_id VARCHAR(255);
ALTER TABLE orders ADD COLUMN gateway_response_code VARCHAR(20);
ALTER TABLE order_items ADD COLUMN warranty_code VARCHAR(100);
ALTER TABLE order_items ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE categories ADD COLUMN display_order INT DEFAULT 0;