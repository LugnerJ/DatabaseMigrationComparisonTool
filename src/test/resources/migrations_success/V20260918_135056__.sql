DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    loyalty_points INT DEFAULT 0
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    supplier_name VARCHAR(255),
    warehouse_location VARCHAR(100),
    min_stock_level INT DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    warranty_months INT,
    weight_kg NUMERIC(8, 3)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    shipping_address VARCHAR(255),
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    estimated_delivery DATE,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    price_at_purchase NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN manufacture_date DATE;
ALTER TABLE orders ADD COLUMN modified_by VARCHAR(50);
ALTER TABLE orders ADD COLUMN priority_level INT DEFAULT 1;

INSERT INTO categories VALUES (1, 'Electronics', 'Gadgets and devices', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 'ELEC-001');
INSERT INTO categories VALUES (2, 'Books', 'Hardcover and softcover', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 'BOOK-002');
INSERT INTO products VALUES (101, 1, 'SKU-001', 'Laptop', 1200.00, 50, 'TechCorp', 'A1', 5, FALSE, 24, 2.500, 'BrandA', '2023-01-01');
INSERT INTO products VALUES (102, 1, 'SKU-002', 'Smartphone', 800.00, 100, 'MobileInc', 'A2', 10, FALSE, 12, 0.200, 'BrandB', '2023-02-01');
INSERT INTO customers VALUES (1, 'John', 'Doe', 'john.doe@example.com', '555-0101', '123 Main St', NULL, 'New York', '10001', 'USA', '2023-01-10', NULL, 0, NULL, NULL);
INSERT INTO orders VALUES (1001, 1, CURRENT_TIMESTAMP, 'PENDING', '123 Main St', 2000.00, 'Credit Card', 'TRK123', '2023-12-01', 'Please deliver fast', 'admin', 2);
INSERT INTO order_items VALUES (1, 1001, 101, 1, 1200.00, 0.00, 0.08, 1296.00);
INSERT INTO order_items VALUES (2, 1001, 102, 1, 800.00, 50.00, 0.08, 810.00);

-- Extended metadata tracking
ALTER TABLE products ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE products ADD COLUMN audit_performed_by VARCHAR(100);
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;

-- Cleanup legacy references
ALTER TABLE customers ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

-- End of migration script
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;