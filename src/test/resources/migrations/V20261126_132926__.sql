DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority INT DEFAULT 0,
    internal_code VARCHAR(50),
    department_name VARCHAR(100),
    meta_tags TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    is_taxable BOOLEAN DEFAULT TRUE,
    supplier_name VARCHAR(255),
    warehouse_location VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    min_stock_level INT DEFAULT 5,
    max_stock_level INT DEFAULT 1000
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    loyalty_points INT DEFAULT 0,
    status VARCHAR(50),
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2),
    shipping_address VARCHAR(500),
    order_status VARCHAR(50),
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE,
    discount_applied NUMERIC(10, 2) DEFAULT 0,
    tax_amount NUMERIC(10, 2),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2),
    is_returned BOOLEAN DEFAULT FALSE,
    warehouse_id INT,
    batch_number VARCHAR(50),
    picking_priority INT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

INSERT INTO categories (name, description, priority, department_name) VALUES ('Electronics', 'Devices and Gadgets', 10, 'Tech');
INSERT INTO categories (name, description, priority, department_name) VALUES ('Office', 'Supplies and Equipment', 5, 'Admin');
INSERT INTO categories (name, description, priority, department_name) VALUES ('Furniture', 'Tables and Chairs', 2, 'Ops');
INSERT INTO categories (name, description, priority, department_name) VALUES ('Software', 'Applications', 8, 'IT');
INSERT INTO categories (name, description, priority, department_name) VALUES ('Books', 'Educational Material', 1, 'HR');

INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('E001', 'Laptop', 999.99, 50, 1);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('E002', 'Mouse', 25.50, 200, 1);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('O001', 'Desk Chair', 150.00, 30, 2);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('S001', 'OS License', 299.00, 1000, 4);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('B001', 'Coding Book', 45.00, 80, 5);

ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN manufactured_date DATE;
ALTER TABLE products ADD COLUMN manufacturer_country VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INT;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN membership_level VARCHAR(20) DEFAULT 'Standard';
ALTER TABLE customers ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN expected_delivery_date TIMESTAMP;
ALTER TABLE orders ADD COLUMN payment_reference VARCHAR(255);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE order_items ADD COLUMN shipping_cost NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN gift_wrap_price NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN tax_rate NUMERIC(5, 4);
ALTER TABLE order_items ADD COLUMN quality_control_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE order_items ADD COLUMN inspector_id INT;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    row_id INT,
    old_data TEXT,
    new_data TEXT,
    application_module VARCHAR(100),
    server_node VARCHAR(50)
);

CREATE TABLE supplier_contacts (
    contact_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255),
    contact_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(50),
    is_primary BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    address TEXT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);