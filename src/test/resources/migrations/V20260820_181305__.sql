DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_details CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory_items CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS inventory_manager;
DROP USER IF EXISTS sales_analyst;

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER sales_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(12, 2)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2),
    department_id INT REFERENCES departments(department_id),
    job_title VARCHAR(100) NOT NULL,
    performance_score INT
);

CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT REFERENCES product_categories(category_id)
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    category_id INT REFERENCES product_categories(category_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL,
    reorder_level INT NOT NULL,
    discontinued BOOLEAN DEFAULT FALSE,
    last_restocked TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_name VARCHAR(100) NOT NULL,
    contact_title VARCHAR(50),
    address VARCHAR(200),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    phone VARCHAR(50),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    freight NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(200),
    ship_city VARCHAR(100),
    ship_country VARCHAR(100),
    order_status VARCHAR(50) DEFAULT 'Pending'
);

CREATE TABLE order_details (
    order_id INT REFERENCES orders(order_id),
    item_id INT REFERENCES inventory_items(item_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    PRIMARY KEY (order_id, item_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    row_data TEXT
);

INSERT INTO departments (department_name, location_city, budget) VALUES
('Executive', 'New York', 1500000.00),
('Sales', 'Chicago', 800000.00),
('Inventory', 'Dallas', 600000.00),
('Human Resources', 'New York', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title, performance_score) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.com', '2018-03-15', 95000.00, 1, 'Chief Executive Officer', 5),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '2019-06-01', 75000.00, 2, 'Sales Director', 4),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '2020-01-10', 60000.00, 3, 'Inventory Manager', 4),
('Diana', 'Prince', 'diana.prince@enterprise.com', '2021-07-22', 65000.00, 2, 'Sales Representative', 3);

INSERT INTO product_categories (category_name, description, parent_category_id) VALUES
('Electronics', 'Gadgets and electronic devices', NULL),
('Computers', 'Laptops and desktops', 1),
('Office Supplies', 'Paper, pens, and desk accessories', NULL),
('Furniture', 'Chairs, desks, and tables', NULL);

INSERT INTO inventory_items (sku, item_name, category_id, unit_price, stock_quantity, reorder_level) VALUES
('ELEC-LAP-001', 'Pro Laptop 15"', 2, 1200.00, 45, 10),
('ELEC-MOU-002', 'Wireless Mouse', 1, 25.50, 200, 50),
('OFF-PAP-001', 'A4 Copy Paper Ream', 3, 6.00, 500, 100),
('FUR-DESK-001', 'Ergonomic Office Desk', 4, 350.00, 15, 5);

INSERT INTO customers (company_name, contact_name, contact_title, address, city, postal_code, country, phone) VALUES
('Acme Corp', 'John Doe', 'Purchasing Agent', '123 Main St', 'Metropolis', '54321', 'USA', '555-0100'),
('Globex Corporation', 'Jane Smith', 'Manager', '456 Market Rd', 'Gotham', '67890', 'USA', '555-0200'),
('Initech', 'Peter Gibbons', 'Developer', '789 Industrial Pkwy', 'Austin', '78701', 'USA', '555-0300');

INSERT INTO orders (customer_id, employee_id, required_date, shipped_date, freight, ship_name, ship_address, ship_city, ship_country, order_status) VALUES
(1, 4, '2023-01-15', '2023-01-12', 45.00, 'Acme Corp', '123 Main St', 'Metropolis', 'USA', 'Delivered'),
(2, 4, '2023-02-01', '2023-01-28', 12.50, 'Globex Corporation', '456 Market Rd', 'Gotham', 'USA', 'Delivered'),
(3, 2, '2023-03-10', NULL, 120.00, 'Initech', '789 Industrial Pkwy', 'Austin', 'USA', 'Processing');

INSERT INTO order_details (order_id, item_id, unit_price, quantity, discount) VALUES
(1, 1, 1200.00, 1, 0.05),
(1, 2, 25.50, 2, 0.00),
(2, 3, 6.00, 10, 0.10),
(3, 4, 350.00, 2, 0.00);

INSERT INTO audit_logs (table_name, action_type, row_data) VALUES
('departments', 'INSERT', 'Initial department seeds added'),
('employees', 'INSERT', 'Initial executive and staff added'),
('inventory_items', 'INSERT', 'Initial stock items registered');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO db_admin_user;

GRANT SELECT, INSERT, UPDATE ON inventory_items, product_categories TO inventory_manager;
GRANT USAGE, SELECT ON SEQUENCE inventory_items_item_id_seq TO inventory_manager;
GRANT USAGE, SELECT ON SEQUENCE product_categories_category_id_seq TO inventory_manager;

GRANT SELECT ON inventory_items, product_categories, customers TO sales_analyst;
GRANT SELECT, INSERT, UPDATE ON orders, order_details TO sales_analyst;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_analyst;

REVOKE DELETE ON inventory_items FROM inventory_manager;
REVOKE DELETE ON orders FROM sales_analyst;

SELECT current_user, count(*) FROM departments;
SELECT current_user, count(*) FROM inventory_items;
SELECT current_user, count(*) FROM orders