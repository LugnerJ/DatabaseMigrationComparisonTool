DROP USER IF EXISTS migration_admin_usr;
DROP USER IF EXISTS app_user_usr;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE USER migration_admin_usr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_usr WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INT DEFAULT 0,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INT DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    preferences JSON DEFAULT '{}'::json,
    internal_notes TEXT
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    dimensions JSON DEFAULT '{}'::json,
    weight_grams NUMERIC(8, 2),
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    carrier_name VARCHAR(50),
    tracking_number VARCHAR(100),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED',
    notes TEXT,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values JSON DEFAULT NULL,
    new_values JSON DEFAULT NULL,
    session_info TEXT
);

INSERT INTO categories (category_name, description, priority_level, metadata) 
VALUES ('Electronics', 'Devices, gadgets, and electronic accessories of all kinds', 1, '{"department": "Tech", "temperature_sensitive": false}');

INSERT INTO categories (category_name, description, priority_level, metadata) 
VALUES ('Apparel', 'Clothing, footwear, and fashion accessories', 2, '{"department": "Fashion", "temperature_sensitive": false}');

INSERT INTO categories (category_name, description, priority_level, metadata) 
VALUES ('Groceries', 'Food items, beverages, and daily consumables', 3, '{"department": "Food", "temperature_sensitive": true}');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, preferences) 
VALUES ('John', 'Doe', 'john.doe.migration@example.com', '555-0100', 150, 'ACTIVE', '{"theme": "dark", "notifications": true}');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, preferences) 
VALUES ('Jane', 'Smith', 'jane.smith.migration@example.com', '555-0200', 450, 'VIP', '{"theme": "light", "notifications": false}');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, account_status, preferences) 
VALUES ('Alice', 'Johnson', 'alice.j.migration@example.com', '555-0300', 25, 'ACTIVE', '{"theme": "system", "notifications": true}');

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, reorder_level, dimensions, weight_grams) 
VALUES (1, 'ELEC-LAP-001', 'High Performance Laptop 15 inch', 1200.00, 45, 5, '{"width": 35.5, "height": 2.2, "depth": 24.0}', 1850.00);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, reorder_level, dimensions, weight_grams) 
VALUES (1, 'ELEC-MOU-002', 'Wireless Optical Mouse', 25.50, 200, 25, '{"width": 6.5, "height": 3.8, "depth": 11.2}', 95.00);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, reorder_level, dimensions, weight_grams) 
VALUES (2, 'APPL-SHI-001', 'Cotton Casual Button-Down Shirt', 45.00, 120, 15, '{"size": "L", "fit": "regular"}', 250.00);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, reorder_level, dimensions, weight_grams) 
VALUES (2, 'APPL-JEN-002', 'Slim Fit Stretch Denim Jeans', 65.00, 85, 10, '{"size": "32x32", "fit": "slim"}', 600.00);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, reorder_level, dimensions, weight_grams) 
VALUES (3, 'GRO-COF-001', 'Artisan Dark Roast Coffee Beans 1kg', 18.75, 300, 40, '{"packaging": "bag", "organic": true}', 1000.00);

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, total_amount, tax_amount, discount_amount, carrier_name, tracking_number) 
VALUES (1, 'COMPLETED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 1245.50, 99.64, 0.00, 'FedEx', 'FX-9988776655');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, total_amount, tax_amount, discount_amount, carrier_name, tracking_number) 
VALUES (2, 'PROCESSING', '456 Oak Ave, Townsville, ST 67890', '456 Oak Ave, Townsville, ST 67890', 110.00, 8.80, 5.00, 'UPS', 'UPS-1122334455');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, total_amount, tax_amount, discount_amount, carrier_name, tracking_number) 
VALUES (3, 'PENDING', '789 Pine Rd, Villageburg, ST 13579', '789 Pine Rd, Villageburg, ST 13579', 18.75, 1.50, 0.00, NULL, NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status, notes) 
VALUES (1, 1, 1, 1200.00, 0.00, 1200.00, 'FULFILLED', 'Primary item for order');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status, notes) 
VALUES (1, 2, 1, 25.50, 0.00, 25.50, 'FULFILLED', 'Accompanying accessory');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status, notes) 
VALUES (2, 3, 1, 45.00, 0.00, 45.00, 'PROCESSING', 'Apparel purchase');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status, notes) 
VALUES (2, 4, 1, 65.00, 5.00, 60.00, 'PROCESSING', 'Denim jeans with discount');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status, notes) 
VALUES (3, 5, 1, 18.75, 0.00, 18.75, 'UNFULFILLED', 'Coffee beans');

INSERT INTO audit_logs (table_name, record_id, action_type, session_info, old_values, new_values) 
VALUES ('categories', 1, 'INSERT', 'Initial data population script execution', NULL, '{"category_name": "Electronics"}');

INSERT INTO audit_logs (table_name, record_id, action_type, session_info, old_values, new_values) 
VALUES ('customers', 1, 'INSERT', 'Initial data population script execution', NULL, '{"email": "john.doe.migration@example.com"}');

GRANT CONNECT ON DATABASE postgres TO app_user_usr;
GRANT USAGE ON SCHEMA public TO app_user_usr;
GRANT SELECT, INSERT, UPDATE ON categories, customers, products, orders, order_items TO app_user_usr;
GRANT SELECT ON audit_logs TO app_user_usr;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_usr;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_usr