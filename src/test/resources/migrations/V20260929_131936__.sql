DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS supplier_contacts;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS sales_analyst;
DROP USER IF EXISTS api_read_only;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    street_address VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'United States',
    loyalty_points INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    cost_price NUMERIC(12, 4) NOT NULL,
    retail_price NUMERIC(12, 4) NOT NULL,
    stock_quantity INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    shipping_method VARCHAR(100),
    shipping_fee NUMERIC(12, 4) DEFAULT 0.0000,
    sales_tax_rate NUMERIC(6, 4) DEFAULT 0.0500,
    payment_status VARCHAR(50) DEFAULT 'Pending',
    order_status VARCHAR(50) DEFAULT 'New'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INT NOT NULL,
    reason_code VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE supplier_contacts (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_log_product ON inventory_log(product_id);

CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO inventory_manager;
GRANT USAGE ON SCHEMA public TO sales_analyst;
GRANT USAGE ON SCHEMA public TO api_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products, categories, inventory_log, supplier_contacts TO inventory_manager;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq, categories_category_id_seq, inventory_log_log_id_seq, supplier_contacts_supplier_id_seq TO inventory_manager;

GRANT SELECT ON TABLE customers, orders, order_items, products, categories TO sales_analyst;

GRANT SELECT ON TABLE products, categories TO api_read_only;

INSERT INTO customers (first_name, last_name, email, phone_number, street_address, city, state_province, postal_code, country, loyalty_points) 
VALUES 
('Alexander', 'Hamilton', 'alexander.hamilton@' || 'historymail.org', '123-456-7890', '57 Wall Street', 'New York', 'NY', '10005', 'United States', (100 * 5) + 25),
('Elizabeth', 'Schuyler', 'elizabeth.schuyler@' || 'historymail.org', '123-456-7891', 'Albany Mansion Rd', 'Albany', 'NY', '12203', 'United States', (250 * 4) + 150),
('Marquis', 'Lafayette', 'marquis.lafayette@' || 'frenchrevolution.fr', '331-2345-6789', 'Rue de Rivoli 12', 'Paris', 'Ile-de-France', '75001', 'France', (1000 * 2) - 350),
('Aaron', 'Burr', 'aaron.burr@' || 'senatemail.gov', '123-456-7892', 'Richmond Hill', 'New York', 'NY', '10014', 'United States', (10 * 5) + 0),
('Angelica', 'Schuyler', 'angelica.schuyler@' || 'historymail.org', '123-456-7893', 'Park Lane 14', 'London', 'Greater London', 'W1K 7AA', 'United Kingdom', (500 * 3) + 75);

INSERT INTO categories (category_name, description, display_order) 
VALUES 
('Consumer Electronics', 'High-end consumer electronic devices including smart communication modules, calculation units, and accessories', 10 + 1),
('Office Stationery', 'Professional writing utilities, organizers, paper supplies, and manual record-keeping instruments', 20 + 2),
('Home Appliances', 'Domestic utilities, cooking assistants, environmental controllers, and automated cleaning machinery', 30 + 3),
('Sports & Outdoors', 'Physical training equipment, hiking gear, weather-resistant apparel, and navigation tools', 40 + 4),
('Books & Media', 'Printed historical records, educational guides, classical literature collections, and digital medium copies', 50 + 5);

INSERT INTO products (category_id, sku, product_name, product_description, cost_price, retail_price, stock_quantity, reorder_level, weight_kg)
VALUES 
(1, 'ELEC-SMART-001', 'Quantum X1 Phone', 'A powerful personal computer pocket device with high refresh rate screen and advanced neural processor unit', 350.0000, 350.0000 * 2.28, 150, 20, 0.185),
(1, 'ELEC-LAP-002', 'Vapor Air Pro Laptop', 'Ultra thin aluminum chassis computer featuring silent passive cooling and high efficiency battery cell', 720.0000, 720.0000 * 1.95, 45, 10, 1.250),
(2, 'STAT-PEN-003', 'Fountain Pen Classic', 'Elegant brass fountain pen with hand-crafted 14k gold-plated fine nib and heavy balanced body feel', 25.5000, 25.5000 * 3.10, 300, 50, 0.045),
(2, 'STAT-NOT-004', 'Leatherbound Journal', 'Acid-free thick dotted pages bound in genuine top-grain cowhide leather cover with elastic closure band', 8.2000, 8.2000 * 2.98, 180, 30, 0.350),
(3, 'APPL-BREW-005', 'Barista Elite Coffee Maker', 'Italian pump-driven espresso machine with automated milk frother and integrated conical burr grinder', 180.0000, 180.0000 * 2.49, 25, 5, 6.800),
(4, 'SPRT-BAG-006', 'Summit Trail Backpack', 'Rugged 65-liter internal frame backpack made with waterproof ripstop nylon and multi-point weight distribution', 45.0000, 45.0000 * 2.15, 80, 15, 1.890);

INSERT INTO orders (customer_id, order_date, required_date, shipped_date, shipping_method, shipping_fee, sales_tax_rate, payment_status, order_status)
VALUES 
(1, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '6 days', 'Expedited Air Shipping', 15.0000 + (5.0000 * 0.5), 0.0825, 'Paid', 'Delivered'),
(2, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '3 days', 'Standard Ground Transport', 5.0000 * 1.20, 0.0825, 'Paid', 'Shipped'),
(3, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', NULL, 'International Carrier Express', 45.0000 + 10.5000, 0.0000, 'Authorized', 'Processing'),
(4, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '6 days', NULL, 'Standard Ground Transport', 5.0000 * 1.00, 0.0825, 'Pending', 'New');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount)
VALUES 
(1, 1, 2, (350.0000 * 2.28), 50.0000),
(1, 4, 1, (8.2000 * 2.98), 0.0000),
(2, 2, 1, (720.0000 * 1.95), 100.0000),
(2, 3, 3, (25.5000 * 3.10), 5.5000),
(3, 5, 1, (180.0000 * 2.49), 0.0000),
(3, 6, 2, (45.0000 * 2.15), 10.0000),
(4, 4, 5, (8.2000 * 2.98), 0.0000);

INSERT INTO inventory_log (product_id, transaction_type, quantity_changed, reason_code)
VALUES 
(1, 'Initial Import', 200, 'Bulk Stocking ingestion from primary overseas manufacturing facilities'),
(1, 'Customer Sale', -2, 'E-Commerce storefront order system checkout transaction reference #1'),
(2, 'Initial Import', 50, 'Bulk Stocking ingestion from primary overseas manufacturing facilities'),
(2, 'Customer Sale', -1, 'E-Commerce storefront order system checkout transaction reference #2'),
(3, 'Initial Import', 350, 'Local supplier shipment receipt confirmation code STAT-9988'),
(3, 'Customer Sale', -3, 'E-Commerce storefront order system checkout transaction reference #2'),
(4, 'Initial Import', 200, 'Local supplier shipment receipt confirmation code STAT-9988'),
(4, 'Customer Sale', -1, 'E-Commerce storefront order system checkout transaction reference #1'),
(4, 'Customer Sale', -5, 'E-Commerce storefront order system checkout transaction reference #4');

INSERT INTO supplier_contacts (supplier_name, contact_name, contact_email, contact_phone, address_line_1, city, country)
VALUES 
('Apex Global Electronics Ltd', 'Marcus Vance', 'marcus.vance@' || 'apexglobal.com', '+1-555-987-6543', '100 Silicon Boulevard Suite 400', 'San Jose', 'United States'),
('Legacy Fine Stationery Corp', 'Helena Rostova', 'helena@' || 'legacystationery.com', '+44-20-7946-0958', '88 Quill Road', 'London', 'United Kingdom'),
('Terra Firma Outdoor Gear Co', 'Douglas Muir', 'douglas@' || 'terrafirmagear.com', '+1-800-456-7890', '500 Mountain Trail Way', 'Denver', 'United States');