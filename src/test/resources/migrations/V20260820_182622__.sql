DROP USER IF EXISTS migration_admin_user;
CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_reader_user;
CREATE USER report_reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;

CREATE TABLE product_categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    category_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(30) DEFAULT 'Standard',
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    is_verified BOOLEAN DEFAULT FALSE,
    preferences TEXT
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    tracking_number VARCHAR(100),
    notes TEXT,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT NOT NULL,
    category_id INT NOT NULL,
    item_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INT NOT NULL,
    total_line_price NUMERIC(14, 2) NOT NULL,
    is_digital BOOLEAN DEFAULT FALSE,
    fulfillment_status VARCHAR(50) DEFAULT 'Unfulfilled',
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_order_items_category FOREIGN KEY (category_id) REFERENCES product_categories(category_id)
);

CREATE TABLE inventory_items (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT NOT NULL,
    item_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    stock_quantity INT DEFAULT 0,
    reorder_threshold INT DEFAULT 5,
    unit_cost NUMERIC(12, 2) NOT NULL,
    warehouse_location VARCHAR(100),
    last_restock_date TIMESTAMP WITH TIME ZONE,
    supplier_info TEXT,
    CONSTRAINT fk_inventory_category FOREIGN KEY (category_id) REFERENCES product_categories(category_id)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    execution_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    session_details TEXT
);

INSERT INTO product_categories (category_name, category_code, description, is_active)
VALUES 
('Electronics', 'ELEC-001', 'Devices, gadgets, and electronic accessories for everyday use', TRUE),
('Home and Kitchen', 'HOME-002', 'Appliances, cookware, and decorative items for residential properties', TRUE),
('Books and Stationery', 'BOOK-003', 'Literature, academic textbooks, notebooks, and writing instruments', TRUE),
('Sports and Outdoors', 'SPRT-004', 'Fitness equipment, outdoor gear, athletic apparel, and accessories', TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, is_verified, preferences)
VALUES 
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', 'Gold', 150.50, TRUE, 'Prefers email notifications, express shipping'),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', 'Standard', 0.00, FALSE, 'Prefers SMS updates'),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0103', 'Platinum', 420.00, TRUE, 'VIP customer, gift wrapping requested'),
('Diana', 'Prince', 'diana.prince@example.com', '555-0104', 'Gold', 89.99, TRUE, 'No special preferences');

INSERT INTO orders (customer_id, shipping_address, billing_address, order_status, total_amount, tax_amount, shipping_cost, discount_applied, tracking_number, notes)
VALUES 
(1, '123 Main St, Cityville, ST 12345', '123 Main St, Cityville, ST 12345', 'Delivered', 299.99, 24.00, 10.00, 15.00, 'TRK-987654321', 'Leave package at front porch'),
(2, '456 Oak Ave, Townsville, ST 67890', '456 Oak Ave, Townsville, ST 67890', 'Processing', 45.50, 3.64, 5.00, 0.00, 'TRK-123456789', 'Call upon arrival'),
(3, '789 Pine Rd, Metropolis, ST 11223', '789 Pine Rd, Metropolis, ST 11223', 'Shipped', 1250.00, 100.00, 25.00, 50.00, 'TRK-555666777', 'Handle with extreme care'),
(4, '321 Elm St, Gotham, ST 44556', '321 Elm St, Gotham, ST 44556', 'Pending', 89.99, 7.20, 8.00, 5.00, NULL, 'Urgent delivery requested');

INSERT INTO order_items (order_id, category_id, item_name, sku, unit_price, quantity, total_line_price, is_digital, fulfillment_status)
VALUES 
(1, 1, 'Wireless Noise-Canceling Headphones', 'ELEC-WNC-01', 299.99, 1, 299.99, FALSE, 'Fulfilled'),
(2, 3, 'Advanced Calculus Textbook', 'BOOK-CALC-02', 45.50, 1, 45.50, FALSE, 'Unfulfilled'),
(3, 1, 'Ultra HD Smart Television 55-inch', 'ELEC-TV-55', 1250.00, 1, 1250.00, FALSE, 'Fulfilled'),
(4, 4, 'Yoga Mat and Resistance Band Set', 'SPRT-YOGA-04', 89.99, 1, 89.99, FALSE, 'Unfulfilled');

INSERT INTO inventory_items (category_id, item_name, sku, stock_quantity, reorder_threshold, unit_cost, warehouse_location, last_restock_date, supplier_info)
VALUES 
(1, 'Wireless Noise-Canceling Headphones', 'ELEC-WNC-01', 45, 10, 180.00, 'Warehouse A - Section 3', CURRENT_TIMESTAMP, 'Global Tech Supplies Inc'),
(3, 'Advanced Calculus Textbook', 'BOOK-CALC-02', 120, 25, 22.00, 'Warehouse B - Section 1', CURRENT_TIMESTAMP, 'Academic Press LLC'),
(1, 'Ultra HD Smart Television 55-inch', 'ELEC-TV-55', 12, 5, 850.00, 'Warehouse A - Section 4', CURRENT_TIMESTAMP, 'Visionary Displays Corp'),
(4, 'Yoga Mat and Resistance Band Set', 'SPRT-YOGA-04', 75, 15, 35.00, 'Warehouse C - Section 2', CURRENT_TIMESTAMP, 'FitLife Equipment Ltd');

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by, old_values, new_values, session_details)
VALUES 
('customers', 1, 'INSERT', 'migration_admin_user', 'NONE', 'First-time registration for Alice Smith', 'Session initiated via secure CLI tool'),
('orders', 1, 'UPDATE', 'migration_admin_user', 'Status: Pending', 'Status: Delivered', 'Automated shipping notification received'),
('inventory_items', 3, 'UPDATE', 'migration_admin_user', 'Stock: 15', 'Stock: 12', 'Manual stock adjustment after inventory audit');

ALTER TABLE customers ADD COLUMN metadata TEXT;
ALTER TABLE orders ADD COLUMN internal_priority INT DEFAULT 1;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_reader_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO report_reader_user;