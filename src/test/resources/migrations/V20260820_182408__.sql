DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS data_entry_clerk;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS regions;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    country_name VARCHAR(100) NOT NULL DEFAULT 'United States',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2),
    manager_id INTEGER,
    region_id INTEGER REFERENCES regions(region_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(250) NOT NULL,
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    fax VARCHAR(30),
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 10000.00,
    region_id INTEGER REFERENCES regions(region_id),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    supplier_name VARCHAR(150) NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE NOT NULL,
    shipped_date TIMESTAMP WITH TIME ZONE,
    ship_via VARCHAR(50) NOT NULL,
    freight_charge NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    ship_name VARCHAR(150) NOT NULL,
    ship_address VARCHAR(250) NOT NULL,
    ship_city VARCHAR(100) NOT NULL,
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(4, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO regions (region_code, region_name, country_name) VALUES 
('NA-EAST', 'North America East', 'United States'),
('NA-WEST', 'North America West', 'United States'),
('EU-CENTRAL', 'Europe Central', 'Germany'),
('APAC-EAST', 'Asia Pacific East', 'Japan');

INSERT INTO employees (first_name, last_name, email, phone_number, salary, region_id) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', 75000.00, 1),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '555-0102', 82000.00, 2),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', 68000.00, 3),
('Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', 95000.00, 4);

INSERT INTO categories (category_name, description, display_order) VALUES 
('Electronics', 'Electronic devices and accessories', 1),
('Office Supplies', 'Paper, pens, and desk organization', 2),
('Furniture', 'Desks, chairs, and filing cabinets', 3);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, postal_code, country, phone, credit_limit, region_id) VALUES 
('Acme Corporation', 'John Doe', 'Procurement Manager', '123 Main St', 'New York', '10001', 'United States', '555-1000', 50000.00, 1),
('Globex Corporation', 'Jane Smith', 'Director of Operations', '456 Market St', 'San Francisco', '94105', 'United States', '555-2000', 75000.00, 2),
('Initech LLC', 'Peter Gibbons', 'Software Engineer', '789 Tech Rd', 'Austin', '78701', 'United States', '555-3000', 25000.00, 1);

INSERT INTO products (product_name, category_id, unit_price, units_in_stock, supplier_name, weight_kg) VALUES 
('UltraWide Monitor 34"', 1, 499.99, 150, 'TechCorp Inc', 8.500),
('Mechanical Keyboard', 1, 89.99, 300, 'Peripherals Ltd', 1.200),
('Ergonomic Office Chair', 3, 299.99, 75, 'Furniture Solutions', 18.000),
('A4 Printer Paper (Box)', 2, 35.50, 1000, 'Paper Goods Co', 12.000);

INSERT INTO orders (customer_id, employee_id, required_date, ship_via, ship_name, ship_address, ship_city, ship_country, order_status) VALUES 
(1, 1, CURRENT_TIMESTAMP + INTERVAL '7 days', 'FedEx', 'Acme Corporation', '123 Main St', 'New York', 'United States', 'Processing'),
(2, 2, CURRENT_TIMESTAMP + INTERVAL '5 days', 'UPS', 'Globex Corporation', '456 Market St', 'San Francisco', 'United States', 'Shipped'),
(3, 1, CURRENT_TIMESTAMP + INTERVAL '10 days', 'DHL', 'Initech LLC', '789 Tech Rd', 'Austin', 'United States', 'Pending');

INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount) VALUES 
(1, 1, 499.99, 2, 0.05),
(1, 2, 89.99, 5, 0.00),
(2, 3, 299.99, 10, 0.10),
(3, 4, 35.50, 20, 0.00);

GRANT USAGE ON SCHEMA public TO report_viewer;
GRANT USAGE ON SCHEMA public TO data_entry_clerk;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_entry_clerk;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_entry_clerk;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

SELECT COUNT(*) FROM regions;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items