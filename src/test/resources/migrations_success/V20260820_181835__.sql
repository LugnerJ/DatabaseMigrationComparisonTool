DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL DEFAULT 'US',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    birth_date DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_featured BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    freight_charge NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50) NOT NULL,
    is_express_delivery BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    discount_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO regions (region_code, region_name, country_code) VALUES
('NA-EAST', 'North America East', 'US'),
('NA-WEST', 'North America West', 'US'),
('EU-CENTRAL', 'Europe Central', 'DE'),
('APAC-SE', 'Asia Pacific Southeast', 'SG');

INSERT INTO categories (category_name, category_slug, description, display_order, is_featured) VALUES
('Electronics', 'electronics', 'Electronic devices and accessories', 1, TRUE),
('Computers', 'computers', 'Laptops, desktops and components', 2, TRUE),
('Office Supplies', 'office-supplies', 'Paper, pens, and general office utilities', 3, FALSE),
('Furniture', 'furniture', 'Desks, chairs, and storage units', 4, FALSE);

INSERT INTO customers (region_id, first_name, last_name, email, phone_number, credit_limit, loyalty_points, status) VALUES
(1, 'Alice', 'Smith', 'alice.smith@example.com', '555-0101', 5000.00, 150, 'ACTIVE'),
(2, 'Bob', 'Johnson', 'bob.johnson@example.com', '555-0202', 7500.00, 320, 'ACTIVE'),
(3, 'Charlie', 'Brown', 'charlie.brown@example.com', '555-0303', 2500.00, 45, 'ACTIVE'),
(4, 'Diana', 'Prince', 'diana.prince@example.com', '555-0404', 10000.00, 1200, 'VIP');

INSERT INTO products (category_id, sku, product_name, product_description, unit_price, cost_price, units_in_stock, reorder_level, weight_kg) VALUES
(1, 'ELEC-001', 'Wireless Mouse', 'Ergonomic wireless optical mouse', 29.99, 12.50, 150, 20, 0.150),
(1, 'ELEC-002', 'Mechanical Keyboard', 'RGB backlit mechanical keyboard', 89.99, 40.00, 75, 15, 0.950),
(2, 'COMP-001', 'UltraWide Monitor 34-inch', 'Curved widescreen monitor for productivity', 399.99, 250.00, 30, 5, 7.200),
(3, 'OFF-001', 'Printer Paper (Ream)', 'A4 standard copy paper 500 sheets', 6.99, 3.20, 500, 100, 2.500);

INSERT INTO orders (customer_id, order_status, shipping_address, shipping_city, shipping_postal_code, shipping_country, freight_charge, tax_amount, total_amount, payment_method, is_express_delivery) VALUES
(1, 'COMPLETED', '123 Main St', 'New York', '10001', 'USA', 10.00, 3.00, 42.99, 'CREDIT_CARD', FALSE),
(2, 'PROCESSING', '456 Market St', 'San Francisco', '94105', 'USA', 25.00, 28.00, 452.99, 'PAYPAL', TRUE),
(3, 'PENDING', '789 Unter den Linden', 'Berlin', '10117', 'Germany', 15.00, 0.00, 89.99, 'BANK_TRANSFER', FALSE);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount_percentage, line_total) VALUES
(1, 1, 29.99, 1, 0.00, 29.99),
(2, 3, 399.99, 1, 0.00, 399.99),
(3, 2, 89.99, 1, 0.00, 89.99);

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;