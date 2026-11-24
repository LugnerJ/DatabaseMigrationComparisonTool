DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS transaction_items CASCADE;
DROP TABLE IF EXISTS transactions CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS stores CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL DEFAULT 'USA',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    store_name VARCHAR(150) NOT NULL,
    square_footage NUMERIC(10, 2),
    is_active BOOLEAN DEFAULT TRUE,
    opening_date DATE NOT NULL,
    contact_email VARCHAR(255),
    metadata JSON DEFAULT '{}'::json,
    CONSTRAINT fk_store_region FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    store_id INTEGER REFERENCES stores(store_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100) NOT NULL,
    performance_rating INTEGER,
    is_manager BOOLEAN DEFAULT FALSE,
    skills TEXT[],
    biography TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_taxable BOOLEAN DEFAULT TRUE,
    markup_percentage NUMERIC(5, 2) DEFAULT 10.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON DEFAULT '{}'::json,
    stock_quantity INTEGER DEFAULT 0
);

CREATE TABLE transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    store_id INTEGER NOT NULL REFERENCES stores(store_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    customer_identifier VARCHAR(128),
    transaction_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    subtotal NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(14, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    status VARCHAR(30) DEFAULT 'COMPLETED'
);

CREATE TABLE transaction_items (
    item_id BIGSERIAL PRIMARY KEY,
    transaction_id BIGINT NOT NULL REFERENCES transactions(transaction_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(14, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSON,
    new_data JSON
);

INSERT INTO regions (region_name, country) VALUES 
('North America East', 'USA'),
('North America West', 'USA'),
('Western Europe', 'Germany'),
('APAC Central', 'Japan');

INSERT INTO stores (region_id, store_name, square_footage, opening_date, contact_email, metadata) VALUES 
(1, 'New York Flagship', 15000.50, '2015-04-12', 'ny.flagship@enterprise.com', '{"floors": 3, "parking": false}'::json),
(2, 'San Francisco Hub', 12000.00, '2017-08-23', 'sf.hub@enterprise.com', '{"floors": 2, "parking": true}'::json),
(3, 'Berlin Central', 9500.25, '2019-01-15', 'berlin@enterprise.com', '{"floors": 1, "parking": true}'::json);

INSERT INTO employees (store_id, first_name, last_name, email, hire_date, salary, job_title, performance_rating, is_manager, skills, biography) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2016-03-10', 85000.00, 'Store Manager', 5, TRUE, ARRAY['Management', 'Sales', 'Logistics'], 'Experienced retail director with a demonstrated history of driving revenue growth.'),
(1, 'Bob', 'Jones', 'bob.jones@enterprise.com', '2018-06-01', 45000.00, 'Sales Associate', 4, FALSE, ARRAY['Customer Service', 'POS Operations'], 'Reliable team player with outstanding customer satisfaction scores.'),
(2, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2017-09-15', 90000.00, 'Regional Director', 5, TRUE, ARRAY['Leadership', 'Strategy', 'Finance'], 'Strategic thinker managing operations across multiple western hubs.'),
(3, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2020-02-20', 50000.00, 'Inventory Specialist', 3, FALSE, ARRAY['Supply Chain', 'Excel', 'German'], 'Detail-oriented logistics specialist ensuring optimal stock levels.');

INSERT INTO categories (parent_category_id, category_name, description, is_taxable, markup_percentage) VALUES 
(NULL, 'Electronics', 'Electronic devices and accessories', TRUE, 25.00),
(NULL, 'Apparel', 'Clothing and garments', TRUE, 40.00),
(1, 'Computers', 'Laptops, desktops and components', TRUE, 15.00),
(2, 'Footwear', 'Shoes and boots', TRUE, 35.00);

INSERT INTO products (category_id, sku, product_name, unit_price, cost_price, weight_kg, dimensions, discontinued, attributes, stock_quantity) VALUES 
(3, 'COMP-LAP-001', 'UltraBook Pro 15', 1299.99, 950.00, 1.850, '35x24x2 cm', FALSE, '{"processor": "Intel i7", "ram_gb": 16}'::json, 150),
(3, 'COMP-DES-002', 'PowerDesktop X', 999.50, 700.00, 8.500, '40x40x15 cm', FALSE, '{"processor": "AMD Ryzen 9", "ram_gb": 32}'::json, 60),
(4, 'APP-SH-001', 'Running Sneakers Air', 129.99, 45.00, 0.650, '30x20x10 cm', FALSE, '{"sizes": [8, 9, 10, 11], "color": "blue"}'::json, 300),
(2, 'APP-JKT-002', 'All-Weather Jacket', 189.00, 75.00, 1.100, '40x30x5 cm', FALSE, '{"waterproof": true, "material": "gore-tex"}'::json, 120);

INSERT INTO transactions (store_id, employee_id, customer_identifier, subtotal, tax_amount, discount_amount, total_amount, payment_method, status) VALUES 
(1, 2, 'CUST-88392', 1429.98, 128.70, 0.00, 1558.68, 'CREDIT_CARD', 'COMPLETED'),
(2, 3, 'CUST-10293', 189.00, 17.01, 10.00, 196.01, 'DEBIT_CARD', 'COMPLETED'),
(3, 4, 'CUST-55412', 1299.99, 117.00, 50.00, 1366.99, 'PAYPAL', 'COMPLETED');

INSERT INTO transaction_items (transaction_id, product_id, quantity, unit_price, line_total, discount_applied) VALUES 
(1, 1, 1, 1299.99, 1299.99, 0.00),
(1, 3, 1, 129.99, 129.99, 0.00),
(2, 4, 1, 189.00, 189.00, 10.00),
(3, 1, 1, 1299.99, 1299.99, 50.00);

INSERT INTO audit_log (table_name, operation_type, record_id, performed_by, old_data, new_data) VALUES 
('products', 'INSERT', 1, 'migration_admin', NULL, '{"sku": "COMP-LAP-001", "product_name": "UltraBook Pro 15"}'::json),
('employees', 'INSERT', 1, 'migration_admin', NULL, '{"email": "alice.smith@enterprise.com", "job_title": "Store Manager"}'::json);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT '';

ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE products ALTER COLUMN warranty_months SET DEFAULT 12;

GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON transactions, transaction_items, audit_log TO app_user;

REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM data_analyst;
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM app_user