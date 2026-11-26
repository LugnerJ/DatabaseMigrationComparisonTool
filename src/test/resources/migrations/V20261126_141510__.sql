DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS regional_offices;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regional_offices (
    office_id INT PRIMARY KEY,
    office_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    established_date DATE,
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 2),
    stock_quantity INT,
    manufacturer VARCHAR(200),
    warranty_period_months INT
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    registration_date TIMESTAMP,
    loyalty_points INT DEFAULT 0
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    office_id INT REFERENCES regional_offices(office_id),
    order_date TIMESTAMP,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE inventory_items (
    item_id INT PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_location VARCHAR(100),
    batch_number VARCHAR(50),
    arrival_date DATE,
    expiry_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100),
    details TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO categories (category_id, category_name, description) VALUES (1, 'Electronics', 'Devices and gadgets');
INSERT INTO categories (category_id, category_name, description) VALUES (2, 'Furniture', 'Office and home furniture');
INSERT INTO categories (category_id, category_name, description) VALUES (3, 'Stationery', 'Writing and office supplies');
INSERT INTO categories (category_id, category_name, description) VALUES (4, 'Books', 'Educational materials');
INSERT INTO categories (category_id, category_name, description) VALUES (5, 'Software', 'Digital licenses');
INSERT INTO categories (category_id, category_name, description) VALUES (6, 'Hardware', 'Computing components');
INSERT INTO categories (category_id, category_name, description) VALUES (7, 'Apparel', 'Company branded clothing');

INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (101, 1, 'Laptop', 1200.00, 50);
INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (102, 1, 'Mouse', 25.00, 200);
INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (103, 3, 'Pen', 1.50, 1000);
INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (104, 2, 'Chair', 150.00, 30);
INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (105, 5, 'Anti-Virus', 49.99, 100);

ALTER TABLE products ADD COLUMN discount_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE orders ADD COLUMN shipping_address VARCHAR(500);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE regional_offices ADD COLUMN head_manager VARCHAR(150);
ALTER TABLE regional_offices ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE inventory_items ADD COLUMN shelf_position VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level INT;

INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('System', 'Initialization', 'Admin', 'Database schema created', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Categories', 'BulkInsert', 'Admin', 'Added core categories', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Products', 'BulkInsert', 'Admin', 'Added initial stock', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Schema', 'Update', 'Admin', 'Added columns to products and customers', 2);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Access', 'RoleManagement', 'Admin', 'Created analyst and manager roles', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Config', 'Setup', 'Admin', 'Migration completed successfully', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Audit', 'Logging', 'System', 'Audit records initialized', 0);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Regional', 'Setup', 'Admin', 'Registered primary offices', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Orders', 'Ready', 'System', 'Order system operational', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_name, details, severity_level) VALUES ('Inventory', 'Ready', 'System', 'Inventory module operational', 1);