DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS sales_representative;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_representative WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    loyalty_tier VARCHAR(30) NOT NULL DEFAULT 'BRONZE',
    account_balance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    metadata JSON,
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(250) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_grams INT,
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_details JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    max_capacity INT NOT NULL DEFAULT 1000,
    last_restocked_at TIMESTAMP WITH TIME ZONE,
    CONSTRAINT unique_product_warehouse UNIQUE (product_id, warehouse_code)
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_reference VARCHAR(64) NOT NULL UNIQUE,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_amount NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    item_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE'
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    target_record_id INT,
    log_details JSON
);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO inventory_manager;
GRANT CONNECT ON DATABASE postgres TO sales_representative;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE inventory, products, categories TO inventory_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;

GRANT SELECT, INSERT, UPDATE ON TABLE customers, orders, order_items TO sales_representative;
GRANT SELECT ON TABLE products, categories, inventory TO sales_representative;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_representative;

REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM inventory_manager;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM sales_representative;
GRANT SELECT ON TABLE audit_logs TO migration_admin;

INSERT INTO categories (category_code, category_name, description) 
VALUES ('ELEC', 'Electronics', 'Electronic devices and accessories');

INSERT INTO categories (category_code, category_name, description) 
VALUES ('BOOK', 'Books', 'Physical and electronic books');

INSERT INTO products (sku, product_name, category_id, unit_price, cost_price, weight_grams)
VALUES ('ELEC-001', 'Super Widget 3000', 1, 299.99, 150.00, 450);

INSERT INTO products (sku, product_name, category_id, unit_price, cost_price, weight_grams)
VALUES ('BOOK-001', 'Advanced PostgreSQL Migrations', 2, 49.99, 20.00, 700);

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, quantity_reserved, reorder_threshold, max_capacity)
VALUES (1, 'WH-EAST', 150, 10, 20, 500);

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, quantity_reserved, reorder_threshold, max_capacity)
VALUES (2, 'WH-WEST', 300, 5, 50, 1000);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance)
VALUES ('John', 'Doe', 'john.doe.migration.test@example.com', '+15550199', 'GOLD', 1250.50);

INSERT INTO orders (order_reference, customer_id, order_status, shipping_address, billing_address, subtotal_amount, tax_amount, shipping_amount, total_amount)
VALUES ('ORD-2026-0001', 1, 'COMPLETED', '123 Main St, Cityville', '123 Main St, Cityville', 299.99, 24.00, 15.00, 338.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price)
VALUES (1, 1, 1, 299.99, 299.99);

INSERT INTO audit_logs (actor_name, action_type, target_table, target_record_id, log_details)
VALUES ('migration_admin', 'INITIALIZE', 'categories', 1, '{"status": "success", "notes": "Initial migration seed completed"}');