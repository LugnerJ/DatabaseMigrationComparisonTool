DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_clerk;
DROP USER IF EXISTS app_auditor;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20) UNIQUE NOT NULL,
    budget NUMERIC(12, 2) CHECK (budget >= 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata JSON
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) CHECK (salary > 0.00),
    job_title VARCHAR(100) NOT NULL,
    is_manager BOOLEAN DEFAULT FALSE,
    performance_rating INT CHECK (performance_rating BETWEEN 1 AND 5),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    phone VARCHAR(30),
    fax VARCHAR(30),
    email VARCHAR(150) UNIQUE NOT NULL,
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    picture BYTEA,
    parent_category_id INT REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    supplier_name VARCHAR(150),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    units_in_stock INT NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    units_on_order INT NOT NULL DEFAULT 0 CHECK (units_on_order >= 0),
    reorder_level INT NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    product_details JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    freight NUMERIC(8, 2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(200),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending',
    payment_method VARCHAR(50)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 1.00),
    total_price NUMERIC(12, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data JSON,
    new_data JSON
);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments, employees, customers, categories, products, orders, order_items TO app_clerk;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_clerk;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_auditor;

REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_clerk;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_admin;

INSERT INTO departments (department_name, department_code, budget, metadata)
VALUES ('Executive Management', 'EXEC-001', 500000.00, '{"floor": 10, "building": "A"}');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, is_manager, performance_rating)
VALUES (1, 'Jane', 'Doe', 'jane.doe@company.com', '2020-01-15', 120000.00, 'Chief Executive Officer', TRUE, 5);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, email, credit_limit)
VALUES ('Global Logistics', 'John Smith', 'Director', '123 Main St', 'New York', 'USA', 'jsmith@globallogistics.com', 25000.00);

INSERT INTO categories (category_name, description)
VALUES ('Electronics', 'Electronic devices and accessories');

INSERT INTO products (category_id, product_name, supplier_name, unit_price, units_in_stock, product_details)
VALUES (1, 'Enterprise Server Rack', 'TechCorp', 2500.00, 15, '{"rack_units": 42, "power_supplies": 2}');

INSERT INTO orders (customer_id, employee_id, ship_name, ship_address, ship_city, ship_country, order_status, payment_method)
VALUES (1, 1, 'Global Logistics', '123 Main St', 'New York', 'USA', 'Processing', 'Credit Card');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_price)
VALUES (1, 1, 2500.00, 2, 0.05, 4750.00);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_data, new_data)
VALUES ('products', 'INSERT', 1, NULL, '{"product_name": "Enterprise Server Rack", "unit_price": 2500.00}');