DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employee_profiles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(20) UNIQUE NOT NULL,
    budget NUMERIC(12, 2) DEFAULT 0.00 CHECK (budget >= 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(10, 2) NOT NULL,
    metadata JSON DEFAULT '{}'::json,
    skills TEXT[] DEFAULT ARRAY[]::TEXT[],
    rating INT DEFAULT 3 CHECK (rating BETWEEN 1 AND 5),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address_line1 VARCHAR(200),
    address_line2 VARCHAR(200),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'USA',
    credit_limit NUMERIC(12, 2) DEFAULT 5000.00,
    is_preferred BOOLEAN DEFAULT FALSE,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(60) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INT NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    reorder_level INT DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    dimensions JSON DEFAULT '{"length": 0, "width": 0, "height": 0}'::json,
    tags TEXT[] DEFAULT ARRAY[]::TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employee_profiles(profile_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(30) DEFAULT 'Pending',
    shipping_address_line1 VARCHAR(200),
    shipping_city VARCHAR(100),
    shipping_country VARCHAR(100),
    freight_charge NUMERIC(8, 2) DEFAULT 0.00,
    tax_amount NUMERIC(8, 2) DEFAULT 0.00,
    discount_total NUMERIC(8, 2) DEFAULT 0.00,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount_percentage >= 0.00 AND discount_percentage <= 100.00),
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS ((unit_price * quantity) * (1.0 - (discount_percentage / 100.0))) STORED
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details JSON DEFAULT '{}'::json
);

CREATE INDEX idx_employee_department ON employee_profiles(department_id);
CREATE INDEX idx_employee_email ON employee_profiles(email);
CREATE INDEX idx_customer_email ON customers(contact_email);
CREATE INDEX idx_product_category ON products(category_id);
CREATE INDEX idx_product_sku ON products(sku);
CREATE INDEX idx_order_customer ON orders(customer_id);
CREATE INDEX idx_order_employee ON orders(employee_id);
CREATE INDEX idx_order_date ON orders(order_date);
CREATE INDEX idx_order_item_order ON order_items(order_id);
CREATE INDEX idx_order_item_product ON order_items(product_id);
CREATE INDEX idx_audit_log_table ON audit_logs(table_name);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;