DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_score INTEGER DEFAULT 0,
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2)
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    supplier_name VARCHAR(200),
    warehouse_location VARCHAR(50)
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address_line_1 VARCHAR(255),
    shipping_city VARCHAR(100),
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_taxable BOOLEAN DEFAULT TRUE
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(15, 2)
);
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO application_user;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO application_user;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS alternate_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS account_status_code INTEGER;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_grams NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimension_length NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimension_width NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS dimension_height NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer_id INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS min_order_quantity INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS actual_delivery_date DATE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code CHAR(3);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_message TEXT;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS serial_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS warranty_period_months INTEGER;
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_customers_last_name ON customers(last_name);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_customers_country ON customers(country_code);
CREATE INDEX idx_products_supplier ON products(supplier_name);
CREATE INDEX idx_orders_tracking ON orders(tracking_number);
CREATE INDEX idx_order_items_serial ON order_items(serial_number);
CREATE INDEX idx_customers_active ON customers(is_active);
CREATE INDEX idx_products_discontinued ON products(is_discontinued);
CREATE INDEX idx_orders_total ON orders(total_amount);
CREATE INDEX idx_order_items_price ON order_items(unit_price_at_purchase);
CREATE INDEX idx_customers_postal ON customers(postal_code);
CREATE INDEX idx_products_warehouse ON products(warehouse_location);
CREATE INDEX idx_orders_currency ON orders(currency_code);
CREATE INDEX idx_order_items_discount ON order_items(discount_applied);
CREATE INDEX idx_customers_loyalty ON customers(loyalty_score);
CREATE INDEX idx_products_manufacturer ON products(manufacturer_id);
CREATE INDEX idx_orders_gift ON orders(gift_message);
CREATE INDEX idx_order_items_warranty ON order_items(warranty_period_months);
CREATE INDEX idx_customers_first_name ON customers(first_name);
CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_orders_shipping_city ON orders(shipping_city);
CREATE INDEX idx_order_items_tax ON order_items(tax_amount);
CREATE INDEX idx_customers_city ON customers(city);
CREATE INDEX idx_products_price ON products(unit_price);
CREATE INDEX idx_orders_taxable ON orders(is_taxable);
CREATE INDEX idx_order_items_line_total ON order_items(line_total);
CREATE INDEX idx_customers_created ON customers(created_at);
CREATE INDEX idx_products_stock ON products(stock_quantity);
CREATE INDEX idx_orders_payment ON orders(payment_method);
CREATE INDEX idx_order_items_qty ON order_items(quantity);
CREATE INDEX idx_customers_phone ON customers(phone_number);
CREATE INDEX idx_products_min_order ON products(min_order_quantity);
CREATE INDEX idx_orders_est_delivery ON orders(estimated_delivery_date);
CREATE INDEX idx_order_items_return ON order_items(return_status);
CREATE INDEX idx_customers_lang ON customers(preferred_language);
CREATE INDEX idx_products_weight ON products(weight_grams);
CREATE INDEX idx_orders_act_delivery ON orders(actual_delivery_date);
CREATE INDEX idx_order_items_id ON order_items(id);
CREATE INDEX idx_customers_id ON customers(id);
CREATE INDEX idx_products_id ON products(id);
CREATE INDEX idx_orders_id ON orders(id);
CREATE INDEX idx_customers_account_code ON customers(account_status_code);
CREATE INDEX idx_products_dim_l ON products(dimension_length);
CREATE INDEX idx_products_dim_w ON products(dimension_width);
CREATE INDEX idx_products_dim_h ON products(dimension_height);
CREATE INDEX idx_orders_ship_addr ON orders(shipping_address_line_1);
CREATE INDEX idx_customers_addr1 ON customers(address_line_1);
CREATE INDEX idx_customers_addr2 ON customers(address_line_2);
CREATE INDEX idx_customers_alt_email ON customers(alternate_email)