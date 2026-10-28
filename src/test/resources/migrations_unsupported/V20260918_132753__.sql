DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_app;
DROP USER IF EXISTS migration_read;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(255) NOT NULL,
    city VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    preferred_language VARCHAR(10) DEFAULT 'en_US',
    preferences JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE RESTRICT,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_attributes JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE RESTRICT,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via INTEGER,
    freight NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    ship_name VARCHAR(100) NOT NULL,
    ship_address VARCHAR(255) NOT NULL,
    ship_city VARCHAR(50) NOT NULL,
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    billing_details JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id) ON DELETE RESTRICT,
    product_id INTEGER REFERENCES products(product_id) ON DELETE RESTRICT,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS ((unit_price * quantity) * (1.00 - discount)) STORED,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_data JSON,
    new_data JSON,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_read;

INSERT INTO employees (first_name, last_name, email, salary, commission_pct, is_active, metadata)
VALUES 
    ('John', 'Doe', 'john.doe@example.com', 75000.00, 0.05, TRUE, '{"department": "Sales", "level": "Senior", "tags": ["b2b", "enterprise"]}'),
    ('Jane', 'Smith', 'jane.smith@example.com', 82000.00, 0.08, TRUE, '{"department": "Sales", "level": "Director", "tags": ["b2c", "lead"]}'),
    ('Bob', 'Johnson', 'bob.johnson@example.com', 65000.00, 0.02, TRUE, '{"department": "Support", "level": "Junior", "tags": ["tier1"]}');

INSERT INTO customers (company_name, contact_name, contact_title, address, city, region, postal_code, country, phone, fax, credit_limit, preferred_language, preferences)
VALUES 
    ('Acme Corp', 'Wile Coyote', 'Purchasing Agent', '123 Desert Rd', 'Phoenix', 'AZ', '85001', 'USA', '555-0199', '555-0198', 15000.00, 'en_US', '{"theme": "dark", "notifications": {"email": true, "sms": false}}'),
    ('Globex Corporation', 'Hank Scorpio', 'Managing Director', '742 Evergreen Terrace', 'Springfield', 'OR', '97477', 'USA', '555-0299', '555-0298', 50000.00, 'en_US', '{"theme": "light", "notifications": {"email": true, "sms": true}}'),
    ('Initech', 'Bill Lumbergh', 'Vice President', '4120 Freemont Ave', 'Austin', 'TX', '78751', 'USA', '555-0399', '555-0398', 25000.00, 'en_US', '{"theme": "light", "notifications": {"email": false, "sms": false}}');

INSERT INTO categories (category_name, description, is_available, sort_order)
VALUES 
    ('Electronics', 'Devices, gadgets, and electronic components for modern businesses', TRUE, 10),
    ('Office Supplies', 'Paper, pens, desks, and general administrative goods', TRUE, 20),
    ('Industrial Equipment', 'Heavy machinery, tools, and replacement parts', TRUE, 30);

INSERT INTO products (product_name, category_id, quantity_per_unit, unit_price, units_in_stock, units_on_order, reorder_level, discontinued, product_attributes)
VALUES 
    ('Ergonomic Office Chair', 2, '1 piece', 249.99, 45, 10, 15, FALSE, '{"weight_kg": 14.5, "color": "black", "warranty_years": 3}'),
    ('Standing Desk Frame', 2, '1 kit', 499.50, 20, 5, 5, FALSE, '{"weight_kg": 28.0, "color": "silver", "warranty_years": 5}'),
    ('Industrial Drill Press', 3, '1 unit', 1250.00, 5, 2, 2, FALSE, '{"power_watts": 750, "voltage": 220, "warranty_years": 1}'),
    ('Wireless Presentation Remote', 1, '1 piece', 49.99, 120, 30, 25, FALSE, '{"battery_type": "AAA", "range_meters": 15, "warranty_years": 2}');

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, ship_via, freight, ship_name, ship_address, ship_city, ship_region, ship_postal_code, ship_country, order_status, billing_details)
VALUES 
    (1, 1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '3 days', 1, 45.50, 'Acme Corp', '123 Desert Rd', 'Phoenix', 'AZ', '85001', 'USA', 'SHIPPED', '{"method": "credit_card", "card_last4": "1234", "paid": true}'),
    (2, 2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 2, 120.00, 'Globex Corporation', '742 Evergreen Terrace', 'Springfield', 'OR', '97477', 'USA', 'PROCESSING', '{"method": "invoice", "po_number": "PO-98765", "paid": false}');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount)
VALUES 
    (1, 1, 249.99, 2, 0.05),
    (1, 4, 49.99, 5, 0.00),
    (2, 2, 499.50, 1, 0.10),
    (2, 3, 1250.00, 1, 0.00);

INSERT INTO audit_logs (table_name, record_id, action_type, old_data, new_data)
VALUES 
    ('employees', 1, 'INSERT', NULL, '{"employee_id": 1, "first_name": "John", "last_name": "Doe"}'),
    ('customers', 1, 'INSERT', NULL, '{"customer_id": 1, "company_name": "Acme Corp"}'),
    ('products', 1, 'INSERT', NULL, '{"product_id": 1, "product_name": "Ergonomic Office Chair"}');