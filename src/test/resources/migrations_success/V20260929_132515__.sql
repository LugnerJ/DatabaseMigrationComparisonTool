DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_read_write;
DROP ROLE IF EXISTS app_reporting;

CREATE ROLE app_read_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporting WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    country VARCHAR(50) DEFAULT 'USA',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL,
    square_footage INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    category VARCHAR(50) NOT NULL,
    weight_lbs NUMERIC(6, 2)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    product_id INT REFERENCES products(product_id),
    quantity_on_hand INT NOT NULL,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(emp_id),
    order_date DATE NOT NULL,
    ship_date DATE,
    status VARCHAR(30) NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00
);

INSERT INTO departments (dept_name, budget) VALUES 
('Sales', 1500000.00),
('Engineering', 3000000.00),
('Marketing', 800000.00),
('Logistics', 1200000.00),
('Human Resources', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES
('John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000.00, 1),
('Jane', 'Smith', 'jane.smith@company.com', '2019-03-12', 95000.00, 2),
('Bob', 'Johnson', 'bob.johnson@company.com', '2021-06-01', 110000.00, 2),
('Alice', 'Williams', 'alice.williams@company.com', '2022-02-10', 65000.00, 3),
('Charlie', 'Brown', 'charlie.brown@company.com', '2018-11-20', 80000.00, 4),
('Diana', 'Prince', 'diana.prince@company.com', '2023-01-05', 55000.00, 5);

INSERT INTO customers (company_name, contact_name, email, phone, country) VALUES
('Acme Corp', 'Wile E. Coyote', 'coyote@acme.com', '555-0199', 'USA'),
('Globex Corporation', 'Hank Scorpio', 'scorpio@globex.com', '555-0288', 'USA'),
('Initech LLC', 'Peter Gibbons', 'pgibbons@initech.com', '555-0377', 'USA'),
('Umbrella Corp', 'Albert Wesker', 'awesker@umbrella.com', '555-0466', 'Canada'),
('Veer Industries', 'Tony Stark', 'tstark@stark.com', '555-0555', 'Germany');

INSERT INTO warehouses (location_name, square_footage) VALUES
('North Warehouse - Chicago', 50000),
('East Warehouse - New York', 75000),
('West Warehouse - Los Angeles', 100000),
('South Warehouse - Houston', 60000);

INSERT INTO products (sku, product_name, unit_price, category, weight_lbs) VALUES
('PROD-001', 'Ergonomic Office Chair', 299.99, 'Furniture', 35.50),
('PROD-002', 'Mechanical Keyboard', 129.99, 'Electronics', 2.20),
('PROD-003', 'Wireless Mouse', 49.99, 'Electronics', 0.40),
('PROD-004', 'Standing Desk', 499.99, 'Furniture', 85.00),
('PROD-005', 'Noise Cancelling Headphones', 199.99, 'Electronics', 1.10),
('PROD-006', 'USB-C Hub', 39.99, 'Electronics', 0.30);

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand) VALUES
(1, 1, 150),
(1, 4, 80),
(2, 2, 400),
(2, 3, 600),
(2, 5, 250),
(3, 1, 100),
(3, 4, 50),
(3, 6, 1000),
(4, 2, 150),
(4, 5, 100);

INSERT INTO orders (customer_id, employee_id, order_date, ship_date, status) VALUES
(1, 1, '2023-10-01', '2023-10-03', 'Shipped'),
(2, 1, '2023-10-02', '2023-10-04', 'Shipped'),
(3, 1, '2023-10-05', NULL, 'Pending'),
(4, 4, '2023-10-06', '2023-10-07', 'Shipped'),
(5, 4, '2023-10-08', NULL, 'Processing');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 5, 299.99, 0.05),
(1, 4, 2, 499.99, 0.10),
(2, 2, 10, 129.99, 0.00),
(2, 3, 15, 49.99, 0.00),
(3, 5, 3, 199.99, 0.00),
(4, 6, 50, 39.99, 0.15),
(5, 1, 1, 299.99, 0.00),
(5, 4, 1, 499.99, 0.00);

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE inventory FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_read_write;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_dept_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_emp_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE warehouses_warehouse_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_inventory_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO app_read_write;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO app_read_write;

GRANT SELECT ON TABLE departments TO app_reporting;
GRANT SELECT ON TABLE employees TO app_reporting;
GRANT SELECT ON TABLE customers TO app_reporting;
GRANT SELECT ON TABLE warehouses TO app_reporting;
GRANT SELECT ON TABLE products TO app_reporting;
GRANT SELECT ON TABLE inventory TO app_reporting;
GRANT SELECT ON TABLE orders TO app_reporting;
GRANT SELECT ON TABLE order_items TO app_reporting;