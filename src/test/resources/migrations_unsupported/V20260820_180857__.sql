CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    department VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30),
    region_id INTEGER REFERENCES regions(region_id),
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    loyalty_points INTEGER DEFAULT 0,
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_preferred BOOLEAN DEFAULT FALSE
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    is_featured BOOLEAN DEFAULT FALSE,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    sku VARCHAR(60) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(100),
    ship_address TEXT,
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'Pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 3) DEFAULT 0.000,
    line_total NUMERIC(14, 2) GENERATED ALWAYS AS ((unit_price * quantity) * (1.000 - discount)) STORED
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO reporting_user;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO regions (region_code, region_name, tax_rate, is_active) VALUES 
('NA-US', 'North America United States', 0.0725, TRUE),
('EU-DE', 'Europe Germany', 0.1900, TRUE),
('AP-JP', 'Asia Pacific Japan', 0.1000, TRUE);

INSERT INTO employees (first_name, last_name, email, phone, hire_date, salary, department, is_active) VALUES 
('Alice', 'Smith', 'alice.smith@company.com', '555-0101', '2020-01-15', 85000.00, 'Sales', TRUE),
('Bob', 'Jones', 'bob.jones@company.com', '555-0102', '2019-05-20', 92000.00, 'Management', TRUE),
('Charlie', 'Brown', 'charlie.brown@company.com', '555-0103', '2021-03-10', 64000.00, 'Support', TRUE);

UPDATE employees SET manager_id = 2 WHERE employee_id IN (1, 3);

INSERT INTO customers (company_name, contact_name, contact_title, email, phone, region_id, credit_limit, loyalty_points, is_preferred) VALUES 
('Acme Corp', 'John Doe', 'Purchasing Agent', 'jdoe@acmecorp.com', '555-1111', 1, 15000.00, 450, TRUE),
('Globex Corporation', 'Jane Roe', 'Director', 'jroe@globex.com', '555-2222', 2, 25000.00, 1200, TRUE),
('Initech', 'Peter Gibbons', 'Developer', 'pgibbons@initech.com', '555-3333', 1, 5000.00, 50, FALSE);

INSERT INTO categories (category_name, description, is_featured, display_order) VALUES 
('Electronics', 'Gadgets, devices, and electronic components', TRUE, 1),
('Books', 'Physical and electronic books', FALSE, 2),
('Office Supplies', 'Paper, pens, and desk organization tools', FALSE, 3);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, units_on_order, reorder_level, discontinued, weight_kg, sku) VALUES 
('Wireless Mechanical Keyboard', 1, 89.99, 150, 20, 15, FALSE, 1.200, 'ELEC-KEY-001'),
('Ergonomic Optical Mouse', 1, 45.50, 200, 50, 25, FALSE, 0.250, 'ELEC-MSE-002'),
('SQL Performance Tuning Guide', 2, 59.99, 80, 10, 10, FALSE, 0.850, 'BOOK-SQL-001'),
('Heavy Duty Stapler', 3, 15.25, 300, 0, 40, FALSE, 0.500, 'OFF-STP-001');

INSERT INTO orders (customer_id, employee_id, freight, ship_name, ship_address, ship_city, ship_region, ship_postal_code, ship_country, order_status) VALUES 
(1, 1, 12.50, 'Acme Corp Receiving', '123 Industrial Way', 'Metropolis', 'NY', '10001', 'USA', 'Shipped'),
(2, 1, 45.00, 'Globex Logistics', '456 Tech Park', 'Berlin', 'BE', '10115', 'Germany', 'Processing'),
(3, 3, 5.00, 'Initech Office', '789 Software Blvd', 'Austin', 'TX', '78701', 'USA', 'Delivered');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 89.99, 2, 0.050),
(1, 2, 45.50, 1, 0.000),
(2, 3, 59.99, 5, 0.100),
(3, 4, 15.25, 3, 0.000);

INSERT INTO audit_log (table_name, operation_type, record_id, old_data, new_data) VALUES 
('regions', 'INSERT', 1, NULL, 'Region NA-US created'),
('regions', 'INSERT', 2, NULL, 'Region EU-DE created'),
('regions', 'INSERT', 3, NULL, 'Region AP-JP created');

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN promotion_price NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN middle_initial VARCHAR(5);