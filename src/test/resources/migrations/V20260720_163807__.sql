DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS supplier_profiles;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS ecommerce_app;
DROP USER IF EXISTS ecommerce_analyst;

CREATE USER ecommerce_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ecommerce_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_display_order CHECK (display_order >= 0)
);

CREATE TABLE supplier_profiles (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL UNIQUE,
    contact_name VARCHAR(100),
    contact_email VARCHAR(100),
    contact_phone VARCHAR(50),
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    registration_number VARCHAR(100),
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_email_format CHECK (contact_email LIKE '%@%')
);
commit;
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    supplier_id INTEGER REFERENCES supplier_profiles(supplier_id) ON DELETE CASCADE,
    product_sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    cost_price NUMERIC(12, 2) NOT NULL,
    retail_price NUMERIC(12, 2) NOT NULL,
    safety_stock_level INTEGER DEFAULT 10,
    current_stock_level INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_cost_price CHECK (cost_price >= 0),
    CONSTRAINT chk_retail_price CHECK (retail_price >= 0),
    CONSTRAINT chk_price_margin CHECK (retail_price >= cost_price),
    CONSTRAINT chk_safety_stock CHECK (safety_stock_level >= 0)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    last_login_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0),
    CONSTRAINT chk_status_values CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'DEACTIVATED'))
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    order_status VARCHAR(50) DEFAULT 'PENDING',
    payment_status VARCHAR(50) DEFAULT 'UNPAID',
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_cost NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    notes TEXT,
    CONSTRAINT chk_shipping_cost CHECK (shipping_cost >= 0),
    CONSTRAINT chk_tax_cost CHECK (tax_cost >= 0),
    CONSTRAINT chk_total_amount CHECK (total_amount >= 0),
    CONSTRAINT chk_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('UNPAID', 'PARTIALLY_PAID', 'PAID', 'REFUNDED'))
);
commit;
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    net_amount NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0),
    CONSTRAINT chk_discount CHECK (discount_amount >= 0),
    CONSTRAINT chk_net_amount CHECK (net_amount >= 0)
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    change_amount INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    transaction_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    recorded_by VARCHAR(100)
);

CREATE INDEX idx_products_sku ON products(product_sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_log_product ON inventory_log(product_id);
commit;
INSERT INTO categories (category_name, description, display_order) VALUES
('Electronics', 'Gadgets, devices, and electronic accessories', 1),
('Home & Kitchen', 'Appliances, furniture, and kitchenware', 2),
('Apparel', 'Clothing, footwear, and accessories', 3),
('Books', 'Physical books, e-books, and audiobooks', 4),
('Sports & Outdoors', 'Sporting goods, outdoor gear, and fitness equipment', 5);

INSERT INTO supplier_profiles (company_name, contact_name, contact_email, contact_phone, address_line1, city, state_province, postal_code, country, registration_number, is_preferred) VALUES
('Global Electronics Corp', 'Alice Smith', 'alice@globalelectronics.com', '+1-555-0199', '123 Tech Way', 'San Jose', 'CA', '95110', 'USA', 'REG-88271', TRUE),
('Home Essentials Ltd', 'Bob Johnson', 'bob@homeessentials.co.uk', '+44-20-7946-0192', '45 Baker St', 'London', 'England', 'NW1 6XE', 'UK', 'REG-11928', FALSE),
('Apparel Distributors Inc', 'Charlie Brown', 'charlie@appareldist.com', '+1-555-0143', '789 Fashion Ave', 'New York', 'NY', '10018', 'USA', 'REG-99112', TRUE);

INSERT INTO products (category_id, supplier_id, product_sku, product_name, description, cost_price, retail_price, safety_stock_level, current_stock_level) VALUES
(1, 1, 'ELEC-SMART-01', 'Smart Watch Pro v4', 'High-end smartwatch with health tracking and GPS', 120.00, 249.99, 50, 120),
(1, 1, 'ELEC-EARB-02', 'Wireless Noise-Cancelling Earbuds', 'True wireless earbuds with ANC and 30-hour battery life', 45.00, 99.99, 100, 250),
(2, 2, 'HOME-BLND-01', 'High-Speed Multi-Blender', '1200W professional blender with pre-programmed settings', 35.00, 79.99, 30, 45),
(2, 2, 'HOME-COFF-02', 'Espresso Maker Master', '15-bar Italian pump espresso machine', 90.00, 189.99, 15, 22),
(3, 3, 'APPR-JACK-01', 'All-Weather Windbreaker', 'Waterproof breathable jacket for hiking and outer use', 25.00, 59.99, 40, 85);

INSERT INTO customers (first_name, last_name, email, password_hash, phone_number, date_of_birth, loyalty_points) VALUES
('John', 'Doe', 'john.doe@example.com', '$2b$12$K3h8j8asdfuiweriuywehiurhwueiriuweriuhwer', '+1-555-0101', '1990-05-15', 120),
('Jane', 'Smith', 'jane.smith@example.com', '$2b$12$J8asdfuiweriuywehiurhwueiriuweriuhwerK3h8', '+1-555-0102', '1985-11-22', 450),
('Robert', 'Miller', 'robert.miller@example.com', '$2b$12$uiweriuywehiurhwueiriuweriuhwerK3h8j8asdf', '+1-555-0103', '1993-02-08', 50);

INSERT INTO orders (customer_id, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country, order_status, payment_status, shipping_cost, tax_cost, total_amount) VALUES
(1, '321 Elm St', 'Seattle', 'WA', '98101', 'USA', 'DELIVERED', 'PAID', 5.99, 21.00, 276.98),
(2, '654 Oak Lane', 'Austin', 'TX', '78701', 'USA', 'PROCESSING', 'PAID', 0.00, 15.20, 195.19);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, net_amount) VALUES
(1, 1, 1, 249.99, 0.00, 249.99),
(2, 2, 1, 99.99, 10.00, 89.99),
(2, 3, 1, 79.99, 0.00, 79.99);

INSERT INTO inventory_log (product_id, change_amount, reason, recorded_by) VALUES
(1, 120, 'Initial Stock Receipt', 'System Admin'),
(1, -1, 'Order #1 fulfillment', 'Warehouse Bot 1'),
(2, 250, 'Initial Stock Receipt', 'System Admin'),
(2, -1, 'Order #2 fulfillment', 'Warehouse Bot 1');

GRANT CONNECT ON DATABASE postgres TO ecommerce_app;
GRANT USAGE ON SCHEMA public TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO ecommerce_app;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO ecommerce_app;

GRANT CONNECT ON DATABASE postgres TO ecommerce_analyst;
GRANT USAGE ON SCHEMA public TO ecommerce_analyst;
GRANT SELECT ON TABLE categories TO ecommerce_analyst;
GRANT SELECT ON TABLE products TO ecommerce_analyst;
GRANT SELECT ON TABLE orders TO ecommerce_analyst;
GRANT SELECT ON TABLE order_items TO ecommerce_analyst;
GRANT SELECT ON TABLE supplier_profiles TO ecommerce_analyst;