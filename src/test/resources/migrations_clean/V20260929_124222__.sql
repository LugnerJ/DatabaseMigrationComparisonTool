DROP VIEW IF EXISTS active_customer_orders;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP ROLE IF EXISTS migration_readonly_user;
DROP ROLE IF EXISTS migration_readwrite_user;

CREATE ROLE migration_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_profiles (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE,
    bio TEXT,
    date_of_birth DATE NOT NULL,
    loyalty_points INT NOT NULL DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT,
    FOREIGN KEY (parent_category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE products ADD COLUMN sku VARCHAR(100);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);

INSERT INTO customers (first_name, last_name, email, phone_number) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550100'),
('Jane', 'Smith', 'jane.smith@example.com', '+15550101'),
('Alice', 'Johnson', 'alice.johnson@example.com', '+15550102'),
('Bob', 'Williams', 'bob.williams@example.com', '+15550103'),
('Charlie', 'Brown', 'charlie.brown@example.com', '+15550104'),
('Diana', 'Prince', 'diana.prince@example.com', '+15550105'),
('Evan', 'Wright', 'evan.wright@example.com', '+15550106'),
('Fiona', 'Gallagher', 'fiona.gallagher@example.com', '+15550107'),
('George', 'Martin', 'george.martin@example.com', '+15550108'),
('Hannah', 'Abbott', 'hannah.abbott@example.com', '+15550109');

INSERT INTO customer_profiles (customer_id, bio, date_of_birth, loyalty_points, preferred_language) VALUES
(1, 'Tech enthusiast and early adopter of smart home gadgets.', '1985-05-12', 150, 'en'),
(2, 'Avid reader and collector of historical fiction.', '1990-09-23', 340, 'en'),
(3, 'Professional chef specializing in pastry and bakery.', '1978-02-28', 890, 'fr'),
(4, 'Fitness trainer and outdoor adventure guide.', '1993-11-05', 45, 'en'),
(5, 'Classical musician playing violin in the city symphony.', '1988-07-14', 120, 'de'),
(6, 'Curator at the local modern art museum.', '1982-04-01', 560, 'en'),
(7, 'Software architect who loves hiking and camping.', '1991-12-15', 210, 'en'),
(8, 'Freelance graphic designer and coffee lover.', '1995-08-19', 80, 'es'),
(9, 'Retired biology professor and bird watching enthusiast.', '1955-06-30', 1200, 'en'),
(10, 'High school history teacher and board game collector.', '1989-10-10', 310, 'en');

INSERT INTO categories (name, description, parent_category_id) VALUES
('Electronics', 'Devices, gadgets, and general electronic hardware.', NULL),
('Computers', 'Desktop PCs, laptops, and computer components.', 1),
('Smartphones', 'Mobile phones and related smart accessories.', 1),
('Books', 'Physical and electronic books across all genres.', NULL),
('Fiction', 'Novels, short stories, and creative narratives.', 4),
('Non-Fiction', 'Biographies, history, science, and educational books.', 4),
('Home & Kitchen', 'Appliances, cookware, and home decoration.', NULL),
('Appliances', 'Large and small electrical household appliances.', 7),
('Cookware', 'Pots, pans, knives, and kitchen utensils.', 7);

INSERT INTO products (category_id, name, description, price, stock_quantity, sku, metadata) VALUES
(2, 'ProBook Laptop 15"', 'High-performance laptop for professional developers.', 1299.99, 45, 'LAP-PB15-001', '{"processor": "Intel i7", "ram": "16GB", "storage": "512GB SSD"}'::jsonb),
(2, 'UltraWide Monitor 34"', 'Curved monitor ideal for multitasking and gaming.', 450.00, 20, 'MON-UW34-002', '{"resolution": "3440x1440", "refresh_rate": "144Hz"}'::jsonb),
(3, 'SmartPhone X12', 'Flagship smartphone with stellar triple-camera setup.', 899.99, 60, 'PHN-X12-003', '{"camera": "108MP", "battery": "5000mAh", "color": "Graphite"}'::jsonb),
(3, 'Wireless Earbuds v2', 'Active noise cancelling Bluetooth earbuds.', 129.99, 150, 'EAR-Wv2-004', '{"battery_life": "24h", "water_resistance": "IPX4"}'::jsonb),
(5, 'The Shadow of the Wind', 'A haunting gothic mystery set in post-war Barcelona.', 14.95, 300, 'BOK-SOTW-005', '{"author": "Carlos Ruiz Zafón", "pages": 487}'::jsonb),
(6, 'Sapiens: A Brief History of Humankind', 'Exploration of the history of the human species.', 18.00, 250, 'BOK-SAPI-006', '{"author": "Yuval Noah Harari", "pages": 512}'::jsonb),
(8, 'Espresso Machine Premium', '15-bar Italian pump espresso and cappuccino maker.', 249.99, 15, 'APP-ESP-007', '{"pressure": "15-bar", "water_tank": "1.5L"}'::jsonb),
(8, 'Robotic Vacuum Cleaner', 'Smart vacuum with LiDAR navigation and mapping.', 320.00, 25, 'APP-RVC-008', '{"suction": "2500Pa", "app_control": true}'::jsonb),
(9, 'Non-Stick Cookware Set', '10-piece hard-anodized aluminum kitchen set.', 159.99, 40, 'COK-NS10-009', '{"pieces": 10, "dishwasher_safe": true}'::jsonb),
(9, 'Chef Knife 8"', 'Forged high-carbon German steel kitchen knife.', 59.99, 80, 'COK-CK8-010', '{"steel": "X50CrMoV15", "handle": "Pakkawood"}'::jsonb);

INSERT INTO orders (customer_id, order_date, status, shipping_address, billing_address, total_amount, tracking_number) VALUES
(1, '2023-10-01 10:30:00+00', 'completed', '123 Tech Lane, Silicon Valley, CA', '123 Tech Lane, Silicon Valley, CA', 1429.98, 'TRK-1001-XYZ'),
(2, '2023-10-02 14:15:00+00', 'completed', '456 History Blvd, Boston, MA', '456 History Blvd, Boston, MA', 32.95, 'TRK-1002-ABC'),
(3, '2023-10-03 09:00:00+00', 'completed', '789 Gourmet Way, Paris, TX', '789 Gourmet Way, Paris, TX', 249.99, 'TRK-1003-DEF'),
(1, '2023-10-04 16:45:00+00', 'completed', '123 Tech Lane, Silicon Valley, CA', '123 Tech Lane, Silicon Valley, CA', 129.99, 'TRK-1004-GHI'),
(4, '2023-10-05 11:20:00+00', 'processing', '101 Adventure Trail, Denver, CO', '101 Adventure Trail, Denver, CO', 59.99, 'TRK-1005-JKL'),
(5, '2023-10-06 18:30:00+00', 'processing', '202 Sonata Court, Vienna, VA', '202 Sonata Court, Vienna, VA', 320.00, 'TRK-1006-MNO'),
(6, '2023-10-07 13:10:00+00', 'pending', '303 Gallery Street, New York, NY', '303 Gallery Street, New York, NY', 450.00, 'TRK-1007-PQR'),
(7, '2023-10-08 08:50:00+00', 'pending', '404 Summit Ridge, Seattle, WA', '404 Summit Ridge, Seattle, WA', 1359.98, 'TRK-1008-STU');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 1299.99, 0.00),
(1, 4, 1, 129.99, 0.00),
(2, 5, 1, 14.95, 0.00),
(2, 6, 1, 18.00, 0.00),
(3, 7, 1, 249.99, 0.00),
(4, 4, 1, 129.99, 0.00),
(5, 10, 1, 59.99, 0.00),
(6, 8, 1, 320.00, 0.00),
(7, 2, 1, 450.00, 0.00),
(8, 1, 1, 1299.99, 0.00),
(8, 10, 1, 59.99, 0.00);

CREATE VIEW active_customer_orders AS
SELECT 
    c.id AS customer_id,
    UPPER(CONCAT(c.last_name, ', ', c.first_name)) AS customer_full_name,
    c.email AS customer_email,
    p.loyalty_points,
    COUNT(DISTINCT o.id) AS total_orders_placed,
    SUM(oi.quantity) AS total_items_purchased,
    CAST(SUM(oi.quantity * oi.unit_price * (1.0 - oi.discount / 100.0)) AS NUMERIC(12, 2)) AS gross_spending,
    COALESCE(
        MAX(o.order_date), 
        '1970-01-01 00:00:00+00'::timestamp with time zone
    ) AS latest_order_timestamp,
    STRING_AGG(DISTINCT cat.name, ' | ' ORDER BY cat.name) AS preferred_categories,
    CASE 
        WHEN SUM(oi.quantity * oi.unit_price) > 1000 THEN 'VIP Gold'
        WHEN SUM(oi.quantity * oi.unit_price) BETWEEN 500 AND 1000 THEN 'VIP Silver'
        ELSE 'Standard'
    END AS customer_tier,
    EXTRACT(YEAR FROM AGE(p.date_of_birth)) AS customer_age,
    ROUND(CAST(p.loyalty_points AS NUMERIC) / (CASE WHEN COUNT(DISTINCT o.id) = 0 THEN 1 ELSE COUNT(DISTINCT o.id) END), 2) AS points_per_order_ratio
FROM 
    customers c
INNER JOIN 
    customer_profiles p ON c.id = p.customer_id
LEFT JOIN 
    orders o ON c.id = o.customer_id
LEFT JOIN 
    order_items oi ON o.id = oi.order_id
LEFT JOIN 
    products pr ON oi.product_id = pr.id
LEFT JOIN 
    categories cat ON pr.category_id = cat.id
WHERE 
    o.status IS NULL OR o.status IN ('completed', 'processing', 'pending')
GROUP BY 
    c.id, 
    c.last_name, 
    c.first_name, 
    c.email, 
    p.loyalty_points, 
    p.date_of_birth
HAVING 
    COUNT(DISTINCT o.id) > 0
ORDER BY 
    gross_spending DESC, 
    p.loyalty_points DESC;

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values) VALUES
('customers', 'INSERT', 1, NULL, '{"total_inserted": 10, "status": "completed", "activity": "initial migration migration_run_01"}'::jsonb),
('customer_profiles', 'INSERT', 1, NULL, '{"total_inserted": 10, "status": "completed", "activity": "initial migration migration_run_01"}'::jsonb),
('categories', 'INSERT', 1, NULL, '{"total_inserted": 9, "status": "completed", "activity": "initial migration migration_run_01"}'::jsonb),
('products', 'INSERT', 1, NULL, '{"total_inserted": 10, "status": "completed", "activity": "initial migration migration_run_01"}'::jsonb),
('orders', 'INSERT', 1, NULL, '{"total_inserted": 8, "status": "completed", "activity": "initial migration migration_run_01"}'::jsonb),
('order_items', 'INSERT', 1, NULL, '{"total_inserted": 11, "status": "completed", "activity": "initial migration migration_run_01"}'::jsonb);

GRANT USAGE ON SCHEMA public TO migration_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly_user;

GRANT USAGE ON SCHEMA public TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;