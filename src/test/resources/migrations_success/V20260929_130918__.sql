DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS billing_agent;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS reporting_analyst;

CREATE USER billing_agent WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id UUID NOT NULL DEFAULT gen_random_uuid(),
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(200) NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uq_category_slug UNIQUE (category_slug)
);

CREATE TABLE customers (
    customer_id UUID NOT NULL DEFAULT gen_random_uuid(),
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(50),
    billing_street VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    account_balance NUMERIC(15, 4) DEFAULT 0.0000,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customer_email UNIQUE (email)
);

CREATE TABLE products (
    product_id UUID NOT NULL DEFAULT gen_random_uuid(),
    category_id UUID,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL,
    upc VARCHAR(50),
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_product_sku UNIQUE (sku),
    CONSTRAINT fk_products_categories FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id UUID NOT NULL DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL,
    order_number VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'Unpaid',
    subtotal_amount NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(15, 2) NOT NULL,
    shipping_street VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT uq_order_number UNIQUE (order_number),
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id UUID NOT NULL DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE
);

CREATE TABLE inventory_logs (
    log_id UUID NOT NULL DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL,
    quantity_change INTEGER NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    reason VARCHAR(255),
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_inventory_logs PRIMARY KEY (log_id),
    CONSTRAINT fk_inventory_logs_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE
);

CREATE TABLE shipping_details (
    shipping_id UUID NOT NULL DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipment_status VARCHAR(100) NOT NULL DEFAULT 'In Preparation',
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_shipping_details PRIMARY KEY (shipping_id),
    CONSTRAINT fk_shipping_details_orders FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE
);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN internal_tags VARCHAR(255);

INSERT INTO categories (category_name, category_slug, description) VALUES
('Electronics', 'electronics', 'Devices, gadgets, and general consumer electronics including laptops, phones, and smart home appliances'),
('Books & Literature', 'books-literature', 'Physical and electronic books covering fiction, non-fiction, academia, and professional guides'),
('Home & Kitchen', 'home-kitchen', 'Furniture, cookware, decorative items, and essential utensils for home improvement and culinary activities'),
('Apparel & Fashion', 'apparel-fashion', 'High-quality clothing, footwear, and stylish accessories for all seasons and age groups'),
('Sports & Outdoors', 'sports-outdoors', 'Athletic gear, camping equipment, outdoor clothing, and fitness accessories for active lifestyles');

INSERT INTO customers (email, first_name, last_name, phone_number, billing_street, billing_city, billing_state, billing_postal_code, billing_country, account_balance, is_verified) VALUES
('john.doe@example.com', 'John', 'Doe', '+1-555-0100', '123 Maple Street', 'Springfield', 'IL', '62701', 'USA', 150.50, TRUE),
('jane.smith@example.com', 'Jane', 'Smith', '+1-555-0101', '456 Oak Avenue', 'Metropolis', 'NY', '10001', 'USA', 0.00, TRUE),
('bob.johnson@example.com', 'Bob', 'Johnson', '+1-555-0102', '789 Pine Lane', 'Gotham', 'NJ', '07001', 'USA', 12.75, FALSE),
('alice.williams@example.com', 'Alice', 'Williams', '+1-555-0103', '321 Birch Blvd', 'Star City', 'CA', '90210', 'USA', 500.00, TRUE),
('charlie.brown@example.com', 'Charlie', 'Brown', '+1-555-0104', '654 Elm Court', 'Peanuts', 'MN', '55101', 'USA', 0.00, FALSE);

INSERT INTO products (category_id, product_name, sku, upc, description, price, cost_price, quantity_in_stock, reorder_level, weight_kg)
SELECT category_id, 'Super Retina Smartphone 128GB', 'ELEC-PH-09283', '190198029311', 'High-end smartphone with OLED display, 128GB storage, and advanced triple-camera system.', 999.99, 450.00, 75, 15, 0.189
FROM categories WHERE category_slug = 'electronics';

INSERT INTO products (category_id, product_name, sku, upc, description, price, cost_price, quantity_in_stock, reorder_level, weight_kg)
SELECT category_id, 'Noise-Cancelling Wireless Headphones', 'ELEC-HP-38291', '190198058291', 'Over-ear wireless headphones with active noise cancellation and 30-hour battery life.', 299.99, 120.00, 120, 20, 0.250
FROM categories WHERE category_slug = 'electronics';

INSERT INTO products (category_id, product_name, sku, upc, description, price, cost_price, quantity_in_stock, reorder_level, weight_kg)
SELECT category_id, 'Introduction to PostgreSQL Administration', 'BOOK-DB-00192', '9781119283921', 'A comprehensive guide to managing, scaling, and optimizing PostgreSQL database instances.', 59.99, 25.00, 50, 5, 0.850
FROM categories WHERE category_slug = 'books-literature';

INSERT INTO products (category_id, product_name, sku, upc, description, price, cost_price, quantity_in_stock, reorder_level, weight_kg)
SELECT category_id, 'Chef Master Cast Iron Skillet 12-inch', 'KITC-SK-00382', '073129381023', 'Pre-seasoned heavy-duty cast iron skillet perfect for searing, baking, and grilling.', 45.50, 18.00, 40, 8, 3.200
FROM categories WHERE category_slug = 'home-kitchen';

INSERT INTO products (category_id, product_name, sku, upc, description, price, cost_price, quantity_in_stock, reorder_level, weight_kg)
SELECT category_id, 'Thermal Waterproof Hiking Jacket', 'APPA-JK-88219', '883928102931', 'All-weather thermal insulated jacket designed for extreme cold and high-altitude hiking.', 189.99, 75.00, 30, 10, 1.100
FROM categories WHERE category_slug = 'apparel-fashion';

INSERT INTO orders (customer_id, order_number, order_status, payment_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_street, shipping_city, shipping_state, shipping_postal_code, shipping_country)
SELECT customer_id, 'ORD-2023-00001', 'Completed', 'Paid', 1299.98, 104.00, 15.00, 1418.98, billing_street, billing_city, billing_state, billing_postal_code, billing_country
FROM customers WHERE email = 'john.doe@example.com';

INSERT INTO orders (customer_id, order_number, order_status, payment_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_street, shipping_city, shipping_state, shipping_postal_code, shipping_country)
SELECT customer_id, 'ORD-2023-00002', 'Processing', 'Paid', 105.49, 8.44, 5.00, 118.93, billing_street, billing_city, billing_state, billing_postal_code, billing_country
FROM customers WHERE email = 'alice.williams@example.com';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT o.order_id, p.product_id, 1, p.price, 0.00, (1 * p.price)
FROM orders o, products p
WHERE o.order_number = 'ORD-2023-00001' AND p.sku = 'ELEC-PH-09283';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT o.order_id, p.product_id, 1, p.price, 0.00, (1 * p.price)
FROM orders o, products p
WHERE o.order_number = 'ORD-2023-00001' AND p.sku = 'ELEC-HP-38291';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT o.order_id, p.product_id, 1, p.price, 0.00, (1 * p.price)
FROM orders o, products p
WHERE o.order_number = 'ORD-2023-00002' AND p.sku = 'BOOK-DB-00192';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT o.order_id, p.product_id, 1, p.price, 0.00, (1 * p.price)
FROM orders o, products p
WHERE o.order_number = 'ORD-2023-00002' AND p.sku = 'KITC-SK-00382';

INSERT INTO inventory_logs (product_id, quantity_change, transaction_type, reason)
SELECT product_id, 100, 'RESTOCK', 'Initial supply delivery'
FROM products WHERE sku = 'ELEC-PH-09283';

INSERT INTO inventory_logs (product_id, quantity_change, transaction_type, reason)
SELECT product_id, -1, 'SALE', 'Order ORD-2023-00001 placement'
FROM products WHERE sku = 'ELEC-PH-09283';

INSERT INTO inventory_logs (product_id, quantity_change, transaction_type, reason)
SELECT product_id, 150, 'RESTOCK', 'Initial supply delivery'
FROM products WHERE sku = 'ELEC-HP-38291';

INSERT INTO inventory_logs (product_id, quantity_change, transaction_type, reason)
SELECT product_id, -1, 'SALE', 'Order ORD-2023-00001 placement'
FROM products WHERE sku = 'ELEC-HP-38291';

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, shipment_status, estimated_delivery, actual_delivery)
SELECT order_id, 'FedEx Express', 'FX-928301823901-US', 'Delivered', CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '1 day 4 hours'
FROM orders WHERE order_number = 'ORD-2023-00001';

INSERT INTO shipping_details (order_id, carrier_name, tracking_number, shipment_status, estimated_delivery)
SELECT order_id, 'UPS Ground', '1Z9A823F0392810293', 'In Transit', CURRENT_TIMESTAMP + INTERVAL '5 days'
FROM orders WHERE order_number = 'ORD-2023-00002';

GRANT SELECT, INSERT, UPDATE ON orders TO billing_agent;
GRANT SELECT, INSERT, UPDATE ON order_items TO billing_agent;
GRANT SELECT, INSERT, UPDATE ON shipping_details TO billing_agent;
GRANT SELECT ON customers TO billing_agent;
GRANT SELECT ON products TO billing_agent;

GRANT SELECT, UPDATE ON products TO inventory_manager;
GRANT SELECT, INSERT ON inventory_logs TO inventory_manager;
GRANT SELECT ON categories TO inventory_manager;

GRANT SELECT ON categories TO reporting_analyst;
GRANT SELECT ON customers TO reporting_analyst;
GRANT SELECT ON products TO reporting_analyst;
GRANT SELECT ON orders TO reporting_analyst;
GRANT SELECT ON order_items TO reporting_analyst;
GRANT SELECT ON inventory_logs TO reporting_analyst;
GRANT SELECT ON shipping_details TO reporting_analyst;