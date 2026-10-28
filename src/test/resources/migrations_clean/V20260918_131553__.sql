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
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    account_status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'CLOSED')),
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
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0.00),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_status VARCHAR(30) DEFAULT 'PENDING' CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED')),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL CHECK (subtotal_amount >= 0.00),
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00 CHECK (tax_amount >= 0.00),
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00 CHECK (shipping_amount >= 0.00),
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00 CHECK (discount_amount >= 0.00),
    total_amount NUMERIC(14, 2) NOT NULL CHECK (total_amount >= 0.00),
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    total_price NUMERIC(12, 2) NOT NULL CHECK (total_price >= 0.00),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_applied >= 0.00),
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
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_status ON customers(account_status);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_orders_placed_at ON orders(placed_at);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_audit_logs_actor ON audit_logs(actor_name);
CREATE INDEX idx_audit_logs_performed ON audit_logs(performed_at);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, account_status, metadata)
VALUES 
    ('John', 'Doe', 'john.doe@example.com', '555-0100', '1985-06-15', 120, 'ACTIVE', '{"preferred_language": "en", "newsletter": true}'),
    ('Jane', 'Smith', 'jane.smith@example.com', '555-0200', '1990-11-22', 340, 'ACTIVE', '{"preferred_language": "es", "newsletter": false}'),
    ('Alice', 'Johnson', 'alice.j@example.com', '555-0300', '1992-02-10', 10, 'SUSPENDED', '{"preferred_language": "en", "newsletter": true}');

INSERT INTO categories (parent_category_id, category_name, category_description, is_active, display_order)
VALUES 
    (NULL, 'Electronics', 'Devices, gadgets, and electronic components', TRUE, 1),
    (NULL, 'Books', 'Printed publications, e-books, and audiobooks', TRUE, 2),
    (1, 'Computers', 'Laptops, desktops, and computer parts', TRUE, 1),
    (1, 'Smartphones', 'Mobile phones and accessories', TRUE, 2),
    (2, 'Fiction', 'Novels, short stories, and literature', TRUE, 1);

INSERT INTO products (category_id, sku, product_name, product_description, unit_price, cost_price, stock_quantity, weight_kg, dimensions_cm, is_discontinued, attributes)
VALUES 
    (3, 'COMP-LAP-001', 'Pro Laptop 15', 'High-performance laptop with 16GB RAM and 512GB SSD', 1200.00, 850.00, 45, 1.850, '35x24x2', FALSE, '{"brand": "TechCorp", "color": "Silver"}'),
    (3, 'COMP-MOU-002', 'Wireless Mouse', 'Ergonomic wireless mouse with USB receiver', 25.50, 10.00, 150, 0.120, '10x6x4', FALSE, '{"brand": "LogiTech", "color": "Black"}'),
    (4, 'PHONE-SM-001', 'SmartPhone X', 'OLED display, 128GB storage, dual camera', 799.99, 550.00, 80, 0.170, '15x7x0.8', FALSE, '{"brand": "PhoneCo", "color": "Midnight Blue"}'),
    (5, 'BOOK-FIC-001', 'The Great Adventure', 'A thrilling journey across uncharted territories', 19.99, 5.00, 200, 0.400, '20x13x3', FALSE, '{"author": "J. D. Writer", "pages": 320}');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, notes)
VALUES 
    (1, 'DELIVERED', '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 1225.50, 98.04, 15.00, 0.00, 1338.54, 'Leave package at front door'),
    (2, 'PROCESSING', '456 Oak Rd, Townsville, ST 67890', '456 Oak Rd, Townsville, ST 67890', 799.99, 64.00, 10.00, 25.00, 848.99, 'Express shipping requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, discount_applied)
VALUES 
    (1, 1, 1, 1200.00, 1200.00, 0.00),
    (1, 2, 1, 25.50, 25.50, 0.00),
    (2, 3, 1, 799.99, 799.99, 25.00);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, old_values, new_values)
VALUES 
    ('system_admin', 'INSERT', 'customers', 1, NULL, '{"email": "john.doe@example.com"}'),
    ('system_admin', 'INSERT', 'products', 1, NULL, '{"sku": "COMP-LAP-001"}');