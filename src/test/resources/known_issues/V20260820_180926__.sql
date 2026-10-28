DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    employment_type VARCHAR(50) DEFAULT 'FULL_TIME',
    metadata JSON DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_visible BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    weight_kg NUMERIC(8, 3),
    specifications JSON DEFAULT '{}',
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    customer_identifier VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    internal_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_username VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    record_id INT,
    old_data JSON,
    new_data JSON,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;

GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (department_code, department_name, budget) 
VALUES ('ENG-01', 'Software Engineering', 1250000.00);

INSERT INTO departments (department_code, department_name, budget) 
VALUES ('SAL-01', 'Global Sales', 850000.00);

INSERT INTO departments (department_code, department_name, budget) 
VALUES ('HR-01', 'Human Resources', 300000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, metadata)
VALUES (1, 'Alice', 'Smith', 'alice.smith@enterprise.local', '2021-03-15', 95000.00, '{"level": "Senior", "remote": true}');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, metadata)
VALUES (2, 'Bob', 'Jones', 'bob.jones@enterprise.local', '2022-06-01', 75000.00, '{"level": "Mid", "remote": false}');

INSERT INTO categories (category_name, description, display_order)
VALUES ('Electronics', 'Electronic devices and accessories', 1);

INSERT INTO categories (parent_category_id, category_name, description, display_order)
VALUES (1, 'Computers', 'Laptops, desktops, and servers', 1);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, weight_kg, specifications)
VALUES (2, 'COMP-LAP-001', 'Enterprise Ultrabook 14', 1200.50, 45, 1.450, '{"ram": "32GB", "storage": "1TB SSD", "cpu": "Octa-Core"}');

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, weight_kg, specifications)
VALUES (2, 'COMP-DESK-002', 'Workstation Tower Pro', 2450.00, 12, 12.500, '{"ram": "64GB", "storage": "2TB SSD", "gpu": "RTX 4080"}');

INSERT INTO orders (employee_id, customer_identifier, order_status, shipping_address, billing_address, tax_amount, shipping_cost, total_amount, internal_notes)
VALUES (2, 'CUST-9921', 'COMPLETED', '123 Market St, Cityville', '123 Market St, Cityville', 150.05, 25.00, 1375.55, 'Fast track delivery requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, line_total)
VALUES (1, 1, 1, 1200.50, 0.00, 1200.50);

INSERT INTO audit_logs (actor_username, action_type, target_table, record_id, new_data)
VALUES ('migration_admin', 'INSERT', 'departments', 1, '{"department_code": "ENG-01", "department_name": "Software Engineering"}');

INSERT INTO audit_logs (actor_username, action_type, target_table, record_id, new_data)
VALUES ('migration_admin', 'INSERT', 'employees', 1, '{"email": "alice.smith@enterprise.local"}')