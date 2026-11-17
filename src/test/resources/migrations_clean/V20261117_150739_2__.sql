DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    internal_notes TEXT
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    base_price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    category_id INTEGER,
    supplier_info TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE,
    delivery_notes TEXT
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    row_total NUMERIC(12, 2)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_admin;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT ON products TO app_user;
GRANT SELECT, INSERT ON orders TO app_user;
GRANT SELECT, INSERT ON order_items TO app_user;

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN state VARCHAR(100);
ALTER TABLE customers ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN country_code VARCHAR(5);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;

ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE products ADD COLUMN manufacturer_url VARCHAR(500);

ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN expected_delivery DATE;
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN session_id VARCHAR(255);

ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(50);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_products_sku ON products(sku);

INSERT INTO customers (full_name, email) VALUES ('System Admin', 'admin@example.com');
INSERT INTO products (sku, product_name, base_price) VALUES ('P-001', 'Sample Product', 10.00);