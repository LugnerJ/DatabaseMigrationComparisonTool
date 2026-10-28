DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS backend_app;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS auditor_user;

CREATE USER backend_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(10) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 100000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_name UNIQUE (name),
    CONSTRAINT uq_department_code UNIQUE (code),
    CONSTRAINT chk_department_budget CHECK (budget > 0.00),
    CONSTRAINT chk_department_code_length CHECK (char_length(code) >= 2 AND char_length(code) <= 10)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments(id),
    CONSTRAINT uq_employee_email UNIQUE (email),
    CONSTRAINT chk_employee_salary CHECK (salary >= 30000.00 AND salary <= 500000.00),
    CONSTRAINT chk_employee_email_format CHECK (email ~* '^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,4}$'),
    CONSTRAINT chk_employee_name_not_empty CHECK (char_length(trim(first_name)) > 0 AND char_length(trim(last_name)) > 0)
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL DEFAULT 'United States',
    credit_limit NUMERIC(12, 2) NOT NULL DEFAULT 5000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_customer_email UNIQUE (contact_email),
    CONSTRAINT chk_customer_credit_limit CHECK (credit_limit >= 0.00 AND credit_limit <= 1000000.00),
    CONSTRAINT chk_customer_phone CHECK (phone ~* '^\+?[0-9\s\-()]+$')
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT,
    CONSTRAINT fk_category_parent FOREIGN KEY (parent_category_id) REFERENCES categories(id),
    CONSTRAINT uq_category_name UNIQUE (name),
    CONSTRAINT chk_category_non_self_referencing CHECK (parent_category_id IS NULL OR parent_category_id <> id)
);

CREATE TABLE warehouses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    location VARCHAR(255) NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2) NOT NULL,
    is_refrigerated BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT uq_warehouse_name UNIQUE (name),
    CONSTRAINT chk_warehouse_capacity CHECK (capacity_cubic_meters >= 10.00 AND capacity_cubic_meters <= 100000.00)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    sku VARCHAR(50) NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 3) NOT NULL,
    dimensions VARCHAR(50),
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(id),
    CONSTRAINT uq_product_sku UNIQUE (sku),
    CONSTRAINT chk_product_unit_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_product_weight CHECK (weight_kg > 0.000),
    CONSTRAINT chk_product_sku_format CHECK (sku ~* '^[A-Z]{3}-[0-9]{4}$')
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via VARCHAR(100) NOT NULL,
    freight_cost NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    shipping_address VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(id),
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id) REFERENCES employees(id),
    CONSTRAINT chk_order_freight CHECK (freight_cost >= 0.00),
    CONSTRAINT chk_order_dates CHECK (required_date >= order_date AND (shipped_date IS NULL OR shipped_date >= order_date)),
    CONSTRAINT chk_order_status CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'))
);

CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(4, 3) NOT NULL DEFAULT 0.000,
    CONSTRAINT pk_order_items PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(id),
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_item_discount CHECK (discount >= 0.000 AND discount <= 1.000)
);

CREATE TABLE product_inventory (
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    last_counted_date DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT pk_product_inventory PRIMARY KEY (product_id, warehouse_id),
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(id),
    CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses(id),
    CONSTRAINT chk_inventory_quantity CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_inventory_reorder_level CHECK (reorder_level >= 0)
);

INSERT INTO departments (name, code, budget) VALUES 
('Executive Leadership', 'EXEC', 1250000.00),
('Research and Development', 'RND', 4500000.00),
('Global Sales and Marketing', 'SALES', 3200000.00),
('Operations and Logistics', 'OPS', 2200000.00),
('Customer Success', 'CS', 850000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, metadata) VALUES
(1, 'Jane', 'Doe', 'jane.doe@company.com', '2020-01-15', 180000.00, 'Chief Executive Officer', '{"office": "A-101", "parking_space": 1}'::jsonb),
(2, 'Alice', 'Smith', 'alice.smith@company.com', '2021-03-22', 115000.00, 'Principal Architect', '{"office": "B-204", "languages": ["Go", "Rust", "SQL"]}'::jsonb),
(3, 'Bob', 'Johnson', 'bob.johnson@company.com', '2019-11-01', 95000.00, 'Senior Account Executive', '{"region": "EMEA"}'::jsonb);

INSERT INTO customers (company_name, contact_name, contact_email, phone, address_line1, city, postal_code, country, credit_limit) VALUES
('Acme Corporation', 'John Coyote', 'jcoyote@acme.com', '+1-555-0199', '123 Desert Road', 'Phoenix', '85001', 'United States', 50000.00),
('Globex International', 'Hank Scorpio', 'hscorpio@globex.com', '+1-555-0188', '100 Cypress Creek Blvd', 'Cypress Creek', '97401', 'United States', 120000.00);

INSERT INTO categories (name, description, parent_category_id) VALUES 
('Hardware', 'Physical server and desktop hardware components', NULL),
('Networking', 'Switches, routers, and structural cabling components', NULL);

INSERT INTO categories (name, description, parent_category_id) VALUES 
('Storage Devices', 'Solid state drives, hard disk arrays, and tape backups', 1);

INSERT INTO warehouses (name, location, capacity_cubic_meters, is_refrigerated) VALUES 
('Central Logistics Hub', 'Chicago, IL', 55000.00, FALSE),
('Northern Cold Storage', 'Minneapolis, MN', 12000.00, TRUE);

INSERT INTO products (category_id, sku, name, description, unit_price, weight_kg, dimensions, status) VALUES 
(3, 'STG-4001', 'SSD Ultra Pro 2TB', 'High performance enterprise-grade PCIe Gen4 solid state drive', 299.99, 0.120, '10cm x 7cm x 0.7cm', 'active'),
(2, 'NET-9002', 'Secure Switch 24P', 'Managed 24-port PoE gigabit switch with advanced firewall integration', 899.50, 4.250, '44cm x 25cm x 4.4cm', 'active');

INSERT INTO orders (customer_id, employee_id, order_date, required_date, shipped_date, ship_via, freight_cost, shipping_address, shipping_city, shipping_country, status) VALUES
(1, 3, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP + INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '8 days', 'FedEx Ground', 45.50, '123 Desert Road', 'Phoenix', 'United States', 'Shipped');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 5, 299.99, 0.050),
(1, 2, 2, 899.50, 0.100);

INSERT INTO product_inventory (product_id, warehouse_id, quantity_on_hand, reorder_level) VALUES
(1, 1, 150, 20),
(2, 1, 45, 10);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO backend_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_inventory TO backend_app;

GRANT SELECT ON TABLE departments TO analytics_user;
GRANT SELECT ON TABLE employees TO analytics_user;
GRANT SELECT ON TABLE customers TO analytics_user;
GRANT SELECT ON TABLE categories TO analytics_user;
GRANT SELECT ON TABLE warehouses TO analytics_user;
GRANT SELECT ON TABLE products TO analytics_user;
GRANT SELECT ON TABLE orders TO analytics_user;
GRANT SELECT ON TABLE order_items TO analytics_user;
GRANT SELECT ON TABLE product_inventory TO analytics_user;

GRANT SELECT ON TABLE orders TO auditor_user;
GRANT SELECT ON TABLE order_items TO auditor_user;
GRANT SELECT ON TABLE customers TO auditor_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO backend_app;