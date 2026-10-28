DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;

CREATE TABLE product_categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    uuid UUID NOT NULL UNIQUE DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_tier VARCHAR(30) DEFAULT 'BRONze',
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    metadata JSON DEFAULT '{}'::json,
    is_verified BOOLEAN DEFAULT FALSE,
    CONSTRAINT email_format_check CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL,
    order_reference VARCHAR(64) NOT NULL UNIQUE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    subtotal_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    total_line_amount NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE inventory_items (
    inventory_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT,
    item_name VARCHAR(150) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    stock_quantity INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 5,
    unit_cost NUMERIC(10, 2) NOT NULL,
    retail_price NUMERIC(10, 2) NOT NULL,
    warehouse_location VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (category_id) REFERENCES product_categories(category_id)
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    actor_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INT,
    payload JSON DEFAULT '{}'::json,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;

INSERT INTO product_categories (category_code, category_name, description) 
VALUES ('ELEC', 'Electronics', 'Electronic devices and accessories');

INSERT INTO product_categories (category_code, category_name, description) 
VALUES ('HOME', 'Home & Kitchen', 'Household goods and kitchen appliances');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, is_verified) 
VALUES ('John', 'Doe', 'john.doe@example.com', '555-0192', 'GOLD', 150.50, TRUE);

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_tier, account_balance, is_verified) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0183', 'SILVER', 45.00, TRUE);

INSERT INTO inventory_items (category_id, item_name, sku, stock_quantity, reorder_threshold, unit_cost, retail_price, warehouse_location) 
VALUES (1, 'Wireless Mouse', 'EL-WM-001', 120, 15, 12.50, 29.99, 'WH-A1');

INSERT INTO inventory_items (category_id, item_name, sku, stock_quantity, reorder_threshold, unit_cost, retail_price, warehouse_location) 
VALUES (2, 'Stainless Steel Blender', 'HM-SB-042', 25, 5, 45.00, 89.99, 'WH-B2');

INSERT INTO orders (customer_id, order_reference, order_status, subtotal_amount, tax_amount, shipping_amount, total_amount, shipping_address, billing_address) 
VALUES (1, 'ORD-2023-9981', 'COMPLETED', 29.99, 2.40, 5.00, 37.39, '123 Elm St, Cityville', '123 Elm St, Cityville');

INSERT INTO order_items (order_id, product_name, sku, unit_price, quantity, total_line_amount, discount_applied) 
VALUES (1, 'Wireless Mouse', 'EL-WM-001', 29.99, 1, 29.99, 0.00);

INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, payload) 
VALUES ('system', 'INSERT', 'customers', 1, '{"source": "web_registration", "status": "success"}');

INSERT INTO audit_logs (actor_name, action_type, target_table, record_id, payload) 
VALUES ('system', 'INSERT', 'orders', 1, '{"source": "checkout_cart", "status": "processed"}')