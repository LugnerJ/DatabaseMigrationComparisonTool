DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_grams INT,
    dimensions VARCHAR(50),
    is_taxable BOOLEAN DEFAULT TRUE,
    min_stock_level INT DEFAULT 5,
    last_restock_date DATE,
    notes TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INT DEFAULT 0,
    is_subscribed BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount DECIMAL(15, 2) DEFAULT 0.00,
    tax_amount DECIMAL(15, 2) DEFAULT 0.00,
    shipping_fee DECIMAL(10, 2) DEFAULT 0.00,
    discount_amount DECIMAL(10, 2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    expected_delivery_date DATE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    line_total DECIMAL(15, 2) NOT NULL,
    discount_applied DECIMAL(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INT,
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT INSERT ON audit_logs TO application_user;

GRANT SELECT ON categories TO auditor_user;
GRANT SELECT ON products TO auditor_user;
GRANT SELECT ON customers TO auditor_user;
GRANT SELECT ON orders TO auditor_user;
GRANT SELECT ON order_items TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

INSERT INTO categories (name, description) VALUES ('Electronics', 'All electronic devices'), ('Home Decor', 'Items for home'), ('Books', 'Educational and entertainment'), ('Toys', 'Games for children'), ('Clothing', 'Apparel and accessories');

INSERT INTO products (sku, name, price, stock_quantity) VALUES ('ELEC-001', 'Smartphone', 699.99, 50), ('ELEC-002', 'Laptop', 1200.00, 20), ('HOME-001', 'Lamp', 25.50, 100), ('BOOK-001', 'Programming Guide', 45.00, 200), ('TOYS-001', 'Building Blocks', 30.00, 75);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com'), ('Jane', 'Smith', 'jane.smith@example.com'), ('Alice', 'Brown', 'alice.brown@example.com');

INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'SHIPPED', 725.49), (2, 'PENDING', 1200.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 699.99, 699.99), (1, 3, 1, 25.50, 25.50), (2, 2, 1, 1200.00, 1200.00);

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, details) VALUES ('INSERT', 'customers', 1, 'admin', 'Created new customer');

ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE orders ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN warranty_period_months INT;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);