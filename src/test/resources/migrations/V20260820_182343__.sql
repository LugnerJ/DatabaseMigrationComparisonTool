DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(12, 2) CHECK (budget >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metadata JSON DEFAULT '{}'::json
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(10, 2) CHECK (salary > 0),
    is_active BOOLEAN DEFAULT TRUE,
    skills TEXT[],
    performance_score INT CHECK (performance_score BETWEEN 1 AND 10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    units_in_stock INT NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    weight_kg NUMERIC(6, 2),
    specifications JSON DEFAULT '{}'::json,
    discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    phone VARCHAR(50),
    fax VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    credit_limit NUMERIC(10, 2) DEFAULT 1000.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via VARCHAR(50),
    freight NUMERIC(8, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    order_status VARCHAR(30) DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    quantity INT NOT NULL CHECK (quantity > 0),
    discount NUMERIC(4, 2) DEFAULT 0.00 CHECK (discount >= 0 AND discount <= 1)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload JSON DEFAULT '{}'::json
);

INSERT INTO departments (department_name, budget, metadata) VALUES 
('Engineering', 1500000.00, '{"location": "Building A", "tier": 1}'::json),
('Sales', 800000.00, '{"location": "Building B", "tier": 2}'::json),
('Human Resources', 300000.00, '{"location": "Building C", "tier": 3}'::json);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, skills, performance_score) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@example.com', '2021-06-15', 95000.00, ARRAY['PostgreSQL', 'Python', 'Docker'], 9),
(1, 'Bob', 'Jones', 'bob.jones@example.com', '2022-01-10', 85000.00, ARRAY['Java', 'Spring', 'Kubernetes'], 8),
(2, 'Charlie', 'Brown', 'charlie.brown@example.com', '2020-11-05', 72000.00, ARRAY['Negotiation', 'CRM', 'Salesforce'], 7),
(3, 'Diana', 'Prince', 'diana.prince@example.com', '2019-03-20', 65000.00, ARRAY['Recruiting', 'Conflict Resolution'], 9);

INSERT INTO categories (category_name, description) VALUES 
('Electronics', 'Gadgets, computers, and electronic devices'),
('Books', 'Technical and non-technical literature'),
('Office Supplies', 'Paper, pens, and desk organization tools');

INSERT INTO products (category_id, product_name, sku, unit_price, units_in_stock, weight_kg, specifications) VALUES 
(1, 'Mechanical Keyboard', 'ELEC-KEY-001', 129.99, 150, 1.20, '{"switches": "brown", "backlit": "RGB"}'::json),
(1, 'Wireless Mouse', 'ELEC-MOU-002', 49.99, 300, 0.25, '{"dpi": 4000, "battery": "AA"}'::json),
(2, 'PostgreSQL 16 Internals', 'BOOK-PG-001', 59.99, 75, 0.80, '{"pages": 550}'::json),
(3, 'Ergonomic Chair', 'OFF-CHR-001', 249.99, 40, 15.50, '{"material": "mesh", "adjustable": true}'::json);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, country, email, credit_limit) VALUES 
('Acme Corp', 'John Doe', 'Purchasing Manager', '123 Main St', 'Metropolis', 'USA', 'jdoe@acmecorp.com', 5000.00),
('Globex Corporation', 'Jane Smith', 'Director', '456 Market St', 'Gotham', 'USA', 'jsmith@globex.com', 10000.00),
('Initech', 'Peter Gibbons', 'Developer', '789 Industrial Pkwy', 'Austin', 'USA', 'pgibbons@initech.com', 2500.00);

INSERT INTO orders (customer_id, employee_id, order_date, required_date, ship_via, freight, ship_name, ship_address, ship_city, ship_country, order_status) VALUES 
(1, 3, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '2 days', 'FedEx', 25.50, 'Acme Corp', '123 Main St', 'Metropolis', 'USA', 'PROCESSING'),
(2, 3, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '5 days', 'UPS', 15.00, 'Globex Corporation', '456 Market St', 'Gotham', 'USA', 'PENDING'),
(3, 1, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '3 days', 'DHL', 45.00, 'Initech', '789 Industrial Pkwy', 'Austin', 'USA', 'COMPLETED');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 129.99, 2, 0.05),
(1, 2, 49.99, 1, 0.00),
(2, 4, 249.99, 1, 0.10),
(3, 3, 59.99, 3, 0.15);

INSERT INTO audit_logs (table_name, operation, record_id, payload) VALUES 
('orders', 'INSERT', 1, '{"status": "PROCESSING", "total": 309.47}'::json),
('orders', 'INSERT', 2, '{"status": "PENDING", "total": 224.99}'::json),
('orders', 'INSERT', 3, '{"status": "COMPLETED", "total": 152.97}'::json);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE departments OWNER TO migration_admin;
ALTER TABLE employees OWNER TO migration_admin;
ALTER TABLE categories OWNER TO migration_admin;
ALTER TABLE products OWNER TO migration_admin;
ALTER TABLE customers OWNER TO migration_admin;
ALTER TABLE orders OWNER TO migration_admin;
ALTER TABLE order_items OWNER TO migration_admin;
ALTER TABLE audit_logs OWNER TO migration_admin;

SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders