DROP USER IF EXISTS app_read_write_user;
DROP USER IF EXISTS app_read_only_user;

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

CREATE USER app_read_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    preferred_locale VARCHAR(10) DEFAULT 'en-US' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    notes TEXT
);

CREATE TABLE addresses (
    address_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL,
    address_type VARCHAR(50) NOT NULL,
    street_address VARCHAR(255) NOT NULL,
    extended_address VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_addresses_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_category_id UUID,
    category_name VARCHAR(100) NOT NULL,
    category_slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    display_order INTEGER DEFAULT 0 NOT NULL,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id UUID NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    weight_kg NUMERIC(8, 3),
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE inventory (
    inventory_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID UNIQUE NOT NULL,
    warehouse_location VARCHAR(100),
    quantity_on_hand INTEGER DEFAULT 0 NOT NULL,
    quantity_reserved INTEGER DEFAULT 0 NOT NULL,
    reorder_point INTEGER DEFAULT 10 NOT NULL,
    last_restocked_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    currency_code VARCHAR(3) DEFAULT 'USD' NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    billing_address_id UUID,
    shipping_address_id UUID,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_orders_billing_address FOREIGN KEY (billing_address_id) REFERENCES addresses(address_id),
    CONSTRAINT fk_orders_shipping_address FOREIGN KEY (shipping_address_id) REFERENCES addresses(address_id)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL,
    product_id UUID NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID UNIQUE NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    shipment_status VARCHAR(50) DEFAULT 'label_created' NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_shipments_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE TABLE payments (
    payment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL,
    payment_gateway VARCHAR(100) NOT NULL,
    transaction_reference VARCHAR(150) UNIQUE,
    payment_status VARCHAR(50) DEFAULT 'initiated' NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    processed_at TIMESTAMP WITH TIME ZONE,
    error_message TEXT,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;
ALTER TABLE products ADD COLUMN barcode VARCHAR(100) DEFAULT NULL;
ALTER TABLE products ADD COLUMN is_returnable BOOLEAN DEFAULT TRUE NOT NULL;
ALTER TABLE orders ADD COLUMN order_notes TEXT DEFAULT NULL;

INSERT INTO categories (category_name, category_slug, description, display_order) VALUES
('Electronics', 'electronics', 'Electronic devices, gadgets, and accessories', 10),
('Laptops', 'laptops', 'Portable personal computers and notebooks', 20),
('Smartphones', 'smartphones', 'Cellular phones with advanced computing capabilities', 30),
('Home Appliances', 'home-appliances', 'Appliances for home and kitchen use', 40),
('Audio Equipment', 'audio-equipment', 'Headphones, speakers, and sound systems', 50),
('Wearable Tech', 'wearable-tech', 'Smartwatches, fitness trackers, and smart glasses', 60),
('Cameras', 'cameras', 'Digital cameras, lenses, and photography gear', 70),
('Gaming', 'gaming', 'Video game consoles, games, and accessories', 80),
('Office Supplies', 'office-supplies', 'Stationery, desks, and organization tools', 90),
('Networking', 'networking', 'Routers, switches, and networking cables', 100);

UPDATE categories SET parent_category_id = (SELECT category_id FROM categories WHERE category_slug = 'electronics') 
WHERE category_slug IN ('laptops', 'smartphones', 'audio-equipment', 'wearable-tech', 'cameras', 'gaming', 'networking');

INSERT INTO products (category_id, sku, product_name, product_description, price, compare_at_price, cost_price, weight_kg, is_published) VALUES
((SELECT category_id FROM categories WHERE category_slug = 'laptops'), 'LAP-XPS13-001', 'Developer Laptop XPS 13', 'Premium 13-inch laptop with high resolution infinity edge display.', 1299.99, 1499.99, 850.00, 1.200, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'laptops'), 'LAP-MACAIR-002', 'Airbook 13-inch M3', 'Ultra-thin lightweight laptop with high performance processor.', 1099.00, 1199.00, 720.00, 1.240, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'smartphones'), 'PHN-GXL-S24', 'Galaxy Prime S24 Ultra', 'Flagship smartphone with high resolution camera and stylus.', 1199.99, 1299.99, 650.00, 0.230, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'smartphones'), 'PHN-IPH15-004', 'FruitPhone 15 Pro Max', 'Titanium build flagship smartphone with telephoto camera system.', 1199.00, 1199.00, 580.00, 0.221, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'audio-equipment'), 'AUD-MX4-005', 'Noise Cancelling Headphones MX4', 'Over-ear wireless headphones with industry leading noise cancellation.', 348.00, 399.99, 150.00, 0.250, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'audio-equipment'), 'AUD-PODS-006', 'PodBuds Pro Wireless', 'In-ear wireless earbuds with active noise cancellation and spatial audio.', 249.00, 249.00, 95.00, 0.050, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'wearable-tech'), 'WRB-WATCH-007', 'ChronoSmart Watch 5', 'Smartwatch with advanced health tracking and continuous heart rate.', 299.00, 349.00, 120.00, 0.045, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'gaming'), 'GAM-PS5-008', 'PlayStation Console Gen 5', 'Next-generation video game console with ultra-high speed SSD.', 499.99, 499.99, 380.00, 4.500, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'gaming'), 'GAM-SWT-009', 'Switch Portable OLED', 'Hybrid handheld console with vibrant OLED display.', 349.99, 349.99, 210.00, 0.320, TRUE),
((SELECT category_id FROM categories WHERE category_slug = 'cameras'), 'CAM-ALPH7-010', 'Alpha 7 Mirrorless Camera', 'Full-frame mirrorless interchangeable lens camera.', 1998.00, 2199.99, 1250.00, 0.650, TRUE);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, quantity_reserved, reorder_point) VALUES
((SELECT product_id FROM products WHERE sku = 'LAP-XPS13-001'), 'WH-A-ROW-01', 50, 2, 5),
((SELECT product_id FROM products WHERE sku = 'LAP-MACAIR-002'), 'WH-A-ROW-02', 45, 4, 5),
((SELECT product_id FROM products WHERE sku = 'PHN-GXL-S24'), 'WH-B-ROW-01', 120, 15, 20),
((SELECT product_id FROM products WHERE sku = 'PHN-IPH15-004'), 'WH-B-ROW-02', 80, 8, 15),
((SELECT product_id FROM products WHERE sku = 'AUD-MX4-005'), 'WH-C-ROW-01', 200, 10, 30),
((SELECT product_id FROM products WHERE sku = 'AUD-PODS-006'), 'WH-C-ROW-02', 350, 25, 50),
((SELECT product_id FROM products WHERE sku = 'WRB-WATCH-007'), 'WH-C-ROW-03', 150, 12, 25),
((SELECT product_id FROM products WHERE sku = 'GAM-PS5-008'), 'WH-D-ROW-01', 30, 5, 8),
((SELECT product_id FROM products WHERE sku = 'GAM-SWT-009'), 'WH-D-ROW-02', 65, 3, 10),
((SELECT product_id FROM products WHERE sku = 'CAM-ALPH7-010'), 'WH-E-ROW-01', 15, 1, 3);

UPDATE products
SET compare_at_price = COALESCE(compare_at_price, price * 1.25),
    price = CASE
        WHEN price < 100.00 THEN (price * 1.05) + 1.99
        WHEN price >= 100.00 AND price < 500.00 THEN (price * 1.03) + 4.99
        ELSE (price * 1.01) + 9.99
    END,
    updated_at = CURRENT_TIMESTAMP
WHERE is_published = TRUE;

UPDATE inventory
SET reorder_point = CASE 
    WHEN quantity_on_hand > 100 THEN 20
    WHEN quantity_on_hand > 50 THEN 10
    ELSE 5
END,
warehouse_location = UPPER(warehouse_location);

GRANT USAGE ON SCHEMA public TO app_read_write_user;
GRANT USAGE ON SCHEMA public TO app_read_only_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_read_write_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;