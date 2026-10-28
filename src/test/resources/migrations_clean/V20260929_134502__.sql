DROP VIEW IF EXISTS customer_spending_summary;
DROP VIEW IF EXISTS product_inventory_status;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_supplier_map;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_preferences;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS api_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id UUID NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE user_preferences (
    preference_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    receive_newsletter BOOLEAN DEFAULT FALSE,
    preferred_language VARCHAR(10) DEFAULT 'en',
    theme VARCHAR(20) DEFAULT 'light',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY,
    parent_category_id UUID REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id UUID PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_state VARCHAR(100),
    address_postal_code VARCHAR(20),
    address_country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id UUID REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_supplier_map (
    product_id UUID REFERENCES products(product_id) ON DELETE CASCADE,
    supplier_id UUID REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    lead_time_days INTEGER DEFAULT 7,
    unit_cost NUMERIC(12, 2) NOT NULL,
    is_primary BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (product_id, supplier_id)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_fee NUMERIC(12, 2) DEFAULT 0.00,
    taxes NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payments (
    payment_id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    transaction_reference VARCHAR(100) UNIQUE,
    amount_paid NUMERIC(12, 2) NOT NULL,
    payment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE suppliers ADD COLUMN fax_number VARCHAR(50);

CREATE VIEW product_inventory_status AS
SELECT 
    p.product_id,
    p.sku,
    p.name AS product_name,
    p.quantity_in_stock,
    p.reorder_level,
    c.name AS category_name,
    CASE 
        WHEN p.quantity_in_stock = 0 THEN 'OUT_OF_STOCK'
        WHEN p.quantity_in_stock <= p.reorder_level THEN 'REORDER_REQUIRED'
        ELSE 'OK'
    END AS stock_status
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id;

CREATE VIEW customer_spending_summary AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

INSERT INTO categories (category_id, parent_category_id, name, description, slug)
VALUES 
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', NULL, 'Electronics', 'Devices and gadgets', 'electronics'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Smartphones', 'Mobile phones', 'smartphones'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Laptops', 'Portable computers', 'laptops'),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', NULL, 'Home & Kitchen', 'Household items', 'home-kitchen');

INSERT INTO suppliers (supplier_id, company_name, contact_name, contact_email, contact_phone, address_street, address_city, address_state, address_postal_code, address_country)
VALUES 
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'Apex Tech Distribution', 'John Doe', 'john@apextech.com', '+1-555-0199', '123 Tech Way', 'Silicon Valley', 'CA', '94025', 'USA'),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Global Logistics Corp', 'Jane Smith', 'jane@globlogistics.com', '+1-555-0122', '456 Freight Blvd', 'Seattle', 'WA', '98101', 'USA');

INSERT INTO products (product_id, category_id, sku, name, description, price, cost_price, quantity_in_stock, reorder_level, weight_kg)
VALUES 
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'PHN-15PRO', 'Phone 15 Pro Max', 'Latest flagship smartphone', 1199.99, 800.00, 50, 10, 0.221),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'LAP-OLED16', 'SuperBook Pro 16', 'OLED Display powerhouse laptop', 2499.99, 1800.00, 15, 5, 1.850),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', 'KIT-BLND90', 'NutriBlend 9000', 'High-speed nutrition blender', 89.99, 45.00, 3, 15, 3.200);

INSERT INTO product_supplier_map (product_id, supplier_id, lead_time_days, unit_cost, is_primary)
VALUES 
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 5, 800.00, TRUE),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 10, 1800.00, TRUE),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 14, 45.00, TRUE);

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, date_of_birth, metadata)
VALUES 
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 'Alice', 'Vanderbilt', 'alice.v@example.com', '+1-555-4321', '1990-05-15', '{"tags": ["vip", "early-adopter"]}'),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 'Bob', 'Marley', 'bob.m@example.com', '+1-555-8765', '1985-02-06', '{"tags": ["regular"]}');

INSERT INTO user_preferences (preference_id, customer_id, receive_newsletter, preferred_language, theme)
VALUES 
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a51', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', TRUE, 'en', 'dark'),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a52', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', FALSE, 'es', 'light');

INSERT INTO orders (order_id, customer_id, order_number, order_status, shipping_fee, taxes, total_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country)
VALUES 
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', 'ORD-2023-0001', 'COMPLETED', 15.00, 120.00, 1334.99, '789 Maple St', 'Austin', 'TX', '78701', 'USA'),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a42', 'ORD-2023-0002', 'PROCESSING', 0.00, 250.00, 2749.99, '101 Pine Rd', 'Portland', 'OR', '97201', 'USA');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount, total_price)
VALUES 
('10eebc99-9c0b-4ef8-bb6d-6bb9bd380a71', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 1, 1199.99, 0.00, 1199.99),
('10eebc99-9c0b-4ef8-bb6d-6bb9bd380a72', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 1, 2499.99, 0.00, 2499.99);

INSERT INTO payments (payment_id, order_id, payment_method, payment_status, transaction_reference, amount_paid)
VALUES 
('20eebc99-9c0b-4ef8-bb6d-6bb9bd380a81', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'CREDIT_CARD', 'PAID', 'TXN-99887766', 1334.99),
('20eebc99-9c0b-4ef8-bb6d-6bb9bd380a82', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 'BANK_TRANSFER', 'PAID', 'TXN-55443322', 2749.99);

INSERT INTO shipments (shipment_id, order_id, carrier_name, tracking_number, shipment_status)
VALUES 
('30eebc99-9c0b-4ef8-bb6d-6bb9bd380a91', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a61', 'FedEx', 'FDX-123456789', 'DELIVERED'),
('30eebc99-9c0b-4ef8-bb6d-6bb9bd380a92', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a62', 'UPS', 'UPS-987654321', 'SHIPPED');

INSERT INTO audit_logs (log_id, table_name, operation_type, record_id, new_values)
VALUES 
('40eebc99-9c0b-4ef8-bb6d-6bb9bd380aa1', 'customers', 'INSERT', 'd0eebc99-9c0b-4ef8-bb6d-6bb9bd380a41', '{"first_name": "Alice"}');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO api_reader;