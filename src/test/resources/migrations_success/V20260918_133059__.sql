DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON,
    notes TEXT,
    internal_rank NUMERIC(10, 2) DEFAULT 1.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    metadata JSON,
    search_vector BYTEA,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT price_positive CHECK (unit_price >= 0.00)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_status VARCHAR(50) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    discount_total NUMERIC(10, 2) DEFAULT 0.00,
    grand_total NUMERIC(12, 2) NOT NULL,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER NOT NULL,
    quantity_reserved INTEGER DEFAULT 0,
    reorder_threshold INTEGER DEFAULT 10,
    last_restock_date TIMESTAMP WITH TIME ZONE,
    location_aisle VARCHAR(10),
    location_shelf VARCHAR(10)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_id INTEGER,
    old_values JSON,
    new_values JSON,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic accessories for everyday use'),
('Books', 'Physical and educational literature across various genres'),
('Home & Kitchen', 'Appliances, cookware, and decorative items for households'),
('Apparel', 'Clothing, footwear, and fashion accessories'),
('Sports & Outdoors', 'Equipment for outdoor activities, fitness, and sports');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, internal_rank) VALUES 
('John', 'Doe', 'john.doe.migration@example.com', '555-0101', 150, 2.50),
('Jane', 'Smith', 'jane.smith.migration@example.com', '555-0102', 320, 4.10),
('Alice', 'Johnson', 'alice.johnson.migration@example.com', '555-0103', 50, 1.00),
('Bob', 'Brown', 'bob.brown.migration@example.com', '555-0104', 1200, 9.80),
('Charlie', 'Davis', 'charlie.davis.migration@example.com', '555-0105', 0, 1.00);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, weight_kg, dimensions) VALUES 
(1, 'ELEC-PHONE-001', 'Smartphone X', 799.99, 450.00, 0.185, '15x7x0.8cm'),
(1, 'ELEC-LAP-002', 'Ultrabook Pro 14', 1299.99, 900.00, 1.250, '31x21x1.5cm'),
(2, 'BOOK-SQL-101', 'Mastering PostgreSQL 16', 49.99, 20.00, 0.850, '24x19x4cm'),
(3, 'HOME-BLEND-201', 'High-Speed Blender', 129.99, 65.00, 3.100, '40x20x20cm'),
(4, 'APPA-JACK-301', 'Winter Parka', 199.99, 80.00, 1.100, '60x40x10cm');

INSERT INTO orders (customer_id, order_status, billing_address, shipping_address, tax_amount, shipping_cost, discount_total, grand_total, tracking_number) VALUES 
(1, 'DELIVERED', '123 Main St, Cityville', '123 Main St, Cityville', 64.00, 15.00, 0.00, 878.99, 'TRK123456789'),
(2, 'PROCESSING', '456 Oak Ave, Townsville', '456 Oak Ave, Townsville', 104.00, 0.00, 50.00, 1353.99, 'TRK987654321'),
(3, 'SHIPPED', '789 Pine Rd, Villageport', '789 Pine Rd, Villageport', 4.00, 5.00, 0.00, 58.99, 'TRK456789123'),
(4, 'DELIVERED', '321 Elm St, Metropolis', '321 Elm St, Metropolis', 10.40, 10.00, 10.00, 140.39, 'TRK321654987'),
(5, 'CANCELLED', '654 Maple Dr, Suburbia', '654 Maple Dr, Suburbia', 0.00, 0.00, 0.00, 199.99, NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status) VALUES 
(1, 1, 1, 799.99, 0.00, 799.99, 'FULFILLED'),
(2, 2, 1, 1299.99, 50.00, 1249.99, 'PROCESSING'),
(3, 3, 1, 49.99, 0.00, 49.99, 'SHIPPED'),
(4, 4, 1, 129.99, 10.00, 119.99, 'FULFILLED'),
(5, 5, 1, 199.99, 0.00, 199.99, 'CANCELLED');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, quantity_reserved, reorder_threshold, location_aisle, location_shelf) VALUES 
(1, 'WH-EAST', 150, 5, 20, 'A1', '3'),
(2, 'WH-EAST', 75, 2, 10, 'A2', '1'),
(3, 'WH-WEST', 300, 1, 50, 'B1', '4'),
(4, 'WH-WEST', 80, 0, 15, 'C3', '2'),
(5, 'WH-EAST', 45, 1, 10, 'D4', '5');

INSERT INTO audit_logs (actor_name, action_type, target_table, target_id, new_values) VALUES 
('system_init', 'INSERT', 'categories', 1, '{"category_name": "Electronics"}'),
('system_init', 'INSERT', 'customers', 1, '{"email": "john.doe.migration@example.com"}'),
('system_init', 'INSERT', 'products', 1, '{"sku": "ELEC-PHONE-001"}'),
('system_init', 'INSERT', 'orders', 1, '{"grand_total": 878.99}'),
('system_init', 'INSERT', 'inventory', 1, '{"warehouse_code": "WH-EAST"}')