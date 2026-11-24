DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    salary NUMERIC(12, 2) NOT NULL,
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON NOT NULL DEFAULT '{}',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(150) NOT NULL,
    contact_title VARCHAR(100),
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    fax VARCHAR(50),
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    preferences JSON NOT NULL DEFAULT '{}'
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA,
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INT NOT NULL DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    quantity_per_unit VARCHAR(100),
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_details JSON NOT NULL DEFAULT '{}',
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP NOT NULL,
    shipped_date TIMESTAMP,
    ship_via INT,
    freight NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    ship_name VARCHAR(150) NOT NULL,
    ship_address TEXT NOT NULL,
    ship_city VARCHAR(100) NOT NULL,
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    total_line_amount NUMERIC(14, 2),
    fulfillment_status VARCHAR(30) NOT NULL DEFAULT 'UNFULFILLED',
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

INSERT INTO employees (first_name, last_name, email, salary, department, metadata)
VALUES 
('John', 'Doe', 'john.doe@company.com', 75000.00, 'Engineering', '{"level": "Senior", "remote": true}'),
('Jane', 'Smith', 'jane.smith@company.com', 82000.00, 'Management', '{"level": "Lead", "remote": false}');

INSERT INTO customers (company_name, contact_name, address, city, country, phone, credit_limit, preferences)
VALUES 
('Global Tech', 'Alice Johnson', '123 Tech Way', 'San Francisco', 'USA', '555-0199', 15000.00, '{"newsletter": true, "theme": "dark"}'),
('Acme Corp', 'Bob Builder', '456 Industrial Pkwy', 'Chicago', 'USA', '555-0144', 5000.00, '{"newsletter": false, "theme": "light"}');

INSERT INTO categories (category_name, description, display_order)
VALUES 
('Electronics', 'Devices, gadgets and components', 1),
('Office Supplies', 'Paper, pens, and desk organization', 2);

INSERT INTO products (product_name, category_id, quantity_per_unit, unit_price, units_in_stock, product_details)
VALUES 
('Wireless Mechanical Keyboard', 1, '1 piece', 89.99, 150, '{"weight_g": 850, "wireless": true, "battery_life_days": 30}'),
('Ergonomic Office Chair', 2, '1 piece', 249.99, 45, '{"weight_g": 14500, "material": "mesh", "adjustable": true}');

INSERT INTO orders (customer_id, employee_id, required_date, ship_name, ship_address, ship_city, ship_country, order_status)
VALUES 
(1, 1, CURRENT_TIMESTAMP + INTERVAL '7 days', 'Global Tech', '123 Tech Way', 'San Francisco', 'USA', 'PROCESSING'),
(2, 2, CURRENT_TIMESTAMP + INTERVAL '5 days', 'Acme Corp', '456 Industrial Pkwy', 'Chicago', 'USA', 'COMPLETED');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_line_amount, fulfillment_status)
VALUES 
(1, 1, 89.99, 2, 0.10, (89.99 * 2) * (1.00 - 0.10), 'FULFILLED'),
(2, 2, 249.99, 1, 0.00, (249.99 * 1) * (1.00 - 0.00), 'FULFILLED');

INSERT INTO audit_logs (table_name, operation_type, record_id, new_values)
VALUES 
('employees', 'INSERT', 1, '{"first_name": "John", "last_name": "Doe", "email": "john.doe@company.com"}'),
('employees', 'INSERT', 2, '{"first_name": "Jane", "last_name": "Smith", "email": "jane.smith@company.com"}')