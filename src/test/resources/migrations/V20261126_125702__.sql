DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE categories (
    cat_id SERIAL PRIMARY KEY,
    cat_name VARCHAR(100),
    description TEXT
);

CREATE TABLE products (
    prod_id SERIAL PRIMARY KEY,
    prod_name VARCHAR(200),
    cat_id INTEGER REFERENCES categories(cat_id),
    price NUMERIC(12, 2),
    stock_count INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE customers (
    cust_id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    cust_id INTEGER REFERENCES customers(cust_id),
    order_date TIMESTAMP,
    total_amount NUMERIC(12, 2),
    status VARCHAR(20)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    prod_id INTEGER REFERENCES products(prod_id),
    quantity INTEGER,
    unit_price NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'London', 300000.00);
INSERT INTO employees (first_name, last_name, dept_id, hire_date, salary, status) VALUES ('John', 'Doe', 1, '2023-01-15', 85000, 'Active');
INSERT INTO categories (cat_name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO products (prod_name, cat_id, price, stock_count) VALUES ('Laptop', 1, 1200.00, 50);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE products ADD COLUMN discount_percent INTEGER;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE categories ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE customers ADD COLUMN mailing_opt_in BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE categories ADD COLUMN parent_cat_id INTEGER;
ALTER TABLE order_items ADD COLUMN discount_applied BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE order_items ADD COLUMN shipment_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE products ADD COLUMN weight_grams NUMERIC(10, 2);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE customers ADD COLUMN account_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE orders ADD COLUMN estimated_delivery TIMESTAMP;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE categories ADD COLUMN is_visible BOOLEAN;
ALTER TABLE order_items ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE order_items ADD COLUMN fulfillment_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE orders ADD COLUMN currency VARCHAR(5);
ALTER TABLE customers ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE order_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE products ADD COLUMN barcode VARCHAR(100);
ALTER TABLE orders ADD COLUMN cancel_reason TEXT;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN region_head VARCHAR(100);
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE order_items ADD COLUMN expiry_date DATE;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20)