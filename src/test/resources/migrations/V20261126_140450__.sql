DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50),
    metadata_info TEXT,
    owner_dept TEXT,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER,
    sku TEXT UNIQUE NOT NULL,
    name TEXT NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    manufacturer TEXT,
    warranty_period_days INTEGER,
    is_taxable BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(8, 3),
    dimensions_cm TEXT,
    reorder_level INTEGER DEFAULT 10,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    phone_number TEXT,
    address_street TEXT,
    address_city TEXT,
    address_zip TEXT,
    country_code CHAR(2),
    account_status TEXT DEFAULT 'active',
    last_login TIMESTAMP,
    registration_date DATE DEFAULT CURRENT_DATE,
    preferred_language TEXT DEFAULT 'en',
    marketing_opt_in BOOLEAN DEFAULT FALSE,
    credit_limit NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    status TEXT DEFAULT 'pending',
    shipping_address TEXT,
    tracking_number TEXT,
    payment_method TEXT,
    currency CHAR(3) DEFAULT 'USD',
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_code TEXT,
    expected_delivery_date DATE,
    internal_notes TEXT,
    is_gift BOOLEAN DEFAULT FALSE,
    gift_message TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_line_price NUMERIC(12, 2),
    tax_rate_applied NUMERIC(5, 2),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    return_status TEXT,
    batch_number TEXT,
    warranty_start_date DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO categories (name, description, internal_code, priority_level) VALUES ('Electronics', 'Electronic devices', 'CAT-001', 1);
INSERT INTO categories (name, description, internal_code, priority_level) VALUES ('Books', 'Print and digital media', 'CAT-002', 2);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('SKU-100', 'Laptop', 1200.00, 50, 1);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('SKU-101', 'Mouse', 25.50, 200, 1);
INSERT INTO products (sku, name, price, stock_quantity, category_id) VALUES ('SKU-200', 'Novel', 15.00, 500, 2);
INSERT INTO customers (first_name, last_name, email, country_code) VALUES ('John', 'Doe', 'john.doe@example.com', 'US');
INSERT INTO customers (first_name, last_name, email, country_code) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'UK');
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.50, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.50);

ALTER TABLE products ADD COLUMN brand_name TEXT;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN cancellation_reason TEXT;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE categories ADD COLUMN display_color VARCHAR(7);

INSERT INTO categories (name, description, internal_code, priority_level) VALUES ('Office', 'Office supplies', 'CAT-003', 3);
INSERT INTO products (sku, name, price, stock_quantity, category_id, brand_name) VALUES ('SKU-300', 'Pen', 1.50, 1000, 3, 'Generic');
INSERT INTO orders (customer_id, total_amount, status, cancellation_reason) VALUES (2, 0.00, 'cancelled', 'User changed mind');
INSERT INTO customers (first_name, last_name, email, country_code, birth_date) VALUES ('Alice', 'Brown', 'alice.b@example.com', 'CA', '1990-05-15');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, return_status) VALUES (2, 3, 5, 1.50, 'returned');

ALTER TABLE products ADD COLUMN warehouse_location TEXT;
ALTER TABLE orders ADD COLUMN express_shipping BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN middle_name TEXT;
ALTER TABLE categories ADD COLUMN icon_url TEXT;
ALTER TABLE order_items ADD COLUMN promo_code TEXT;

INSERT INTO categories (name, description, internal_code, priority_level, display_color) VALUES ('Toys', 'Games and toys', 'CAT-004', 4, '#FF0000');
INSERT INTO products (sku, name, price, stock_quantity, category_id, brand_name, warehouse_location) VALUES ('SKU-400', 'Lego Set', 50.00, 100, 4, 'Lego', 'A1');
INSERT INTO orders (customer_id, total_amount, status, express_shipping) VALUES (1, 50.00, 'pending', TRUE);
INSERT INTO customers (first_name, last_name, middle_name, email, country_code) VALUES ('Bob', 'White', 'J.', 'bob.w@example.com', 'US');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, promo_code) VALUES (3, 4, 1, 50.00, 'SAVE10');

ALTER TABLE products ADD COLUMN environmental_impact TEXT;
ALTER TABLE orders ADD COLUMN payment_transaction_id TEXT;
ALTER TABLE customers ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE categories ADD COLUMN parent_category_id INTEGER;
ALTER TABLE order_items ADD COLUMN inspector_id INTEGER;

INSERT INTO categories (name, description, internal_code, priority_level, display_color, icon_url) VALUES ('Music', 'Instruments and gear', 'CAT-005', 5, '#00FF00', 'http://cdn.com/icon.png');
INSERT INTO products (sku, name, price, stock_quantity, category_id, brand_name, environmental_impact) VALUES ('SKU-500', 'Guitar', 300.00, 20, 5, 'Fender', 'Low');
INSERT INTO orders (customer_id, total_amount, status, payment_transaction_id) VALUES (2, 300.00, 'pending', 'TXN-999');
INSERT INTO customers (first_name, last_name, email, country_code, emergency_contact_name) VALUES ('Charlie', 'Green', 'charlie.g@example.com', 'DE', 'Mary Green');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, inspector_id) VALUES (4, 5, 1, 300.00, 101);

ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN fulfillment_center_id INTEGER;
ALTER TABLE customers ADD COLUMN mailing_list_subscribed BOOLEAN DEFAULT TRUE;
ALTER TABLE categories ADD COLUMN last_audit_date DATE;
ALTER TABLE order_items ADD COLUMN packaging_type TEXT;

INSERT INTO categories (name, description, internal_code, priority_level, display_color, icon_url, last_audit_date) VALUES ('Home', 'Home decor', 'CAT-006', 6, '#0000FF', 'http://cdn.com/home.png', '2023-10-01');
INSERT INTO products (sku, name, price, stock_quantity, category_id, brand_name, is_discontinued) VALUES ('SKU-600', 'Lamp', 45.00, 80, 6, 'Philips', FALSE);
INSERT INTO orders (customer_id, total_amount, status, fulfillment_center_id) VALUES (1, 45.00, 'shipped', 7);
INSERT INTO customers (first_name, last_name, email, country_code, mailing_list_subscribed) VALUES ('Diana', 'Blue', 'diana.blue@example.com', 'FR', TRUE);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, packaging_type) VALUES (5, 6, 1, 45.00, 'Cardboard');

ALTER TABLE products ADD COLUMN manufacturer_warranty_contact TEXT;
ALTER TABLE orders ADD COLUMN gift_wrap_price NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN portal_access_code TEXT;
ALTER TABLE categories ADD COLUMN is_visible_on_homepage BOOLEAN DEFAULT TRUE;
ALTER TABLE order_items ADD COLUMN delivery_instructions TEXT;

INSERT INTO categories (name, description, internal_code, priority_level, is_visible_on_homepage) VALUES ('Clothing', 'Apparel', 'CAT-007', 7, TRUE);
INSERT INTO products (sku, name, price, stock_quantity, category_id, manufacturer_warranty_contact) VALUES ('SKU-700', 'Shirt', 20.00, 150, 7, 'support@clothing.com');
INSERT INTO orders (customer_id, total_amount, status, gift_wrap_price) VALUES (2, 25.00, 'pending', 5.00);
INSERT INTO customers (first_name, last_name, email, country_code, portal_access_code) VALUES ('Eve', 'Black', 'eve.black@example.com', 'IT', 'ABC-123');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, delivery_instructions) VALUES (6, 7, 1, 20.00, 'Leave at door');