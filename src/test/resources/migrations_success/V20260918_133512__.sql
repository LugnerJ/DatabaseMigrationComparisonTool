DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS migration_admin_usr;
DROP USER IF EXISTS reporting_usr;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin_usr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_usr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2) DEFAULT 0.00,
    job_title VARCHAR(100) NOT NULL,
    is_manager BOOLEAN NOT NULL DEFAULT FALSE,
    profile_data JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200),
    contact_first_name VARCHAR(100) NOT NULL,
    contact_last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(30) NOT NULL,
    country VARCHAR(100) NOT NULL,
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 1000.00,
    preferences JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INTEGER REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_featured BOOLEAN NOT NULL DEFAULT FALSE,
    display_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(250) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_attributes JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    freight NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    shipping_address VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    payment_details JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO reporting_usr;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_usr;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON departments FROM reporting_usr;
GRANT SELECT ON departments TO reporting_usr;

INSERT INTO departments (department_code, department_name, budget, metadata)
VALUES ('ENG-01', 'Engineering & Development', 1250000.00, '{"location": "Building A", "floor": 3}'::json);

INSERT INTO departments (department_code, department_name, budget, metadata)
VALUES ('SAL-01', 'Global Sales & Marketing', 850000.00, '{"location": "Building B", "floor": 1}'::json);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, is_manager, profile_data)
VALUES (1, 'Alice', 'Smith', 'alice.smith@company.com', 95000.00, 'Lead Architect', TRUE, '{"skills": ["PostgreSQL", "Java", "Python"]}'::json);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title, is_manager, profile_data)
VALUES (2, 'Bob', 'Jones', 'bob.jones@company.com', 75000.00, 'Senior Account Manager', FALSE, '{"skills": ["Negotiation", "CRM", "Salesforce"]}'::json);

INSERT INTO customers (company_name, contact_first_name, contact_last_name, email, address_line1, city, postal_code, country, credit_limit, preferences)
VALUES ('Acme Corp', 'Roadrunner', 'Bird', 'contact@acmecorp.com', '123 Desert Way', 'Phoenix', '85001', 'USA', 15000.00, '{"newsletter": true, "theme": "dark"}'::json);

INSERT INTO categories (category_name, description, is_featured, display_order)
VALUES ('Electronics', 'Electronic devices and accessories', TRUE, 10);

INSERT INTO products (category_id, sku, product_name, unit_price, units_in_stock, product_attributes)
VALUES (1, 'ELEC-9988', 'Enterprise Server 1U', 2499.99, 15, '{"brand": "PowerEdge", "warranty_years": 3}'::json);

INSERT INTO orders (customer_id, employee_id, status, freight, shipping_address, shipping_city, shipping_country, payment_details)
VALUES (1, 2, 'COMPLETED', 45.00, '123 Desert Way', 'Phoenix', 'USA', '{"method": "CREDIT_CARD", "card_last4": "4242"}'::json);

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount, total_price)
VALUES (1, 1, 2499.99, 2, 0.05, 4749.98);

INSERT INTO audit_logs (table_name, record_id, action_type, new_values)
VALUES ('products', 1, 'INSERT', '{"sku": "ELEC-9988", "product_name": "Enterprise Server 1U"}'::json);

SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM customers;
SELECT count(*) FROM categories;
SELECT count(*) FROM products;
SELECT count(*) FROM orders;
SELECT count(*) FROM order_items;
SELECT count(*) FROM audit_logs