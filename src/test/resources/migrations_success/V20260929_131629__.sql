DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS warehouse_stock;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS logistics_admin;
DROP USER IF EXISTS sales_analyst;
DROP USER IF EXISTS api_service_user;

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    status VARCHAR(20) DEFAULT 'active',
    metadata JSON,
    CONSTRAINT chk_customer_status CHECK (status IN ('active', 'inactive', 'suspended', 'pending'))
);

CREATE TABLE warehouses (
    id INT PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    address TEXT NOT NULL,
    capacity INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_warehouse_capacity CHECK (capacity > 0)
);

CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_id INT REFERENCES categories(id)
);

CREATE TABLE products (
    id UUID PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL,
    category_id INT REFERENCES categories(id),
    weight_kg NUMERIC(8,3) DEFAULT 0.000,
    dimensions VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    CONSTRAINT chk_product_price CHECK (price >= 0.00),
    CONSTRAINT chk_product_weight CHECK (weight_kg >= 0.000)
);

CREATE TABLE warehouse_stock (
    warehouse_id INT REFERENCES warehouses(id),
    product_id UUID REFERENCES products(id),
    quantity INT NOT NULL DEFAULT 0,
    reserved_quantity INT NOT NULL DEFAULT 0,
    last_restocked TIMESTAMP WITHOUT TIME ZONE,
    PRIMARY KEY (warehouse_id, product_id),
    CONSTRAINT chk_stock_quantity CHECK (quantity >= 0),
    CONSTRAINT chk_reserved_quantity CHECK (reserved_quantity >= 0),
    CONSTRAINT chk_stock_limit CHECK (quantity >= reserved_quantity)
);

CREATE TABLE orders (
    id UUID PRIMARY KEY,
    customer_id UUID REFERENCES customers(id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    CONSTRAINT chk_order_total CHECK (total_amount >= 0.00)
);

CREATE TABLE order_items (
    id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(id),
    product_id UUID REFERENCES products(id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount NUMERIC(5,2) DEFAULT 0.00,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_item_discount CHECK (discount >= 0.00 AND discount <= 100.00)
);

CREATE TABLE shipments (
    id UUID PRIMARY KEY,
    order_id UUID REFERENCES orders(id),
    tracking_number VARCHAR(100) UNIQUE,
    carrier VARCHAR(100) NOT NULL,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) NOT NULL,
    CONSTRAINT chk_shipment_dates CHECK (estimated_delivery >= shipped_at)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    old_values JSON,
    new_values JSON
);

ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE warehouses ADD COLUMN contact_number VARCHAR(50);
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);

INSERT INTO categories (id, name, description, parent_id) VALUES 
(1, 'Electronics', 'Electronic devices and accessories including smartphones, laptops, and gadgets', NULL),
(2, 'Computers', 'Desktop computers, laptops, servers, and related hardware elements', 1),
(3, 'Smartphones', 'Mobile cellular devices including Android, iOS and alternative platforms', 1),
(4, 'Home Appliances', 'Domestic machines and equipment used for household chores', NULL),
(5, 'Kitchen', 'Kitchen utensils, blenders, microwave ovens, and cooling appliances', 4);

INSERT INTO customers (id, first_name, last_name, email, phone, status, metadata) VALUES 
('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'John', 'Doe', 'john.doe@example.com', '+15550199', 'active', '{"tags": ["premium", "early-adopter"], "preferences": {"newsletter": true}}'::json),
('b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'Jane', 'Smith', 'jane.smith@example.com', '+15550288', 'active', '{"tags": ["standard"], "preferences": {"newsletter": false}}'::json),
('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'Robert', 'Johnson', 'robert.j@example.com', NULL, 'pending', '{"tags": []}'::json);

INSERT INTO warehouses (id, code, name, address, capacity, is_active, contact_number) VALUES 
(101, 'WH-EAST-01', 'East Coast Distribution Center', '100 Logistics Blvd, Newark, NJ 07102', 50000, TRUE, '+15551001'),
(102, 'WH-WEST-01', 'West Coast Fulfillment Hub', '500 Supply Chain Way, Reno, NV 89501', 75000, TRUE, '+15551002'),
(103, 'WH-CENTRAL-01', 'Midwest Holding Station', '250 Distribution Dr, Chicago, IL 60601', 20000, FALSE, NULL);

INSERT INTO products (id, sku, name, description, price, category_id, weight_kg, dimensions) VALUES 
('f47ac10b-58cc-4372-a567-0e02b2c3d479', 'SKU-LAP-X200', 'X200 Ultrabook Laptop', 'High performance business laptop with 16GB RAM and 512GB SSD', 1299.99, 2, 1.450, '32cm x 22cm x 1.5cm'),
('e3b0c442-98fc-1c14-9afb-f4c8996fb924', 'SKU-PHN-Y50', 'Y50 Flagship Smartphone', '6.7 inch AMOLED display, triple camera setup, 128GB storage', 899.00, 3, 0.198, '16cm x 7.5cm x 0.8cm'),
('5a10972b-871c-4b55-bb79-3dcd48f4319c', 'SKU-KIT-BLND', 'SuperBlend Pro 1000', 'Professional grade kitchen blender with 1000W motor power', 149.95, 5, 3.200, '20cm x 20cm x 40cm');

INSERT INTO warehouse_stock (warehouse_id, product_id, quantity, reserved_quantity, last_restocked) VALUES 
(101, 'f47ac10b-58cc-4372-a567-0e02b2c3d479', 150, 12, (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') - INTERVAL '2 days'),
(101, 'e3b0c442-98fc-1c14-9afb-f4c8996fb924', 300, 45, (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') - INTERVAL '1 day'),
(102, 'f47ac10b-58cc-4372-a567-0e02b2c3d479', 200, 5, (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') - INTERVAL '5 days'),
(102, '5a10972b-871c-4b55-bb79-3dcd48f4319c', 80, 0, (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') - INTERVAL '10 days');

INSERT INTO orders (id, customer_id, order_number, order_date, status, total_amount, shipping_address, billing_address, promo_code) VALUES 
('11111111-2222-3333-4444-555555555555', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'ORD-2023-0001', (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') - INTERVAL '6 hours', 'processing', 2198.99, '123 Maple St, Boston, MA 02108', '123 Maple St, Boston, MA 02108', 'WELCOME10'),
('22222222-3333-4444-5555-666666666666', 'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'ORD-2023-0002', (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') - INTERVAL '12 hours', 'shipped', 149.95, '456 Oak Ave, Seattle, WA 98101', '456 Oak Ave, Seattle, WA 98101', NULL);

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price, discount) VALUES 
('99999999-8888-7777-6666-555555555551', '11111111-2222-3333-4444-555555555555', 'f47ac10b-58cc-4372-a567-0e02b2c3d479', 1, 1299.99, 10.00),
('99999999-8888-7777-6666-555555555552', '11111111-2222-3333-4444-555555555555', 'e3b0c442-98fc-1c14-9afb-f4c8996fb924', 1, 899.00, 0.00),
('99999999-8888-7777-6666-555555555553', '22222222-3333-4444-5555-666666666666', '5a10972b-871c-4b55-bb79-3dcd48f4319c', 1, 149.95, 0.00);

INSERT INTO shipments (id, order_id, tracking_number, carrier, shipped_at, estimated_delivery, actual_delivery, status) VALUES 
('88888888-9999-aaaa-bbbb-cccccccccccc', '22222222-3333-4444-5555-666666666666', 'TRK-UPS-987654321', 'UPS', (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') - INTERVAL '10 hours', (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') + INTERVAL '2 days', NULL, 'in_transit');

INSERT INTO audit_logs (table_name, action_type, old_values, new_values) VALUES 
('customers', 'INSERT', NULL, '{"id": "a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d", "email": "john.doe@example.com"}'::json),
('orders', 'INSERT', NULL, '{"id": "11111111-2222-3333-4444-555555555555", "order_number": "ORD-2023-0001"}'::json);

UPDATE warehouse_stock 
SET quantity = quantity - 1, reserved_quantity = reserved_quantity + 1 
WHERE warehouse_id = 101 AND product_id = 'f47ac10b-58cc-4372-a567-0e02b2c3d479';

UPDATE warehouse_stock 
SET quantity = quantity + 50, last_restocked = (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') 
WHERE warehouse_id = 102 AND product_id = '5a10972b-871c-4b55-bb79-3dcd48f4319c';

UPDATE customers 
SET status = 'suspended', metadata = '{"tags": ["suspended"], "reason": "payment_failure"}'::json 
WHERE id = 'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO sales_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders, order_items, shipments TO logistics_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouse_stock TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO api_service_user;

SELECT COUNT(*), status FROM orders GROUP BY status;

SELECT p.name, sum(ws.quantity) AS total_stock 
FROM products p 
JOIN warehouse_stock ws ON p.id = ws.product_id 
GROUP BY p.name 
HAVING sum(ws.quantity) > 100;