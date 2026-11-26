DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS application_user;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INTEGER DEFAULT 0,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_available BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    manufacturer VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_method VARCHAR(100),
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE,
    notes TEXT,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percent NUMERIC(5, 2) DEFAULT 0.00,
    subtotal NUMERIC(12, 2) GENERATED ALWAYS AS ((quantity * unit_price) * (1 - (discount_percent / 100))) STORED
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;

INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (product_id, product_name, sku, price, stock_quantity) VALUES (101, 'Widget A', 'WIDG-001', 19.99, 100);
INSERT INTO products (product_id, product_name, sku, price, stock_quantity) VALUES (102, 'Gadget B', 'GADG-002', 49.99, 50);
INSERT INTO orders (order_id, customer_id, status, total_amount) VALUES (1001, 1, 'COMPLETED', 69.98);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (1, 1001, 101, 1, 19.99);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (2, 1001, 102, 1, 49.99);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN warehouse_id INTEGER;
ALTER TABLE order_items ADD COLUMN return_reason VARCHAR(255);
ALTER TABLE order_items ADD COLUMN is_returned BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE products ALTER COLUMN product_name SET DATA TYPE VARCHAR(250);
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'PENDING';
ALTER TABLE customers ADD COLUMN external_id UUID;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN currency_code CHAR(3);
ALTER TABLE order_items ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN hazardous_material BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE order_items ADD COLUMN original_item_id INTEGER;
ALTER TABLE customers ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE products ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE orders ADD COLUMN fulfillment_center VARCHAR(50);
ALTER TABLE order_items ADD COLUMN quality_score INTEGER;
ALTER TABLE customers ADD COLUMN language_code VARCHAR(10);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN internal_comments TEXT;
ALTER TABLE order_items ADD COLUMN packaging_type VARCHAR(50);
ALTER TABLE customers ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE products ADD COLUMN material_composition VARCHAR(255);
ALTER TABLE orders ADD COLUMN payment_gateway_id VARCHAR(50);
ALTER TABLE order_items ADD COLUMN insurance_included BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20);
ALTER TABLE products ADD COLUMN storage_temperature_celsius NUMERIC(5, 2);
ALTER TABLE orders ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN serial_number VARCHAR(100);