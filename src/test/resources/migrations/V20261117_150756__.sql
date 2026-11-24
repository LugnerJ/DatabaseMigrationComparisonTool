DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS regions;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS suppliers;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS reporting_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150),
    phone VARCHAR(50),
    email VARCHAR(255),
    region_id INTEGER REFERENCES regions(region_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    category_id INTEGER REFERENCES categories(category_id),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER UNIQUE REFERENCES products(product_id),
    stock_level INTEGER NOT NULL DEFAULT 0,
    warehouse_location VARCHAR(100),
    last_restock_date TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase NUMERIC(12, 2) NOT NULL
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(255),
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE regions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_sessions TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;

GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE regions TO reporting_user;
GRANT SELECT ON TABLE suppliers TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE inventory TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;

ALTER TABLE products ADD COLUMN discount_percent INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE categories ADD COLUMN legacy_code VARCHAR(10);
ALTER TABLE regions ADD COLUMN timezone VARCHAR(50);
ALTER TABLE suppliers ADD COLUMN fax VARCHAR(50);
ALTER TABLE inventory ADD COLUMN min_threshold INTEGER DEFAULT 10;
ALTER TABLE user_sessions ADD COLUMN device_info TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);

INSERT INTO categories (category_name, description) VALUES ('Electronics', 'All electronic devices'), ('Books', 'Hardcover and softcover books'), ('Home', 'Furniture and decor'), ('Clothing', 'Men and women apparel'), ('Toys', 'Games and toys for children');
INSERT INTO regions (region_name, country_code) VALUES ('North America', 'US'), ('Europe', 'UK'), ('Asia', 'JP'), ('South America', 'BR');
INSERT INTO suppliers (company_name, region_id) VALUES ('Global Tech', 1), ('Paper Books Co', 2), ('Home Comforts', 1), ('Style Inc', 3);
INSERT INTO products (product_name, sku, unit_price, category_id) VALUES ('Laptop', 'LAP-001', 999.99, 1), ('Novel', 'BK-001', 19.99, 2), ('Desk Lamp', 'HM-001', 45.00, 3);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com'), ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO orders (customer_id, total_amount) VALUES (1, 1019.98), (2, 45.00);
INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES (1, 1, 1, 999.99), (1, 2, 1, 19.99), (2, 3, 1, 45.00);
INSERT INTO inventory (product_id, stock_level) VALUES (1, 50), (2, 200), (3, 75);
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO user_sessions (user_identifier, ip_address) VALUES ('user_1', '127.0.0.1');