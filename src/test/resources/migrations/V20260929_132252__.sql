DROP VIEW IF EXISTS product_stock_warning;
DROP VIEW IF EXISTS customer_order_summary;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_writer;
DROP USER IF EXISTS erp_reader;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    cost_center_code VARCHAR(20) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT,
    manager_id INT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150),
    contact_first_name VARCHAR(50) NOT NULL,
    contact_last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(30),
    address_line1 VARCHAR(150) NOT NULL,
    address_line2 VARCHAR(150),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL UNIQUE,
    location_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    capacity_sqft INT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(150) NOT NULL,
    category_id INT,
    unit_price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10,
    lead_time_days INT NOT NULL DEFAULT 5,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT,
    warehouse_id INT,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    bin_location VARCHAR(50),
    last_stock_take TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_product_warehouse UNIQUE (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    freight_cost NUMERIC(10, 2) DEFAULT 0.00,
    ship_name VARCHAR(150),
    ship_address VARCHAR(150),
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(4, 2) DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_order_product UNIQUE (order_id, product_id)
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE categories ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id);
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(category_id);
ALTER TABLE product_inventory ADD CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE product_inventory ADD CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id);

DROP INDEX IF EXISTS idx_employees_dept;
DROP INDEX IF EXISTS idx_employees_email;
DROP INDEX IF EXISTS idx_customers_country;
DROP INDEX IF EXISTS idx_products_sku;
DROP INDEX IF EXISTS idx_inventory_prod;
DROP INDEX IF EXISTS idx_orders_cust;
DROP INDEX IF EXISTS idx_order_items_ord;

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_customers_country ON customers(country);
CREATE INDEX idx_products_sku ON products(product_sku);
CREATE INDEX idx_inventory_prod ON product_inventory(product_id);
CREATE INDEX idx_orders_cust ON orders(customer_id);
CREATE INDEX idx_order_items_ord ON order_items(order_id);

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.company_name,
    c.contact_first_name || ' ' || c.contact_last_name AS contact_name,
    c.email,
    c.country,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.0 - oi.discount)), 0.00) AS total_spend,
    COALESCE(AVG(oi.quantity * oi.unit_price * (1.0 - oi.discount)), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.company_name, c.contact_first_name, c.contact_last_name, c.email, c.country;

CREATE VIEW product_stock_warning AS
SELECT
    p.product_id,
    p.product_sku,
    p.product_name,
    cat.category_name,
    COALESCE(SUM(pi.quantity_on_hand), 0) AS total_stock,
    p.reorder_level,
    p.lead_time_days,
    CASE
        WHEN COALESCE(SUM(pi.quantity_on_hand), 0) <= p.reorder_level THEN 'REORDER_REQUIRED'
        ELSE 'STOCK_OK'
    END AS stock_status,
    COALESCE(SUM(pi.quantity_reserved), 0) AS total_reserved
FROM products p
LEFT JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN product_inventory pi ON p.product_id = pi.product_id
GROUP BY p.product_id, p.product_sku, p.product_name, cat.category_name, p.reorder_level, p.lead_time_days;

GRANT USAGE ON SCHEMA public TO erp_reader, erp_writer, erp_admin;

GRANT SELECT ON departments TO erp_reader;
GRANT SELECT ON employees TO erp_reader;
GRANT SELECT ON customers TO erp_reader;
GRANT SELECT ON categories TO erp_reader;
GRANT SELECT ON warehouses TO erp_reader;
GRANT SELECT ON products TO erp_reader;
GRANT SELECT ON product_inventory TO erp_reader;
GRANT SELECT ON orders TO erp_reader;
GRANT SELECT ON order_items TO erp_reader;
GRANT SELECT ON customer_order_summary TO erp_reader;
GRANT SELECT ON product_stock_warning TO erp_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_inventory TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO erp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO erp_writer;
GRANT SELECT ON customer_order_summary TO erp_writer;
GRANT SELECT ON product_stock_warning TO erp_writer;

GRANT ALL PRIVILEGES ON departments TO erp_admin;
GRANT ALL PRIVILEGES ON employees TO erp_admin;
GRANT ALL PRIVILEGES ON customers TO erp_admin;
GRANT ALL PRIVILEGES ON categories TO erp_admin;
GRANT ALL PRIVILEGES ON warehouses TO erp_admin;
GRANT ALL PRIVILEGES ON products TO erp_admin;
GRANT ALL PRIVILEGES ON product_inventory TO erp_admin;
GRANT ALL PRIVILEGES ON orders TO erp_admin;
GRANT ALL PRIVILEGES ON order_items TO erp_admin;
GRANT ALL PRIVILEGES ON customer_order_summary TO erp_admin;
GRANT ALL PRIVILEGES ON product_stock_warning TO erp_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin;