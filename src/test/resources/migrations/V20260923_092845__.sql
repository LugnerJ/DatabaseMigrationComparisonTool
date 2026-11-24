DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS warehouse_stock;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS audit_logs;

DROP ROLE IF EXISTS inventory_manager;
DROP ROLE IF EXISTS sales_analyst;
DROP ROLE IF EXISTS billing_agent;

CREATE ROLE inventory_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE billing_agent WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    product_sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_verified BOOLEAN DEFAULT FALSE,
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL UNIQUE,
    location_address TEXT NOT NULL,
    contact_phone VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse_stock (
    stock_id SERIAL PRIMARY KEY,
    warehouse_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    bin_location VARCHAR(50),
    last_counted_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products
ADD CONSTRAINT fk_products_categories
FOREIGN KEY (category_id)
REFERENCES categories(category_id);

ALTER TABLE orders
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_orders
FOREIGN KEY (order_id)
REFERENCES orders(order_id);

ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_products
FOREIGN KEY (product_id)
REFERENCES products(product_id);

ALTER TABLE warehouse_stock
ADD CONSTRAINT fk_stock_warehouses
FOREIGN KEY (warehouse_id)
REFERENCES warehouses(warehouse_id);

ALTER TABLE warehouse_stock
ADD CONSTRAINT fk_stock_products
FOREIGN KEY (product_id)
REFERENCES products(product_id);

ALTER TABLE warehouse_stock
ADD CONSTRAINT uq_warehouse_product
UNIQUE (warehouse_id, product_id);

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Gadgets, devices, and standard electronic components including microcontrollers, development boards, and sensors.'),
('Home & Kitchen', 'Essentials for comfortable living, culinary masterpieces, and home organization tools.'),
('Office Supplies', 'Everything required to keep professional workspaces running smoothly and efficiently.'),
('Fitness & Outdoors', 'Gear and apparel designed for athletic training, hiking, camping, and active lifestyles.'),
('Books & Education', 'Literary works, academic textbooks, reference guides, and educational materials.');

INSERT INTO products (category_id, product_sku, product_name, description, price, compare_at_price, weight_kg) VALUES
(1, 'ELEC-DEV-001', 'ProDev IoT Development Board Kit', 'An advanced development board featuring integrated Wi-Fi, Bluetooth, and multiple analog-to-digital converters.', 49.99, 59.99, 0.250),
(1, 'ELEC-SEN-042', 'High-Precision Temperature Sensor', 'Environmental temperature and humidity sensor with high-precision calibration and I2C output.', 12.50, NULL, 0.015),
(2, 'HOME-KPF-109', 'Stainless Steel French Press', 'Double-walled insulated French press coffee maker, 1-liter capacity with 4-level filtration system.', 34.95, 39.99, 0.850),
(3, 'OFFC-CHR-202', 'Ergonomic Mesh Office Chair', 'High-back desk chair with adjustable lumbar support, 3D armrests, and multi-angle tilt mechanism.', 189.00, 249.99, 15.400),
(4, 'FITN-MAT-301', 'Eco-Friendly Yoga Mat', 'Non-slip, extra-thick dual-sided TPE yoga mat with alignment lines, 183cm x 61cm.', 29.99, NULL, 0.900);

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, is_verified, loyalty_points) VALUES
('Alexander', 'Hamilton', 'alexander.hamilton@treasury.gov', '+1-555-1789-01', '1987-01-11', TRUE, 120),
('Elizabeth', 'Schuyler', 'elizabeth.schuyler@albany.org', '+1-555-1780-02', '1989-08-09', TRUE, 450),
('Aaron', 'Burr', 'aaron.burr@senate.gov', '+1-555-1804-03', '1986-02-06', FALSE, 10),
('Thomas', 'Jefferson', 'thomas.jefferson@monticello.org', '+1-555-1801-04', '1983-04-13', TRUE, 890);

INSERT INTO warehouses (warehouse_name, location_address, contact_phone) VALUES
('East Coast Fulfillment', '100 Logistics Blvd, Newark, NJ 07101', '+1-800-555-0199'),
('West Coast Hub', '450 Distribution Way, Oakland, CA 94601', '+1-800-555-0299'),
('Midwest Distribution', '750 Cargo Dr, Chicago, IL 60601', '+1-800-555-0399');

INSERT INTO warehouse_stock (warehouse_id, product_id, quantity_on_hand, quantity_reserved, bin_location) VALUES
(1, 1, 150, 10, 'A-12-04'),
(1, 2, 500, 50, 'B-02-11'),
(2, 3, 80, 5, 'C-08-01'),
(2, 4, 25, 2, 'D-01-15'),
(3, 1, 90, 0, 'A-05-22'),
(3, 5, 120, 15, 'E-14-08');

INSERT INTO orders (customer_id, order_status, total_amount, tax_amount, shipping_cost, shipping_address, billing_address) VALUES
(1, 'Completed', 112.44, 7.50, 4.99, '57 Wall St, New York, NY 10005', '57 Wall St, New York, NY 10005'),
(2, 'Shipped', 204.00, 15.00, 0.00, 'Albany Mansion, Albany, NY 12203', 'Albany Mansion, Albany, NY 12203'),
(4, 'Pending', 49.99, 0.00, 0.00, 'Monticello Estate, Charlottesville, VA 22902', NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 2, 49.99, 0.00),
(1, 2, 1, 12.50, 0.00),
(2, 4, 1, 189.00, 0.00),
(3, 1, 1, 49.99, 0.00);

INSERT INTO audit_logs (table_name, action_performed, record_id, old_values, new_values) VALUES
('customers', 'INSERT', 1, NULL, 'customer_id=1, email=alexander.hamilton@treasury.gov'),
('products', 'UPDATE', 4, 'price=199.00', 'price=189.00'),
('orders', 'INSERT', 3, NULL, 'order_id=3, customer_id=4, total_amount=49.99');

REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE warehouse_stock FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO inventory_manager;
GRANT USAGE ON SCHEMA public TO sales_analyst;
GRANT USAGE ON SCHEMA public TO billing_agent;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouse_stock TO inventory_manager;
GRANT SELECT ON TABLE audit_logs TO inventory_manager;

GRANT SELECT ON TABLE categories TO sales_analyst;
GRANT SELECT ON TABLE products TO sales_analyst;
GRANT SELECT ON TABLE customers TO sales_analyst;
GRANT SELECT ON TABLE orders TO sales_analyst;
GRANT SELECT ON TABLE order_items TO sales_analyst;

GRANT SELECT, UPDATE ON TABLE customers TO billing_agent;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO billing_agent;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO billing_agent;
GRANT SELECT ON TABLE products TO billing_agent;

GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;
GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO billing_agent;