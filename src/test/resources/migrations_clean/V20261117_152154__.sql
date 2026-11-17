DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50),
    metadata_info TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    account_status VARCHAR(50) DEFAULT 'active',
    preferences TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    weight DECIMAL(8, 2),
    dimensions VARCHAR(100),
    manufacturer VARCHAR(255),
    supplier_email VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE,
    min_stock_level INTEGER DEFAULT 5,
    reorder_point INTEGER DEFAULT 10
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount DECIMAL(14, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    transaction_id VARCHAR(255),
    currency VARCHAR(3) DEFAULT 'USD',
    tax_amount DECIMAL(12, 2) DEFAULT 0.00,
    shipping_cost DECIMAL(12, 2) DEFAULT 0.00,
    discount_code VARCHAR(50),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    line_total DECIMAL(14, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    discount_applied DECIMAL(10, 2) DEFAULT 0.00,
    tax_applied DECIMAL(10, 2) DEFAULT 0.00,
    is_returned BOOLEAN DEFAULT FALSE,
    return_date TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_state TEXT,
    new_state TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE categories ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 0;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS membership_level VARCHAR(50) DEFAULT 'bronze';
ALTER TABLE products ADD COLUMN IF NOT EXISTS product_image_url TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS warranty_period_months INTEGER DEFAULT 12;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_message TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS replacement_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20) DEFAULT 'info';
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS application_version VARCHAR(20) DEFAULT '1.0.0';

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_products_sku ON products(sku);

COMMENT ON TABLE customers IS 'Stores client information';
COMMENT ON TABLE products IS 'Inventory list';
COMMENT ON TABLE orders IS 'Primary transactions table';

INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Print and digital media');
INSERT INTO categories (name, description) VALUES ('Home', 'Furniture and decor');

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('ELEC-001', 'Laptop', 999.99, 50, 1);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('BOOK-001', 'Postgres Guide', 45.00, 200, 2);