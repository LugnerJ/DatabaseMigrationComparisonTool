DROP VIEW IF EXISTS order_summaries;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory_stocks;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS warehouses;
DROP USER IF EXISTS migration_app_reader;
DROP USER IF EXISTS migration_app_writer;

CREATE USER migration_app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) UNIQUE NOT NULL,
    warehouse_name VARCHAR(100) NOT NULL,
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_state VARCHAR(100),
    address_postal_code VARCHAR(20),
    address_country VARCHAR(100) DEFAULT 'USA',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_code VARCHAR(50) UNIQUE NOT NULL,
    category_name VARCHAR(100) NOT NULL,
    category_description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    account_balance NUMERIC(15, 4) DEFAULT 0.0000,
    preferences JSONB,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    category_id INTEGER REFERENCES categories(category_id),
    price_per_unit NUMERIC(12, 2) NOT NULL,
    cost_per_unit NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_date TIMESTAMP WITHOUT TIME ZONE,
    delivery_date TIMESTAMP WITHOUT TIME ZONE,
    shipping_fee NUMERIC(12, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    total_discount NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL,
    quantity_shipped INTEGER DEFAULT 0,
    unit_price_sold NUMERIC(12, 2) NOT NULL,
    unit_discount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    item_total NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_stocks (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_on_hand INTEGER DEFAULT 0,
    quantity_reserved INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    last_stock_take TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(warehouse_id, product_id)
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

INSERT INTO warehouses (warehouse_code, warehouse_name, address_street, address_city, address_state, address_postal_code, address_country)
VALUES ('WH-EAST-01', 'East Coast Distribution Center', '100 Logistics Blvd', 'Newark', 'NJ', '07114', 'USA');

INSERT INTO warehouses (warehouse_code, warehouse_name, address_street, address_city, address_state, address_postal_code, address_country)
VALUES ('WH-WEST-01', 'West Coast Fulfillment Hub', '500 Pacific Hwy', 'Seattle', 'WA', '98101', 'USA');

INSERT INTO warehouses (warehouse_code, warehouse_name, address_street, address_city, address_state, address_postal_code, address_country)
VALUES ('WH-CENT-01', 'Midwest Inventory Depot', '250 Prairie Ave', 'Chicago', 'IL', '60616', 'USA');

INSERT INTO categories (category_code, category_name, category_description, parent_category_id)
VALUES ('CAT-ELEC', 'Electronics', 'Consumer electronics, gadgets, and devices', NULL);

INSERT INTO categories (category_code, category_name, category_description, parent_category_id)
VALUES ('CAT-COMP', 'Computers', 'Laptops, Desktops, and server hardware', 1);

INSERT INTO categories (category_code, category_name, category_description, parent_category_id)
VALUES ('CAT-MOBI', 'Mobile Phones', 'Smartphones and accessories', 1);

INSERT INTO categories (category_code, category_name, category_description, parent_category_id)
VALUES ('CAT-APPL', 'Home Appliances', 'Kitchen and household appliances', NULL);

INSERT INTO customers (email_address, first_name, last_name, phone_number, date_of_birth, loyalty_points, account_balance, preferences, is_verified, middle_name, preferred_language)
VALUES ('john.doe@example.com', 'John', 'Doe', '555-0199', '1985-05-12', 150, 45.50, '{"newsletter": true, "theme": "dark"}'::jsonb, TRUE, 'Robert', 'en');

INSERT INTO customers (email_address, first_name, last_name, phone_number, date_of_birth, loyalty_points, account_balance, preferences, is_verified, middle_name, preferred_language)
VALUES ('jane.smith@example.com', 'Jane', 'Smith', '555-0144', '1990-09-23', 340, 120.00, '{"newsletter": false, "theme": "light"}'::jsonb, TRUE, 'Marie', 'en');

INSERT INTO customers (email_address, first_name, last_name, phone_number, date_of_birth, loyalty_points, account_balance, preferences, is_verified, middle_name, preferred_language)
VALUES ('alex.jones@example.com', 'Alex', 'Jones', '555-0177', '1978-12-02', 12, 0.00, '{"newsletter": true, "theme": "system"}'::jsonb, FALSE, NULL, 'es');

INSERT INTO products (sku, product_name, product_description, category_id, price_per_unit, cost_per_unit, weight_kg, is_discontinued)
VALUES ('PROD-LAP-001', 'ProBook 15 Inch', 'High performance laptop with 16GB RAM and 512GB SSD', 2, 1299.99, 850.00, 1.850, FALSE);

INSERT INTO products (sku, product_name, product_description, category_id, price_per_unit, cost_per_unit, weight_kg, is_discontinued)
VALUES ('PROD-PHN-002', 'SmartPhone Quantum 6', '6.5 inch display with 5G connectivity', 3, 799.99, 450.00, 0.195, FALSE);

INSERT INTO products (sku, product_name, product_description, category_id, price_per_unit, cost_per_unit, weight_kg, is_discontinued)
VALUES ('PROD-MIC-003', 'Turbo Wave Microwave', '1200W countertop smart microwave', 4, 189.50, 110.00, 12.400, FALSE);

INSERT INTO inventory_stocks (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_level)
VALUES (1, 1, 45, 5, 10);

INSERT INTO inventory_stocks (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_level)
VALUES (1, 2, 120, 15, 20);

INSERT INTO inventory_stocks (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_level)
VALUES (2, 1, 30, 2, 10);

INSERT INTO inventory_stocks (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_level)
VALUES (2, 3, 60, 8, 15);

INSERT INTO inventory_stocks (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_level)
VALUES (3, 2, 85, 12, 20);

INSERT INTO orders (customer_id, warehouse_id, order_number, order_status, shipping_fee, tax_rate, total_discount, total_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country)
VALUES (1, 1, 'ORD-2023-1001', 'Shipped', 15.00, 0.0825, 50.00, 1264.99, '123 Maple St', 'Edison', 'NJ', '08817', 'USA');

INSERT INTO orders (customer_id, warehouse_id, order_number, order_status, shipping_fee, tax_rate, total_discount, total_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country)
VALUES (2, 2, 'ORD-2023-1002', 'Processing', 0.00, 0.0000, 100.00, 1499.98, '456 Oak Rd', 'Bellevue', 'WA', '98004', 'USA');

INSERT INTO order_items (order_id, product_id, quantity_ordered, quantity_shipped, unit_price_sold, unit_discount, tax_amount, item_total)
VALUES (1, 1, 1, 1, 1299.99, 50.00, 103.12, 1249.99);

INSERT INTO order_items (order_id, product_id, quantity_ordered, quantity_shipped, unit_price_sold, unit_discount, tax_amount, item_total)
VALUES (2, 1, 1, 0, 1299.99, 100.00, 0.00, 1199.99);

INSERT INTO order_items (order_id, product_id, quantity_ordered, quantity_shipped, unit_price_sold, unit_discount, tax_amount, item_total)
VALUES (2, 3, 2, 0, 189.50, 0.00, 0.00, 379.00);

CREATE VIEW order_summaries AS
SELECT 
    o.order_id,
    o.order_number,
    o.order_status,
    o.order_date,
    c.customer_id,
    c.first_name || ' ' || COALESCE(c.middle_name || ' ', '') || c.last_name AS customer_full_name,
    c.email_address,
    w.warehouse_name,
    COUNT(oi.order_item_id) AS total_unique_items,
    COALESCE(SUM(oi.quantity_ordered), 0) AS total_quantity_ordered,
    o.shipping_fee,
    o.tax_rate,
    o.total_discount,
    o.total_amount,
    ROUND((o.total_amount * (1 + o.tax_rate)) + o.shipping_fee, 2) AS calculated_grand_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN warehouses w ON o.warehouse_id = w.warehouse_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY 
    o.order_id, 
    o.order_number, 
    o.order_status, 
    o.order_date, 
    c.customer_id, 
    c.first_name, 
    c.middle_name,
    c.last_name, 
    c.email_address, 
    w.warehouse_name, 
    o.shipping_fee, 
    o.tax_rate,
    o.total_discount, 
    o.total_amount;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_app_reader;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_writer;