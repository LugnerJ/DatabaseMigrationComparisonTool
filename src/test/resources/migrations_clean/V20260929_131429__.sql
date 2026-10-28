DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS supplier_companies;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_analyst;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE supplier_companies (
    supplier_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_state VARCHAR(100),
    address_postal_code VARCHAR(20),
    address_country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    supplier_id BIGINT NOT NULL,
    category_id BIGINT,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    cost_price NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    retail_price NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions_depth_cm NUMERIC(8, 2),
    dimensions_width_cm NUMERIC(8, 2),
    dimensions_height_cm NUMERIC(8, 2),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES supplier_companies(supplier_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    is_account_active BOOLEAN DEFAULT TRUE NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    shipping_street VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    billing_street VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    payment_method VARCHAR(50),
    total_tax NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_shipping NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_discount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_rate NUMERIC(6, 4) DEFAULT 0.0000 NOT NULL,
    line_total NUMERIC(12, 4) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT UNIQUE NOT NULL,
    warehouse_location VARCHAR(100) NOT NULL,
    quantity_on_hand INTEGER DEFAULT 0 NOT NULL,
    quantity_reserved INTEGER DEFAULT 0 NOT NULL,
    reorder_point INTEGER DEFAULT 10 NOT NULL,
    minimum_stock_level INTEGER DEFAULT 5 NOT NULL,
    last_stocktake_at TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    carrier_name VARCHAR(150) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery_date TIMESTAMP WITH TIME ZONE,
    actual_delivery_date TIMESTAMP WITH TIME ZONE,
    shipment_status VARCHAR(50) DEFAULT 'In Transit' NOT NULL,
    shipping_cost NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_shipments_order ON shipments(order_id);

REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE inventory FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE supplier_companies FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE supplier_companies TO app_reader;
GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE inventory TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE supplier_companies TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO app_writer;

GRANT SELECT ON TABLE customers TO app_analyst;
GRANT SELECT ON TABLE supplier_companies TO app_analyst;
GRANT SELECT ON TABLE categories TO app_analyst;
GRANT SELECT ON TABLE products TO app_analyst;
GRANT SELECT ON TABLE orders TO app_analyst;
GRANT SELECT ON TABLE order_items TO app_analyst;
GRANT SELECT ON TABLE shipments TO app_analyst;

GRANT USAGE, SELECT ON SEQUENCE supplier_companies_supplier_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;

INSERT INTO supplier_companies (company_name, contact_name, contact_email, contact_phone, address_street, address_city, address_state, address_postal_code, address_country)
VALUES ('Global Tech Solutions', 'Jane Doe', 'contact@globaltech.com', '+1-555-0199', '123 Innovation Way', 'Tech City', 'CA', '94016', 'United States');

INSERT INTO categories (category_name, description, slug, is_visible, display_order)
VALUES ('Electronics', 'Devices, gadgets, and components', 'electronics', TRUE, 1);

INSERT INTO products (supplier_id, category_id, sku, product_name, product_description, cost_price, retail_price, weight_kg)
VALUES (1, 1, 'EL-CORE-I7-99', 'Intel Core i7 Processor', 'High performance computing processor', 250.0000, 349.9900, 0.150);

INSERT INTO customers (first_name, last_name, email, password_hash, phone_number, loyalty_points)
VALUES ('John', 'Smith', 'john.smith@example.com', '$2b$12$eImiTXuWVxfM37uY4JANjOL.oFfOOWEWh/hGPfH.n7JpEWh62Jm6O', '+1-555-0143', 150);

INSERT INTO orders (customer_id, shipping_street, shipping_city, shipping_state, shipping_postal_code, shipping_country, total_amount)
VALUES (1, '789 Maple Drive', 'Suburbtown', 'NY', '10001', 'United States', 349.9900);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
VALUES (1, 1, 1, 349.9900, 349.9900);

INSERT INTO inventory (product_id, warehouse_location, quantity_on_hand, reorder_point)
VALUES (1, 'Aisle 4, Shelf B', 100, 20);

INSERT INTO shipments (order_id, carrier_name, tracking_number, shipment_status)
VALUES (1, 'FastDelivery Corp', 'FD-99882211-US', 'In Transit');