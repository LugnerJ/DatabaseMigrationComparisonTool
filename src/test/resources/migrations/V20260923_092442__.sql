DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS migration_reporting_user;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    description TEXT,
    office_location VARCHAR(150),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'United States',
    phone_number VARCHAR(50),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    mobile_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL DEFAULT 30000.00,
    commission_pct NUMERIC(4, 2) DEFAULT 0.00,
    manager_id INT REFERENCES employees(emp_id),
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE customers (
    cust_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(30),
    fax VARCHAR(30),
    billing_address TEXT NOT NULL,
    billing_city VARCHAR(50) NOT NULL,
    billing_region VARCHAR(50),
    billing_postal_code VARCHAR(20) NOT NULL,
    billing_country VARCHAR(50) NOT NULL,
    shipping_address TEXT,
    shipping_city VARCHAR(50),
    shipping_region VARCHAR(50),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(50),
    loyalty_points INT DEFAULT 0,
    tax_identifier VARCHAR(50),
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE categories (
    cat_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    picture_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    prod_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    cat_id INT REFERENCES categories(cat_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    cost_price NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    units_in_stock INT NOT NULL DEFAULT 0,
    units_on_order INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    added_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    cust_id INT REFERENCES customers(cust_id),
    emp_id INT REFERENCES employees(emp_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    required_date DATE,
    shipped_date DATE,
    ship_via_company VARCHAR(100),
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address TEXT,
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50),
    payment_method VARCHAR(50),
    transaction_id VARCHAR(100),
    order_status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(order_id),
    prod_id INT REFERENCES products(prod_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (order_id, prod_id)
);

ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(6, 2);
ALTER TABLE customers ADD COLUMN prefers_newsletter BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_employees_dept ON employees(dept_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_customers_country ON customers(billing_country);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_cust ON orders(cust_id);
CREATE INDEX idx_orders_emp ON orders(emp_id);
CREATE INDEX idx_order_items_prod ON order_items(prod_id);
CREATE INDEX idx_departments_active ON departments(is_active);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reporting_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reporting_user;