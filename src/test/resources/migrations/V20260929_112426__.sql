DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS warehouse_inventory;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS carriers;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;

DROP USER IF EXISTS logistics_admin;
DROP USER IF EXISTS logistics_analyst;
DROP USER IF EXISTS logistics_read_only;

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    address_street VARCHAR(255) NOT NULL,
    address_city VARCHAR(100) NOT NULL,
    address_state VARCHAR(100) NOT NULL,
    address_postal_code VARCHAR(20) NOT NULL,
    address_country VARCHAR(100) NOT NULL,
    capacity_cubic_meters NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    company_name VARCHAR(255),
    credit_limit NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    is_tax_exempt BOOLEAN DEFAULT FALSE NOT NULL,
    meta_data JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE carriers (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    scac_code VARCHAR(10) UNIQUE NOT NULL,
    contact_person VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    rating NUMERIC(3, 2),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    parent_category_id BIGINT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (parent_category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price_usd NUMERIC(12, 2) NOT NULL,
    cost_usd NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 2) NOT NULL,
    length_cm NUMERIC(8, 2),
    width_cm NUMERIC(8, 2),
    height_cm NUMERIC(8, 2),
    is_hazardous BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'Unpaid' NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100) NOT NULL,
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    delivery_date TIMESTAMP WITHOUT TIME ZONE,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    total_item_amount NUMERIC(12, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE shipments (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    carrier_id BIGINT NOT NULL,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    shipment_status VARCHAR(50) DEFAULT 'Manifested' NOT NULL,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipment_cost NUMERIC(12, 2) NOT NULL,
    total_weight_kg NUMERIC(10, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (carrier_id) REFERENCES carriers(id) ON DELETE CASCADE
);

CREATE TABLE warehouse_inventory (
    id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0 NOT NULL,
    quantity_reserved INTEGER DEFAULT 0 NOT NULL,
    quantity_allocated INTEGER DEFAULT 0 NOT NULL,
    bin_location VARCHAR(50),
    last_count_date TIMESTAMP WITHOUT TIME ZONE,
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE (warehouse_id, product_id)
);

CREATE TABLE shipment_items (
    id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_shipped INTEGER NOT NULL,
    serial_numbers JSONB,
    FOREIGN KEY (shipment_id) REFERENCES shipments(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO logistics_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE warehouses TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE carriers TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouse_inventory TO logistics_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO logistics_analyst;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO logistics_analyst;

GRANT SELECT ON TABLE warehouses TO logistics_read_only;
GRANT SELECT ON TABLE customers TO logistics_read_only;
GRANT SELECT ON TABLE carriers TO logistics_read_only;
GRANT SELECT ON TABLE categories TO logistics_read_only;
GRANT SELECT ON TABLE products TO logistics_read_only;
GRANT SELECT ON TABLE orders TO logistics_read_only;
GRANT SELECT ON TABLE order_items TO logistics_read_only;
GRANT SELECT ON TABLE shipments TO logistics_read_only;
GRANT SELECT ON TABLE warehouse_inventory TO logistics_read_only;
GRANT SELECT ON TABLE shipment_items TO logistics_read_only;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE carriers ADD COLUMN insurance_policy_number VARCHAR(150);
ALTER TABLE carriers ADD COLUMN maximum_weight_capacity_kg NUMERIC(12, 2);

CREATE INDEX idx_customers_last_name ON customers (last_name);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_orders_order_number ON orders (order_number);
CREATE INDEX idx_shipments_tracking_number ON shipments (tracking_number);
CREATE INDEX idx_warehouse_inventory_lookup ON warehouse_inventory (warehouse_id, product_id);

INSERT INTO categories (name, description, slug) VALUES 
('Electronics', 'Consumer electronics, devices, and accessories', 'electronics'),
('Apparel', 'Clothing, footwear, and accessories', 'apparel'),
('Home & Kitchen', 'Furniture, appliances, and kitchenware', 'home-kitchen'),
('Automotive', 'Car parts, tools, and accessories', 'automotive'),
('Books', 'Physical and electronic books', 'books');

INSERT INTO categories (name, description, parent_category_id, slug) VALUES 
('Smartphones', 'Mobile phones and smart devices', (SELECT id FROM categories WHERE slug = 'electronics' LIMIT 1), 'smartphones'),
('Laptops', 'Portable personal computers', (SELECT id FROM categories WHERE slug = 'electronics' LIMIT 1), 'laptops'),
('Mens Clothing', 'Apparel designed for men', (SELECT id FROM categories WHERE slug = 'apparel' LIMIT 1), 'mens-clothing'),
('Womens Clothing', 'Apparel designed for women', (SELECT id FROM categories WHERE slug = 'apparel' LIMIT 1), 'womens-clothing'),
('Kitchen Appliances', 'Microwaves, blenders, and coffee makers', (SELECT id FROM categories WHERE slug = 'home-kitchen' LIMIT 1), 'kitchen-appliances');

INSERT INTO products (category_id, sku, name, description, price_usd, cost_usd, weight_kg, length_cm, width_cm, height_cm, is_hazardous) VALUES
((SELECT id FROM categories WHERE slug = 'smartphones' LIMIT 1), 'PHN-XYZ-123', 'AeroPhone Pro 15', 'High-end flagship smartphone with advanced camera systems', 999.99, 450.00, 0.19, 14.60, 7.10, 0.78, FALSE),
((SELECT id FROM categories WHERE slug = 'smartphones' LIMIT 1), 'PHN-ABC-789', 'NeoLight Lite', 'Affordable mid-range smartphone with bright screen', 499.99, 210.00, 0.17, 15.20, 7.30, 0.81, FALSE),
((SELECT id FROM categories WHERE slug = 'laptops' LIMIT 1), 'LAP-DLX-990', 'HorizonBook Ultra', 'Powerful 15-inch laptop with OLED display and metal build', 1499.99, 800.00, 1.45, 32.50, 22.10, 1.50, FALSE),
((SELECT id FROM categories WHERE slug = 'mens-clothing' LIMIT 1), 'APP-MTS-001', 'Classic Crewneck T-Shirt', '100% premium cotton daily t-shirt in navy blue', 24.99, 6.50, 0.15, 30.00, 20.00, 1.00, FALSE),
((SELECT id FROM categories WHERE slug = 'kitchen-appliances' LIMIT 1), 'KIT-COF-552', 'BrewMaster Deluxe', 'Programmable multi-cup drip coffee maker with thermal carafe', 129.99, 45.00, 3.20, 25.00, 22.00, 35.00, FALSE);

INSERT INTO warehouses (name, code, address_street, address_city, address_state, address_postal_code, address_country, capacity_cubic_meters, is_active) VALUES
('East Coast Fulfillment', 'WH-US-EST', '100 Shipping Way', 'Newark', 'NJ', '07102', 'USA', 50000.00, TRUE),
('West Coast Hub', 'WH-US-WST', '500 Logistics Blvd', 'Oakland', 'CA', '94607', 'USA', 75000.00, TRUE),
('Midwest Depot', 'WH-US-MID', '1000 Storage Road', 'Chicago', 'IL', '60601', 'USA', 40000.00, TRUE);

INSERT INTO warehouse_inventory (warehouse_id, product_id, quantity_on_hand, quantity_reserved, quantity_allocated, bin_location) VALUES
((SELECT id FROM warehouses WHERE code = 'WH-US-EST' LIMIT 1), (SELECT id FROM products WHERE sku = 'PHN-XYZ-123' LIMIT 1), 500, 25, 10, 'A-12-04'),
((SELECT id FROM warehouses WHERE code = 'WH-US-EST' LIMIT 1), (SELECT id FROM products WHERE sku = 'PHN-ABC-789' LIMIT 1), 300, 15, 5, 'A-12-05'),
((SELECT id FROM warehouses WHERE code = 'WH-US-WST' LIMIT 1), (SELECT id FROM products WHERE sku = 'PHN-XYZ-123' LIMIT 1), 800, 50, 30, 'B-01-11'),
((SELECT id FROM warehouses WHERE code = 'WH-US-WST' LIMIT 1), (SELECT id FROM products WHERE sku = 'LAP-DLX-990' LIMIT 1), 150, 12, 4, 'B-04-22'),
((SELECT id FROM warehouses WHERE code = 'WH-US-MID' LIMIT 1), (SELECT id FROM products WHERE sku = 'KIT-COF-552' LIMIT 1), 250, 8, 2, 'C-08-01');

INSERT INTO carriers (name, scac_code, contact_person, contact_email, contact_phone, rating, is_active) VALUES
('Global Express Freight', 'GXFR', 'John Doe', 'johndoe@globalexpress.com', '+1-555-0199', 4.85, TRUE),
('North American Logistics', 'NALG', 'Jane Smith', 'janesmith@nalogistics.com', '+1-555-0188', 4.50, TRUE),
('Swift Deliveries Corp', 'SDCO', 'Bob Johnson', 'bjohnson@swiftdeliveries.com', '+1-555-0177', 4.20, TRUE);