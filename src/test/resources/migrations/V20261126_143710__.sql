DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS reporting_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    weight REAL,
    dimensions VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    payment_method VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT
);

CREATE TABLE shipments (
    shipment_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    tracking_number VARCHAR(100),
    carrier VARCHAR(100),
    shipped_date TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'PREPARING'
);

CREATE TABLE shipment_items (
    item_id INTEGER PRIMARY KEY,
    shipment_id INTEGER REFERENCES shipments(shipment_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    packed_by VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

ALTER TABLE categories ADD COLUMN created_by VARCHAR(100);
ALTER TABLE categories ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN currency VARCHAR(3);
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER;
ALTER TABLE shipments ADD COLUMN weight_kg REAL;
ALTER TABLE shipment_items ADD COLUMN box_id VARCHAR(50);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Devices and Gadgets');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Furniture', 'Home and Office');
INSERT INTO categories (category_id, name, description) VALUES (3, 'Books', 'Literature and Education');
INSERT INTO categories (category_id, name, description) VALUES (4, 'Stationery', 'Office Supplies');
INSERT INTO categories (category_id, name, description) VALUES (5, 'Appliances', 'Kitchen and Home');

INSERT INTO products (product_id, category_id, name, sku, price) VALUES (101, 1, 'Laptop', 'LPT-001', 1200.00);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (102, 1, 'Mouse', 'MSE-002', 25.50);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (103, 2, 'Desk', 'DSK-003', 150.00);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (104, 3, 'PostgreSQL Guide', 'BK-001', 45.00);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (105, 4, 'Notebook', 'NB-001', 5.99);
INSERT INTO products (product_id, category_id, name, sku, price) VALUES (106, 5, 'Coffee Maker', 'CFM-001', 89.99);

INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (3, 'Bob', 'Brown', 'bob.brown@example.com');

INSERT INTO orders (order_id, customer_id, total_amount) VALUES (1001, 1, 1225.50);
INSERT INTO orders (order_id, customer_id, total_amount) VALUES (1002, 2, 150.00);
INSERT INTO orders (order_id, customer_id, total_amount) VALUES (1003, 3, 50.99);

INSERT INTO shipments (shipment_id, order_id, tracking_number) VALUES (5001, 1001, 'TRK-999');
INSERT INTO shipments (shipment_id, order_id, tracking_number) VALUES (5002, 1002, 'TRK-888');

INSERT INTO shipment_items (item_id, shipment_id, product_id, quantity) VALUES (9001, 5001, 101, 1);
INSERT INTO shipment_items (item_id, shipment_id, product_id, quantity) VALUES (9002, 5001, 102, 1);
INSERT INTO shipment_items (item_id, shipment_id, product_id, quantity) VALUES (9003, 5002, 103, 1);

INSERT INTO audit_logs (log_id, table_name, operation, record_id) VALUES (1, 'products', 'INSERT', 101);
INSERT INTO audit_logs (log_id, table_name, operation, record_id) VALUES (2, 'products', 'INSERT', 102);
INSERT INTO audit_logs (log_id, table_name, operation, record_id) VALUES (3, 'products', 'INSERT', 103);
INSERT INTO audit_logs (log_id, table_name, operation, record_id) VALUES (4, 'products', 'INSERT', 104);
INSERT INTO audit_logs (log_id, table_name, operation, record_id) VALUES (5, 'products', 'INSERT', 105);
INSERT INTO audit_logs (log_id, table_name, operation, record_id) VALUES (6, 'products', 'INSERT', 106)