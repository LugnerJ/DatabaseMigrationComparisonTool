DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    metadata JSON,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_grams NUMERIC(10, 2),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    maximum_capacity INTEGER NOT NULL DEFAULT 1000,
    location_aisle VARCHAR(20),
    location_shelf VARCHAR(20),
    last_restock_date TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    placed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (name, description) VALUES 
('Electronics', 'Devices, gadgets, and electronic accessories for everyday use'),
('Apparel', 'Clothing, footwear, and fashion accessories for all seasons'),
('Home & Kitchen', 'Furniture, appliances, and decorative items for living spaces');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, metadata) VALUES 
('John', 'Doe', 'john.doe@example.com', '555-0100', 150, '{"tier": "gold", "preferred_language": "en"}'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0200', 320, '{"tier": "platinum", "preferred_language": "en"}'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0300', 45, '{"tier": "silver", "preferred_language": "es"}');

INSERT INTO products (category_id, sku, name, description, unit_price, cost_price, weight_grams, dimensions, attributes) VALUES 
(1, 'ELEC-LAP-001', 'High-Performance Laptop', '15-inch screen, 16GB RAM, 512GB SSD storage', 1200.00, 850.00, 1800.00, '35x24x2 cm', '{"brand": "TechCorp", "warranty_years": 2}'),
(1, 'ELEC-MOU-002', 'Wireless Ergonomic Mouse', 'Optical wireless mouse with adjustable DPI', 45.99, 15.00, 120.00, '12x7x4 cm', '{"brand": "ErgoTech", "battery": "AA"}'),
(2, 'APPA-JAC-001', 'Winter Down Jacket', 'Warm waterproof jacket for extreme cold weather', 199.99, 75.00, 950.00, 'N/A', '{"size": "L", "color": "Navy"}'),
(3, 'HOME-BLN-001', 'High-Speed Kitchen Blender', 'Countertop blender for smoothies and food processing', 89.99, 40.00, 3100.00, '20x20x40 cm', '{"power_watts": 1200}');

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_threshold, maximum_capacity, location_aisle, location_shelf) VALUES 
(1, 'WH-EAST-01', 45, 10, 200, 'A1', 'S3'),
(2, 'WH-EAST-01', 150, 25, 500, 'A2', 'S1'),
(3, 'WH-WEST-02', 80, 15, 300, 'B4', 'S2'),
(4, 'WH-WEST-02', 30, 10, 150, 'C1', 'S5');

INSERT INTO orders (customer_id, order_status, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country, subtotal_amount, tax_amount, shipping_amount, total_amount) VALUES 
(1, 'COMPLETED', '123 Elm Street', 'Springfield', 'IL', '62701', 'USA', 1245.99, 99.68, 15.00, 1360.67),
(2, 'PROCESSING', '456 Oak Avenue', 'Metropolis', 'NY', '10001', 'USA', 199.99, 16.00, 10.00, 225.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) VALUES 
(1, 1, 1, 1200.00, 0.00, 1200.00),
(1, 2, 1, 45.99, 0.00, 45.99),
(2, 3, 1, 199.99, 0.00, 199.99);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user