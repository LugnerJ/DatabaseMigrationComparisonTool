DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'ACTIVE',
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    category_description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(250) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    delivery_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    internal_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INTEGER,
    old_values JSON,
    new_values JSON,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, account_status, metadata) 
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '1985-04-12', 150, 'ACTIVE', '{"tier": "GOLD", "preferred_store": "Downtown"}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', '1990-09-23', 45, 'ACTIVE', '{"tier": "SILVER", "preferred_store": "Northside"}'),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', '1978-12-05', 300, 'VIP', '{"tier": "PLATINUM", "preferred_store": "Westend"}'),
('Diana', 'Prince', 'diana.prince@example.com', '555-0404', '1992-06-15', 520, 'ACTIVE', '{"tier": "PLATINUM", "preferred_store": "Downtown"}'),
('Ethan', 'Hunt', 'ethan.hunt@example.com', '555-0505', '1983-11-01', 10, 'SUSPENDED', '{"tier": "BRONZE", "preferred_store": "Eastside"}');

INSERT INTO categories (parent_category_id, category_name, category_description, is_active, display_order) 
VALUES 
(NULL, 'Electronics', 'Devices, gadgets, and electronic components', TRUE, 10),
(NULL, 'Home & Living', 'Furniture, appliances, and kitchenware', TRUE, 20),
(1, 'Computers', 'Laptops, desktops, and accessories', TRUE, 11),
(1, 'Audio', 'Headphones, speakers, and amplifiers', TRUE, 12),
(2, 'Kitchen', 'Cookware, cutlery, and kitchen appliances', TRUE, 21);

INSERT INTO products (category_id, sku, product_name, product_description, unit_price, cost_price, stock_quantity, reorder_level, weight_kg, dimensions, is_discontinued, attributes) 
VALUES 
(3, 'COMP-LAP-001', 'Pro Ultrabook 15', 'High performance laptop with 16GB RAM and 512GB SSD', 1299.99, 950.00, 45, 5, 1.800, '35x24x2 cm', FALSE, '{"brand": "TechCorp", "warranty_years": 2}'),
(3, 'COMP-MOU-002', 'Wireless Ergonomic Mouse', 'Comfortable vertical mouse for long working hours', 49.99, 22.50, 120, 15, 0.150, '12x7x6 cm', FALSE, '{"brand": "ErgoGear", "wireless": true}'),
(4, 'AUD-HPK-003', 'Noise Cancelling Headphones', 'Over-ear active noise cancelling bluetooth headphones', 249.99, 140.00, 80, 10, 0.300, '20x18x8 cm', FALSE, '{"brand": "SoundWave", "battery_hours": 30}'),
(5, 'KIT-BLN-004', 'High-Speed Blender', '1200W kitchen blender for smoothies and soups', 89.99, 45.00, 60, 8, 3.500, '40x20x20 cm', FALSE, '{"brand": "HomeChef", "power_watts": 1200}'),
(5, 'KIT-KFE-005', 'Espresso Machine', 'Automatic espresso maker with built-in grinder', 499.99, 320.00, 25, 4, 7.200, '35x30x40 cm', FALSE, '{"brand": "CafePrime", "pressure_bar": 15}');

INSERT INTO orders (customer_id, order_status, shipping_cost, tax_amount, discount_amount, total_amount, internal_notes, delivery_address, billing_address) 
VALUES 
(1, 'COMPLETED', 15.00, 104.00, 20.00, 1398.99, 'Express delivery requested', '123 Main St, Cityville', '123 Main St, Cityville'),
(2, 'PROCESSING', 5.00, 4.00, 0.00, 58.99, NULL, '456 Oak Rd, Townsville', '456 Oak Rd, Townsville'),
(3, 'SHIPPED', 0.00, 20.00, 25.00, 244.99, 'Fragile items', '789 Pine Ave, Metropolis', '789 Pine Ave, Metropolis'),
(4, 'PENDING', 25.00, 42.50, 50.00, 517.49, 'Call before delivery', '321 Elm St, Gotham', '321 Elm St, Gotham'),
(1, 'CANCELLED', 0.00, 0.00, 0.00, 1299.99, 'Cancelled by customer', '123 Main St, Cityville', '123 Main St, Cityville');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total, fulfillment_status) 
VALUES 
(1, 1, 1, 1299.99, 20.00, 1279.99, 'FULFILLED'),
(2, 2, 1, 49.99, 0.00, 49.99, 'UNFULFILLED'),
(3, 3, 1, 249.99, 25.00, 224.99, 'FULFILLED'),
(4, 4, 1, 89.99, 0.00, 89.99, 'UNFULFILLED'),
(4, 5, 1, 499.99, 50.00, 449.99, 'UNFULFILLED');

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_values, new_values) 
VALUES 
('system', 'INSERT', 'customers', 1, NULL, '{"customer_id": 1, "email": "alice.smith@example.com"}'),
('system', 'INSERT', 'products', 1, NULL, '{"product_id": 1, "sku": "COMP-LAP-001"}'),
('admin_user', 'UPDATE', 'products', 1, '{"stock_quantity": 50}', '{"stock_quantity": 45}');