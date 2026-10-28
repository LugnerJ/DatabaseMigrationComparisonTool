DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    loyalty_tier VARCHAR(50) DEFAULT 'STANDARD' NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00 NOT NULL,
    metadata JSON DEFAULT '{}'::json NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT,
    category_name VARCHAR(150) NOT NULL,
    category_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    display_order INT DEFAULT 0 NOT NULL,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    summary VARCHAR(500),
    detailed_description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INT DEFAULT 0 NOT NULL,
    reserved_quantity INT DEFAULT 0 NOT NULL,
    weight_grams INT,
    dimensions_mm VARCHAR(50),
    attributes JSON DEFAULT '{}'::json NOT NULL,
    status VARCHAR(50) DEFAULT 'DRAFT' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'UNPAID' NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'UNFULFILLED' NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    discount_amount NUMERIC(14, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(14, 2) NOT NULL,
    billing_address JSON DEFAULT '{}'::json NOT NULL,
    shipping_address JSON DEFAULT '{}'::json NOT NULL,
    customer_notes TEXT,
    internal_notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    completed_at TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000 NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    snapshot_data JSON DEFAULT '{}'::json NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_name VARCHAR(150) NOT NULL,
    action_type VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    old_state JSON DEFAULT '{}'::json NOT NULL,
    new_state JSON DEFAULT '{}'::json NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;

INSERT INTO categories (category_name, category_code, description, display_order) 
VALUES ('Electronics', 'CAT-ELEC', 'Electronic devices and accessories', 1);

INSERT INTO categories (category_name, category_code, description, display_order) 
VALUES ('Computers', 'CAT-COMP', 'Computers, laptops, and components', 2);

INSERT INTO products (category_id, sku, product_name, summary, unit_price, cost_price, stock_quantity, status)
VALUES (1, 'SKU-ELEC-001', 'Wireless Mouse', 'Ergonomic wireless mouse with USB receiver', 29.99, 10.50, 150, 'ACTIVE');

INSERT INTO products (category_id, sku, product_name, summary, unit_price, cost_price, stock_quantity, status)
VALUES (2, 'SKU-COMP-001', 'Mechanical Keyboard', 'RGB backlit mechanical gaming keyboard', 89.99, 35.00, 75, 'ACTIVE');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, credit_limit)
VALUES ('John', 'Doe', 'john.doe.migration@example.com', '555-0100', 'GOLD', 5000.00);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, credit_limit)
VALUES ('Jane', 'Smith', 'jane.smith.migration@example.com', '555-0200', 'PLATINUM', 10000.00);

INSERT INTO orders (customer_id, order_number, order_status, payment_status, subtotal_amount, total_amount, billing_address, shipping_address)
VALUES (1, 'ORD-2023-0001', 'COMPLETED', 'PAID', 119.98, 119.98, '{"city": "New York", "street": "123 Main St"}', '{"city": "New York", "street": "123 Main St"}');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
VALUES (1, 1, 1, 29.99, 29.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
VALUES (1, 2, 1, 89.99, 89.99);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, new_state, ip_address)
VALUES ('system_admin', 'BULK_MIGRATION', 'multiple_tables', 0, '{"status": "success", "rows_inserted": 8}', '127.0.0.1')