DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS regions;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS data_entry_user;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    geo_code VARCHAR(10)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    region_id INTEGER REFERENCES regions(region_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2),
    stock_level INTEGER
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(50),
    quantity_on_hand INTEGER,
    last_restock_date TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    price_at_purchase NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON regions TO reporting_user;
GRANT SELECT ON suppliers TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON inventory TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;

GRANT SELECT, INSERT, UPDATE ON products TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON inventory TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON orders TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON customers TO data_entry_user;

INSERT INTO regions (region_name, geo_code) VALUES ('North America', 'NA');
INSERT INTO regions (region_name, geo_code) VALUES ('Europe', 'EU');
INSERT INTO regions (region_name, geo_code) VALUES ('Asia', 'AS');

INSERT INTO categories (category_name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (category_name, description) VALUES ('Office', 'Supplies and furniture');
INSERT INTO categories (category_name, description) VALUES ('Home', 'Appliances and decor');

INSERT INTO suppliers (company_name, contact_name, region_id) VALUES ('Global Tech', 'Alice Smith', 1);
INSERT INTO suppliers (company_name, contact_name, region_id) VALUES ('Euro Supplies', 'Hans Muller', 2);
INSERT INTO suppliers (company_name, contact_name, region_id) VALUES ('Asia Corp', 'Kenji Sato', 3);

INSERT INTO products (product_name, supplier_id, category_id, unit_price, stock_level) VALUES ('Laptop', 1, 1, 1200.00, 50);
INSERT INTO products (product_name, supplier_id, category_id, unit_price, stock_level) VALUES ('Desk Chair', 2, 2, 150.00, 200);
INSERT INTO products (product_name, supplier_id, category_id, unit_price, stock_level) VALUES ('Coffee Machine', 3, 3, 85.00, 100);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, last_restock_date) VALUES (1, 'Warehouse A', 50, CURRENT_TIMESTAMP);
INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, last_restock_date) VALUES (2, 'Warehouse B', 200, CURRENT_TIMESTAMP);
INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, last_restock_date) VALUES (3, 'Warehouse A', 100, CURRENT_TIMESTAMP);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1350.00, 'Pending');
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 85.00, 'Shipped');

INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 2, 1, 150.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (2, 3, 1, 85.00);

INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('orders', 'INSERT', 'admin');

ALTER TABLE products ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE suppliers ADD COLUMN email VARCHAR(255);
ALTER TABLE suppliers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE customers ADD COLUMN phone VARCHAR(20);
ALTER TABLE customers ADD COLUMN address TEXT;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE order_items ADD COLUMN discount NUMERIC(5, 2);
ALTER TABLE regions ADD COLUMN country_count INTEGER;

INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('schema_migration', 'UPDATE', 'admin')