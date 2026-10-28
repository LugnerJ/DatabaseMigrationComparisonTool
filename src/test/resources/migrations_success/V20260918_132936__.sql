DROP USER IF EXISTS migration_user;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    address_line1 VARCHAR(100),
    address_line2 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) DEFAULT 'USA',
    birth_date DATE,
    notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER DEFAULT 0,
    units_on_order INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    supplier_name VARCHAR(100),
    warranty_months INTEGER DEFAULT 12,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_fee NUMERIC(8, 2) DEFAULT 0.00,
    taxes NUMERIC(8, 2) DEFAULT 0.00,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00,
    payment_method VARCHAR(30),
    is_paid BOOLEAN DEFAULT FALSE,
    shipping_address VARCHAR(200),
    shipping_city VARCHAR(50),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(50),
    tracking_number VARCHAR(100),
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.05,
    fulfilled BOOLEAN DEFAULT FALSE,
    fulfillment_date TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    performed_by VARCHAR(50) DEFAULT CURRENT_USER,
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    ip_address VARCHAR(45),
    session_info TEXT
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_user;
GRANT SELECT, INSERT ON audit_logs TO migration_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;

INSERT INTO categories (category_name, description, is_featured, display_order) VALUES
('Electronics', 'Devices, gadgets, and electronic accessories', TRUE, 1),
('Books', 'Literature, educational, and reference materials', FALSE, 2),
('Clothing', 'Apparel, shoes, and fashion accessories', TRUE, 3),
('Home and Garden', 'Furniture, tools, and decorative items', FALSE, 4),
('Sports', 'Athletic gear, exercise equipment, and outdoor recreation', TRUE, 5);

INSERT INTO products (product_name, category_id, sku, unit_price, units_in_stock, weight_kg, supplier_name) VALUES
('Wireless Mouse', 1, 'ELEC-WM-001', 25.99, 150, 0.150, 'TechSupplies Inc'),
('Mechanical Keyboard', 1, 'ELEC-MK-002', 89.99, 75, 0.950, 'TechSupplies Inc'),
('SQL Performance Tuning Guide', 2, 'BOOK-SQL-001', 49.99, 40, 0.800, 'DataPress'),
('Advanced Relational Databases', 2, 'BOOK-ARB-002', 79.99, 20, 1.200, 'DataPress'),
('Running Shoes', 3, 'CLO-RS-001', 119.99, 60, 0.700, 'FootwearGlobal'),
('Cotton T-Shirt', 3, 'CLO-TS-002', 19.99, 200, 0.200, 'ApparelCorp'),
('Ergonomic Office Chair', 4, 'HOME-EOC-001', 249.99, 15, 14.500, 'OfficeFurnishings'),
('LED Desk Lamp', 4, 'HOME-LDL-002', 34.99, 85, 1.100, 'HomeDecorCo'),
('Yoga Mat', 5, 'SPORT-YM-001', 29.99, 110, 0.900, 'FitnessFirst'),
('Dumbbell Set 20kg', 5, 'SPORT-DS-002', 129.99, 25, 20.000, 'FitnessFirst');

INSERT INTO customers (first_name, last_name, email, phone_number, credit_limit, city, country) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0101', 1500.00, 'New York', 'USA'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0202', 2500.00, 'Los Angeles', 'USA'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-0303', 1000.00, 'Chicago', 'USA'),
('Bob', 'Brown', 'bob.brown@example.com', '555-0404', 500.00, 'Houston', 'USA'),
('Charlie', 'Davis', 'charlie.davis@example.com', '555-0505', 3000.00, 'Phoenix', 'USA');

INSERT INTO orders (customer_id, order_date, status, shipping_fee, taxes, payment_method, is_paid, shipping_city, shipping_country) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', 'Shipped', 10.00, 5.00, 'Credit Card', TRUE, 'New York', 'USA'),
(2, CURRENT_TIMESTAMP - INTERVAL '4 days', 'Processing', 15.00, 8.00, 'PayPal', TRUE, 'Los Angeles', 'USA'),
(3, CURRENT_TIMESTAMP - INTERVAL '3 days', 'Pending', 5.00, 2.00, 'Credit Card', FALSE, 'Chicago', 'USA'),
(4, CURRENT_TIMESTAMP - INTERVAL '2 days', 'Delivered', 0.00, 12.00, 'Bank Transfer', TRUE, 'Houston', 'USA'),
(5, CURRENT_TIMESTAMP - INTERVAL '1 day', 'Cancelled', 0.00, 0.00, 'PayPal', FALSE, 'Phoenix', 'USA');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, fulfilled) VALUES
(1, 1, 2, 25.99, 0.00, TRUE),
(1, 2, 1, 89.99, 5.00, TRUE),
(2, 3, 1, 49.99, 0.00, FALSE),
(2, 4, 1, 79.99, 10.00, FALSE),
(3, 5, 1, 119.99, 0.00, FALSE),
(4, 7, 1, 249.99, 25.00, TRUE),
(4, 8, 2, 34.99, 0.00, TRUE),
(5, 9, 3, 29.99, 0.00, FALSE);

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data, ip_address) VALUES
('customers', 1, 'INSERT', NULL, '{"first_name": "John", "last_name": "Doe"}', '192.168.1.10'),
('products', 1, 'INSERT', NULL, '{"sku": "ELEC-WM-001", "price": 25.99}', '192.168.1.10'),
('orders', 1, 'INSERT', NULL, '{"order_id": 1, "status": "Shipped"}', '192.168.1.15');