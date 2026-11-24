DROP USER IF EXISTS migration_admin_user;
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    birthdate DATE,
    account_status VARCHAR(50) DEFAULT 'ACTIVE',
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    discontinued BOOLEAN DEFAULT FALSE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    fulfillment_center VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (first_name, last_name, email, birthdate, account_status, loyalty_points) 
VALUES 
('John', 'Doe', 'john.doe@example.com', '1985-06-15', 'ACTIVE', 120),
('Jane', 'Smith', 'jane.smith@example.com', '1990-11-22', 'ACTIVE', 340),
('Alice', 'Johnson', 'alice.johnson@example.com', '1978-03-04', 'VIP', 1250),
('Bob', 'Brown', 'bob.brown@example.com', '1995-09-30', 'SUSPENDED', 10),
('Charlie', 'Davis', 'charlie.davis@example.com', '1988-12-12', 'ACTIVE', 55);

INSERT INTO categories (parent_category_id, category_name, description, is_active, display_order) 
VALUES 
(NULL, 'Electronics', 'Devices, gadgets and components', TRUE, 1),
(1, 'Computers', 'Laptops, desktops and accessories', TRUE, 2),
(1, 'Smartphones', 'Mobile phones and wearables', TRUE, 3),
(NULL, 'Home & Living', 'Furniture, kitchen and decor', TRUE, 4),
(4, 'Kitchen', 'Cooking appliances and utensils', TRUE, 5);

INSERT INTO products (category_id, sku, product_name, unit_price, stock_quantity, weight_kg, dimensions, discontinued, metadata) 
VALUES 
(2, 'ELEC-COMP-001', 'High-Performance Laptop 15 inch', 1299.99, 45, 1.850, '35x24x2 cm', FALSE, '{"brand": "TechCorp", "warranty": "2 years"}'),
(2, 'ELEC-COMP-002', 'Wireless Mechanical Keyboard', 149.99, 120, 0.950, '44x13x4 cm', FALSE, '{"brand": "KeyMaster", "switches": "Brown"}'),
(3, 'ELEC-PHONE-001', 'Flagship Smartphone 5G', 899.50, 80, 0.180, '15x7x0.8 cm', FALSE, '{"brand": "PhoneCo", "storage": "256GB"}'),
(5, 'HOME-KIT-001', 'Automatic Coffee Maker', 249.00, 30, 4.200, '30x20x35 cm', FALSE, '{"brand": "BrewMaster", "cups": 12}'),
(5, 'HOME-KIT-002', 'Stainless Steel Cookware Set', 199.99, 15, 8.500, '50x30x20 cm', FALSE, '{"brand": "ChefLine", "pieces": 10}');

INSERT INTO orders (customer_id, shipping_address, billing_address, order_status, shipping_cost, discount_amount, tax_amount, total_amount, fulfillment_center) 
VALUES 
(1, '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 'COMPLETED', 15.00, 0.00, 92.40, 1407.39, 'FC-East'),
(2, '456 Market Rd, Townsville, ST 67890', '456 Market Rd, Townsville, ST 67890', 'PROCESSING', 5.00, 10.00, 10.49, 155.48, 'FC-West'),
(3, '789 Ocean Ave, Coast City, ST 13579', '789 Ocean Ave, Coast City, ST 13579', 'SHIPPED', 0.00, 50.00, 62.96, 912.46, 'FC-Central'),
(4, '321 Pine St, Mountain View, ST 24680', '321 Pine St, Mountain View, ST 24680', 'CANCELLED', 10.00, 0.00, 0.00, 249.00, 'FC-East'),
(5, '654 Elm St, Forestville, ST 11223', '654 Elm St, Forestville, ST 11223', 'DELIVERED', 20.00, 15.00, 14.50, 219.49, 'FC-North');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total) 
VALUES 
(1, 1, 1, 1299.99, 0.00, 1299.99),
(1, 2, 1, 149.99, 5.00, 144.99),
(2, 2, 1, 149.99, 10.00, 139.99),
(3, 3, 1, 899.50, 50.00, 849.50),
(4, 4, 1, 249.00, 0.00, 249.00),
(5, 5, 1, 199.99, 15.00, 184.99);

INSERT INTO audit_log (table_name, record_id, action_type, old_values, new_values) 
VALUES 
('customers', 1, 'INSERT', NULL, '{"email": "john.doe@example.com"}'),
('products', 1, 'INSERT', NULL, '{"sku": "ELEC-COMP-001"}'),
('orders', 1, 'INSERT', NULL, '{"total_amount": 1407.39}');

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

ALTER TABLE products ADD COLUMN barcode VARCHAR(50);
ALTER TABLE products ADD COLUMN tax_rate NUMERIC(5, 2) DEFAULT 20.00;

ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN carrier_name VARCHAR(50);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user