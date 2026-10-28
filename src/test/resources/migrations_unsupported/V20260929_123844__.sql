DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS shipping_addresses;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS sales_reps;
DROP TABLE IF EXISTS sales_territories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS order_statistics_summary;

DROP USER IF EXISTS app_writer_user;
DROP USER IF EXISTS app_reader_user;

CREATE USER app_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE sales_territories (
    territory_id BIGSERIAL PRIMARY KEY,
    territory_name VARCHAR(150) NOT NULL UNIQUE,
    region VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_region_name CHECK (region IN ('NORTH_AMERICA', 'EUROPE', 'ASIA_PACIFIC', 'LATIN_AMERICA', 'MIDDLE_EAST_AFRICA'))
);

CREATE TABLE sales_reps (
    rep_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    territory_id BIGINT,
    base_salary NUMERIC(12, 2) NOT NULL,
    commission_rate NUMERIC(5, 2) DEFAULT 0.00,
    hire_date DATE NOT NULL,
    termination_date DATE,
    CONSTRAINT fk_rep_territory FOREIGN KEY (territory_id) REFERENCES sales_territories(territory_id) ON DELETE CASCADE,
    CONSTRAINT chk_salary CHECK (base_salary >= 0),
    CONSTRAINT chk_commission CHECK (commission_rate >= 0 AND commission_rate <= 100),
    CONSTRAINT chk_dates CHECK (termination_date IS NULL OR termination_date >= hire_date)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    rep_id BIGINT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_customer_rep FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id) ON DELETE CASCADE,
    CONSTRAINT chk_customer_status CHECK (status IN ('ACTIVE', 'SUSPENDED', 'DEACTIVATED')),
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0)
);

CREATE TABLE shipping_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) DEFAULT 'SHIPPING',
    recipient_name VARCHAR(200) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_address_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT chk_address_type CHECK (address_type IN ('SHIPPING', 'BILLING', 'BOTH'))
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_rate NUMERIC(5, 2) DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE,
    CONSTRAINT chk_product_price CHECK (price >= 0),
    CONSTRAINT chk_product_discount CHECK (discount_rate >= 0 AND discount_rate <= 100),
    CONSTRAINT chk_stock_quantity CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    payment_status VARCHAR(30) DEFAULT 'UNPAID',
    subtotal NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    promo_code VARCHAR(50),
    notes TEXT,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_address FOREIGN KEY (shipping_address_id) REFERENCES shipping_addresses(address_id) ON DELETE CASCADE,
    CONSTRAINT chk_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED', 'REFUNDED')),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('UNPAID', 'AUTHORIZED', 'PAID', 'PARTIALLY_REFUNDED', 'REFUNDED')),
    CONSTRAINT chk_subtotal CHECK (subtotal >= 0),
    CONSTRAINT chk_tax CHECK (tax_amount >= 0),
    CONSTRAINT chk_shipping CHECK (shipping_cost >= 0),
    CONSTRAINT chk_total CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_unit_price CHECK (unit_price >= 0),
    CONSTRAINT chk_item_discount CHECK (discount_applied >= 0),
    CONSTRAINT chk_item_total CHECK (total_price >= 0)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_statistics_summary (
    summary_id BIGSERIAL PRIMARY KEY,
    total_orders_processed BIGINT DEFAULT 0,
    aggregate_revenue NUMERIC(16, 2) DEFAULT 0.00,
    average_order_value NUMERIC(12, 2) DEFAULT 0.00,
    last_updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_customers_status_points ON customers (status, loyalty_points DESC);
CREATE INDEX idx_addresses_customer ON shipping_addresses (customer_id, is_default);
CREATE INDEX idx_categories_parent ON categories (parent_category_id);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_products_price_stock ON products (price, stock_quantity) WHERE is_available = TRUE;
CREATE INDEX idx_orders_customer_date ON orders (customer_id, order_date DESC);
CREATE INDEX idx_orders_status ON orders (order_status, payment_status);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs (table_name, record_id);
CREATE INDEX idx_sales_reps_email ON sales_reps (email);

GRANT CONNECT ON DATABASE postgres TO app_writer_user;
GRANT USAGE ON SCHEMA public TO app_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer_user;

GRANT CONNECT ON DATABASE postgres TO app_reader_user;
GRANT USAGE ON SCHEMA public TO app_reader_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader_user;

INSERT INTO sales_territories (territory_name, region, is_active) VALUES 
('North America East', 'NORTH_AMERICA', TRUE),
('North America West', 'NORTH_AMERICA', TRUE),
('Europe Central', 'EUROPE', TRUE),
('APAC Japan', 'ASIA_PACIFIC', TRUE);

INSERT INTO sales_reps (first_name, last_name, email, territory_id, base_salary, commission_rate, hire_date) VALUES 
('Michael', 'Scott', 'mscott@example.com', 1, 65000.00, 5.50, '2015-03-12'),
('Dwight', 'Schrute', 'dschrute@example.com', 1, 55000.00, 12.00, '2016-04-01'),
('Jim', 'Halpert', 'jhalpert@example.com', 2, 60000.00, 8.50, '2017-09-15'),
('Pam', 'Beesly', 'pbeesly@example.com', 2, 45000.00, 3.00, '2018-10-10');

INSERT INTO customers (rep_id, first_name, last_name, email, phone_number, date_of_birth, status, loyalty_points) VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', '123-456-7890', '1985-05-15', 'ACTIVE', 150),
(1, 'Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', '1990-08-22', 'ACTIVE', 320),
(2, 'Bob', 'Johnson', 'bob.johnson@example.com', NULL, '1978-11-03', 'SUSPENDED', 0),
(3, 'Alice', 'Williams', 'alice.williams@example.com', '555-0199', '1995-12-30', 'ACTIVE', 50);

INSERT INTO shipping_addresses (customer_id, address_type, recipient_name, address_line1, address_line2, city, state_province, postal_code, country, is_default)
SELECT 
    customer_id,
    'SHIPPING',
    first_name || ' ' || last_name,
    '123 Main Street',
    'Suite ' || (customer_id * 10)::TEXT,
    'Metropolis',
    'NY',
    '10001',
    'USA',
    TRUE
FROM customers;

INSERT INTO categories (category_name, parent_category_id, description, is_active) VALUES 
('Electronics', NULL, 'Electronic gadgets and devices', TRUE),
('Computers', 1, 'Laptops, Desktops and Accessories', TRUE),
('Smartphones', 1, 'Mobile devices and accessories', TRUE),
('Home Appliances', NULL, 'Kitchen and household appliances', TRUE);

INSERT INTO products (category_id, sku, product_name, description, price, discount_rate, stock_quantity, is_available, weight_kg) VALUES 
(2, 'LAP-DLX-001', 'Deluxe Laptop 15"', 'High performance development laptop', 1299.99, 5.00, 50, TRUE, 2.100),
(2, 'MOU-WRL-002', 'Wireless Ergonomic Mouse', 'Comfortable 2.4GHz wireless mouse', 49.99, 0.00, 200, TRUE, 0.150),
(3, 'PHN-PRO-12', 'SmartPhone Pro 128GB', 'Flagship smartphone with triple camera', 899.99, 10.00, 80, TRUE, 0.188),
(4, 'BLN-SPD-500', 'Super Blender 5000', 'Heavy duty kitchen blender', 120.00, 15.00, 30, TRUE, 3.500);

INSERT INTO orders (customer_id, shipping_address_id, subtotal, tax_amount, shipping_cost, total_amount, order_status, payment_status)
SELECT 
    c.customer_id,
    a.address_id,
    1349.98,
    108.00,
    15.00,
    1472.98,
    'PROCESSING',
    'PAID'
FROM customers c
JOIN shipping_addresses a ON c.customer_id = a.customer_id
WHERE c.email = 'john.doe@example.com' AND a.is_default = TRUE;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_price)
SELECT 
    o.order_id,
    p.product_id,
    1,
    p.price,
    (p.price * (p.discount_rate / 100.00)),
    (p.price - (p.price * (p.discount_rate / 100.00)))
FROM orders o
CROSS JOIN products p
WHERE o.subtotal = 1349.98 AND p.sku = 'LAP-DLX-001';

INSERT INTO order_statistics_summary (total_orders_processed, aggregate_revenue, average_order_value)
SELECT 
    COALESCE(COUNT(order_id), 0) AS total_orders,
    COALESCE(SUM(total_amount), 0.00) AS total_rev,
    COALESCE(AVG(total_amount), 0.00) AS avg_val
FROM orders;