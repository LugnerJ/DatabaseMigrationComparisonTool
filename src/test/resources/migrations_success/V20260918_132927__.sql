DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS store_manager;
DROP USER IF EXISTS store_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER store_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER store_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE products (
    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 5,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    attributes JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    birth_date DATE,
    loyalty_points INT DEFAULT 0,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    preferred_language VARCHAR(10) DEFAULT 'en',
    preferences JSON DEFAULT '{}'::json,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE employees (
    employee_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manager_id INT REFERENCES employees(employee_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    department VARCHAR(100),
    salary NUMERIC(12, 2),
    commission_pct NUMERIC(4, 2),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    shipping_cost NUMERIC(8, 2) DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) DEFAULT 0.00,
    discount_total NUMERIC(8, 2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    order_notes TEXT
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.00,
    fulfillment_status VARCHAR(30) DEFAULT 'Unfulfilled',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_data JSON DEFAULT NULL,
    new_data JSON DEFAULT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE categories ADD COLUMN external_code VARCHAR(50);
ALTER TABLE products ADD COLUMN promotion_tag VARCHAR(50);
ALTER TABLE customers ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE orders ADD COLUMN internal_approval_code VARCHAR(50);
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(50);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO store_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO store_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM store_manager;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM store_analyst;
REVOKE INSERT, UPDATE, DELETE ON customers FROM store_analyst;
REVOKE INSERT, UPDATE, DELETE ON orders FROM store_analyst;

INSERT INTO categories (category_name, description, metadata) 
VALUES ('Electronics', 'Devices, gadgets and electronic components', '{"department": "Tech", "priority": 1}'::json);

INSERT INTO categories (category_name, description, metadata) 
VALUES ('Books', 'Paperbacks, hardcovers, and digital publications', '{"department": "Media", "priority": 2}'::json);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, weight_kg, dimensions) 
VALUES (1, 'ELEC-001-XYZ', 'Wireless Noise-Canceling Headphones', 199.99, 150, 0.350, '20x18x8 cm');

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, weight_kg, dimensions) 
VALUES (2, 'BOOK-002-ABC', 'Advanced Database Migrations in Practice', 49.99, 500, 0.850, '24x16x3 cm');

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, preferences) 
VALUES ('John', 'Doe', 'john.doe.migration@example.com', '+1-555-0199', 125, '{"newsletter": true, "theme": "dark"}'::json);

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department, salary) 
VALUES ('Jane', 'Smith', 'jane.smith.manager@example.com', '2021-06-15', 'Store Manager', 'Management', 85000.00);

INSERT INTO orders (customer_id, employee_id, status, shipping_address, billing_address, shipping_cost, payment_method, internal_approval_code) 
VALUES (1, 1, 'Completed', '123 Main St, Cityville', '123 Main St, Cityville', 15.00, 'Credit Card', 'APP-998877');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, warehouse_location) 
VALUES (1, 1, 1, 199.99, 0.00, 'Warehouse-A-Rack-3');

INSERT INTO audit_logs (table_name, record_id, action_type, new_data, client_ip) 
VALUES ('orders', 1, 'INSERT', '{"order_id": 1, "status": "Completed"}'::json, '192.168.1.50')