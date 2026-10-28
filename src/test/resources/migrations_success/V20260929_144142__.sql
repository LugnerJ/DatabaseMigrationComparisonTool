DROP VIEW IF EXISTS order_summary_view;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_app;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2),
    weight_kg NUMERIC(6, 2),
    is_active BOOLEAN DEFAULT TRUE,
    meta_data TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT UNIQUE NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    warehouse_location VARCHAR(100),
    last_restocked TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_zip VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipment_status VARCHAR(50) DEFAULT 'label_created',
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    shipped_at TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    row_id INT NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_data TEXT,
    new_data TEXT
);

ALTER TABLE categories ADD CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id);
ALTER TABLE products ADD CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id);
ALTER TABLE inventory ADD CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE orders ADD CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE shipments ADD CONSTRAINT fk_shipments_order FOREIGN KEY (order_id) REFERENCES orders(order_id);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_status ON customers(status);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_shipments_order_id ON shipments(order_id);
CREATE INDEX idx_shipments_tracking ON shipments(tracking_number);

INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, loyalty_points, status) VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890', '1985-05-12', 150, 'active'),
('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', '1990-08-23', 340, 'active'),
('Alice', 'Johnson', 'alice.j@example.com', '555-019-2834', '1978-11-02', 0, 'inactive'),
('Bob', 'Miller', 'bob.miller@example.com', '555-043-9821', '1995-03-15', 50, 'active'),
('Charlie', 'Brown', 'charlie.b@example.com', '555-098-7654', '2000-01-01', 1200, 'active');

INSERT INTO categories (name, description, parent_category_id) VALUES
('Electronics', 'Electronic devices and accessories', NULL),
('Computers', 'Laptops, Desktops, and Parts', 1),
('Smartphones', 'Mobile phones and smart devices', 1),
('Apparel', 'Clothing, shoes, and accessories', NULL),
('Mens Clothing', 'Shirts, pants, and jackets for men', 4),
('Womens Clothing', 'Dresses, skirts, and blouses for women', 4);

INSERT INTO products (category_id, sku, name, description, price, discount_price, weight_kg, is_active, meta_data) VALUES
(2, 'LAP-DLX-001', 'Deluxe Laptop 15 Inch', 'High performance laptop with 16GB RAM', 1299.99, 1199.99, 2.10, TRUE, 'color: silver, storage: 512GB SSD'),
(2, 'MON-HD-024', '24 Inch HD Monitor', 'Full HD LED monitor with IPS panel', 179.99, NULL, 4.50, TRUE, 'resolution: 1920x1080, refresh_rate: 75Hz'),
(3, 'PHN-S10-002', 'S10 Smartphone', 'Latest generation smartphone with triple camera', 899.99, 849.99, 0.18, TRUE, 'color: black, storage: 128GB'),
(5, 'TSH-M-001', 'Mens Classic T-Shirt', '100% cotton crewneck t-shirt', 19.99, NULL, 0.20, TRUE, 'color: blue, size: L'),
(6, 'DRS-W-005', 'Womens Summer Dress', 'Lightweight floral summer dress', 49.99, 39.99, 0.35, TRUE, 'color: yellow, size: M');

INSERT INTO inventory (product_id, quantity_in_stock, reorder_level, warehouse_location, last_restocked) VALUES
(1, 45, 10, 'Ais-1-Shelf-3', CURRENT_TIMESTAMP),
(2, 80, 15, 'Ais-2-Shelf-1', CURRENT_TIMESTAMP),
(3, 120, 20, 'Ais-1-Shelf-5', CURRENT_TIMESTAMP),
(4, 300, 50, 'Ais-4-Shelf-2', CURRENT_TIMESTAMP),
(5, 150, 30, 'Ais-4-Shelf-4', CURRENT_TIMESTAMP);

INSERT INTO orders (customer_id, order_date, total_amount, tax_amount, shipping_cost, shipping_address_line1, shipping_city, shipping_state, shipping_zip, shipping_country, order_status) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', 1249.98, 100.00, 19.99, '123 Main St', 'New York', 'NY', '10001', 'USA', 'delivered'),
(2, CURRENT_TIMESTAMP - INTERVAL '3 days', 919.98, 70.00, 0.00, '456 Oak Ave', 'Los Angeles', 'CA', '90001', 'USA', 'shipped'),
(4, CURRENT_TIMESTAMP - INTERVAL '1 days', 19.99, 1.60, 4.99, '789 Pine Rd', 'Chicago', 'IL', '60601', 'USA', 'processing');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) VALUES
(1, 1, 1, 1199.99, 100.00),
(1, 4, 1, 19.99, 0.00),
(2, 3, 1, 849.99, 50.00),
(2, 5, 1, 39.99, 10.00),
(3, 4, 1, 19.99, 0.00);

INSERT INTO shipments (order_id, carrier_name, tracking_number, shipment_status, estimated_delivery_date, actual_delivery_date, shipped_at) VALUES
(1, 'FedEx', '123456789012', 'delivered', CURRENT_DATE - 3, CURRENT_DATE - 3, CURRENT_TIMESTAMP - INTERVAL '4 days'),
(2, 'UPS', '987654321098', 'shipped', CURRENT_DATE + 2, NULL, CURRENT_TIMESTAMP - INTERVAL '2 days');

INSERT INTO audit_logs (table_name, operation_type, row_id, performed_by, previous_data, new_data) VALUES
('customers', 'INSERT', 1, 'system_migration', NULL, 'customer_id: 1, email: john.doe@example.com'),
('products', 'UPDATE', 1, 'admin', 'price: 1299.99', 'price: 1199.99');

CREATE VIEW order_summary_view AS
SELECT 
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    o.order_date,
    o.order_status,
    o.total_amount,
    COUNT(oi.order_item_id) AS total_items,
    SUM(oi.quantity) AS total_quantity_ordered,
    s.carrier_name,
    s.tracking_number,
    s.shipment_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN shipments s ON o.order_id = s.order_id
GROUP BY o.order_id, c.first_name, c.last_name, c.email, o.order_date, o.order_status, o.total_amount, s.carrier_name, s.tracking_number, s.shipment_status;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;