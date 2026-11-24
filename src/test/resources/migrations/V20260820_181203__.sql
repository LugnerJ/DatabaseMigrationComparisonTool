DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_auditor;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    commission_pct NUMERIC(4, 2) DEFAULT 0.00,
    job_title VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    is_full_time BOOLEAN DEFAULT TRUE,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_sku VARCHAR(64) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 5,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_info JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    customer_name VARCHAR(150) NOT NULL,
    customer_email VARCHAR(150) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    order_status VARCHAR(30) DEFAULT 'PENDING' NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    freight_charge NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    payment_reference VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_applied NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSON,
    new_data JSON,
    ip_address VARCHAR(45)
);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments, employees, categories, products, orders, order_items TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_auditor;

REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_user;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_admin;
GRANT INSERT ON audit_logs TO app_admin;

INSERT INTO departments (department_name, location, budget, internal_code) 
VALUES ('Executive', 'New York', 2500000.00, 'DEPT-EXEC');

INSERT INTO departments (department_name, location, budget, internal_code) 
VALUES ('Research & Development', 'San Francisco', 5000000.00, 'DEPT-RD');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title)
VALUES (1, 'Jane', 'Doe', 'jane.doe@enterprise.com', '2020-01-15', 150000.00, 'Chief Executive Officer');

INSERT INTO categories (category_name, description) 
VALUES ('Electronics', 'Devices, gadgets, and electronic components');

INSERT INTO products (category_id, product_sku, product_name, unit_price, units_in_stock)
VALUES (1, 'ELEC-LAP-001', 'Enterprise Laptop 15-inch', 1200.00, 50);

INSERT INTO orders (employee_id, customer_name, customer_email, shipping_address, billing_address, total_amount, tax_amount, freight_charge)
VALUES (1, 'Acme Corporation', 'purchasing@acme.com', '123 Industrial Way, Chicago, IL', '123 Industrial Way, Chicago, IL', 1200.00, 96.00, 25.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total)
VALUES (1, 1, 1, 1200.00, 1200.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, new_data)
VALUES ('products', 'INSERT', 1, '{"product_sku": "ELEC-LAP-001", "product_name": "Enterprise Laptop 15-inch"}')