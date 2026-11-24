DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2) NOT NULL CHECK (budget >= 0.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(20) UNIQUE NOT NULL,
    notes TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0.00),
    commission_pct NUMERIC(3, 2) DEFAULT 0.00,
    job_title VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_full_time BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    address_line1 VARCHAR(200) NOT NULL,
    address_line2 VARCHAR(200),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_preferred BOOLEAN DEFAULT FALSE,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INTEGER NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    units_on_order INTEGER NOT NULL DEFAULT 0 CHECK (units_on_order >= 0),
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_fee NUMERIC(10, 2) DEFAULT 0.00,
    taxes NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address VARCHAR(200) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    is_paid BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    line_total NUMERIC(12, 2) NOT NULL CHECK (line_total >= 0.00),
    fulfillment_status VARCHAR(50) DEFAULT 'Unfulfilled',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    session_info TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO departments (department_name, location, budget, department_code, notes) 
VALUES ('Executive Management', 'New York', 1000000.00, 'EXEC-01', 'Board of directors and executive suite');

INSERT INTO departments (department_name, location, budget, department_code, notes) 
VALUES ('Research and Development', 'Boston', 750000.00, 'RD-02', 'Core product development and innovation');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, is_full_time)
VALUES (1, 'Jane', 'Doe', 'jane.doe@example.com', '555-0100', '2020-01-15', 120000.00, 'Chief Executive Officer', TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, job_title, manager_id, is_full_time)
VALUES (2, 'John', 'Smith', 'john.smith@example.com', '555-0200', '2021-03-01', 85000.00, 'Lead Researcher', 1, TRUE);

INSERT INTO categories (category_name, description, display_order)
VALUES ('Electronics', 'Devices, gadgets, and electronic components', 1);

INSERT INTO categories (category_name, parent_category_id, description, display_order)
VALUES ('Microcontrollers', 1, 'Programmable microcontrollers and development boards', 1);

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, reorder_level, weight_kg, dimensions)
VALUES (2, 'Advanced Microcontroller X', 'MCX-9988-V1', 49.99, 150, 20, 0.050, '5x3x1 cm');

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, phone, address_line1, city, postal_code, country, credit_limit, is_preferred, loyalty_points)
VALUES ('Acme Corp', 'Road', 'Runner', 'roadrunner@acmecorp.test', '555-9999', '123 Desert Way', 'Phoenix', '85001', 'USA', 5000.00, TRUE, 250);

INSERT INTO orders (customer_id, employee_id, required_date, status, shipping_fee, taxes, discount_amount, total_amount, shipping_address, shipping_city, shipping_postal_code, shipping_country, payment_method, is_paid, notes)
VALUES (1, 2, CURRENT_TIMESTAMP + INTERVAL '7 days', 'Processing', 15.00, 4.00, 0.00, 68.99, '123 Desert Way', 'Phoenix', '85001', 'USA', 'Credit Card', TRUE, 'Express shipping requested');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, line_total, fulfillment_status)
VALUES (1, 1, 49.99, 1, 0.00, 49.99, 'Processing');

INSERT INTO audit_logs (table_name, record_id, action_type, performed_by, old_values, new_values, ip_address, session_info)
VALUES ('orders', 1, 'INSERT', 'migration_admin', NULL, 'New order created with ID 1', '127.0.0.1', 'CLI Migration Session');