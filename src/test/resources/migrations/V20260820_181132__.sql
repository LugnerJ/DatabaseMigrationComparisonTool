DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS report_viewer;
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(12, 2),
    cost_center_code VARCHAR(50) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2),
    commission_pct NUMERIC(3, 2),
    manager_id INT REFERENCES employees(employee_id),
    job_title VARCHAR(100) NOT NULL,
    employment_status VARCHAR(30) DEFAULT 'ACTIVE',
    performance_score INT,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_taxable BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(150) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    unit_cost NUMERIC(10, 2) NOT NULL,
    units_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    supplier_info TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    sales_rep_id INT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address_line1 VARCHAR(150) NOT NULL,
    shipping_address_line2 VARCHAR(150),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(50),
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    internal_notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL,
    fulfillment_status VARCHAR(30) DEFAULT 'UNFULFILLED'
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN internal_tier INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE products ADD COLUMN promotional_tag VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50) DEFAULT 'INVOICE';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON categories TO report_viewer;
GRANT SELECT ON products TO report_viewer;
GRANT SELECT ON orders TO report_viewer;
GRANT SELECT ON order_items TO report_viewer;

INSERT INTO departments (department_name, location, budget, cost_center_code, internal_tier) 
VALUES ('Executive Leadership', 'New York', 5000000.00, 'CC-EXEC-001', 5);

INSERT INTO departments (department_name, location, budget, cost_center_code, internal_tier) 
VALUES ('Research and Development', 'Boston', 2500000.00, 'CC-RND-002', 4);

INSERT INTO departments (department_name, location, budget, cost_center_code, internal_tier) 
VALUES ('Global Sales', 'Chicago', 1500000.00, 'CC-SALES-003', 3);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, commission_pct, job_title, performance_score, emergency_contact)
VALUES (1, 'Jane', 'Doe', 'jane.doe@enterprise.com', '555-0100', '2015-06-01', 150000.00, NULL, 'Chief Executive Officer', 5, 'John Doe');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, commission_pct, manager_id, job_title, performance_score, emergency_contact)
VALUES (2, 'John', 'Smith', 'john.smith@enterprise.com', '555-0101', '2018-03-15', 110000.00, NULL, 1, 'VP of Research', 4, 'Mary Smith');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, salary, commission_pct, manager_id, job_title, performance_score, emergency_contact)
VALUES (3, 'Alice', 'Johnson', 'alice.johnson@enterprise.com', '555-0102', '2020-01-10', 85000.00, 0.15, 1, 'Senior Sales Representative', 5, 'Bob Johnson');

INSERT INTO categories (category_name, description, is_taxable, display_order)
VALUES ('Hardware', 'Physical enterprise hardware devices and peripherals', TRUE, 10);

INSERT INTO categories (category_name, description, is_taxable, display_order)
VALUES ('Software', 'Enterprise software licenses and digital subscriptions', TRUE, 20);

INSERT INTO products (category_id, product_name, sku, unit_price, unit_cost, units_in_stock, reorder_level, weight_kg, dimensions, promotional_tag)
VALUES (1, 'Enterprise Server Blade X100', 'HW-SRV-X100', 2499.99, 1400.00, 45, 10, 12.500, '44x430x700mm', 'Bestseller');

INSERT INTO products (category_id, product_name, sku, unit_price, unit_cost, units_in_stock, reorder_level, weight_kg, dimensions, promotional_tag)
VALUES (2, 'Cloud Database Management System - 1 Core', 'SW-DB-01C', 599.99, 150.00, 500, 50, 0.000, 'Digital Delivery', 'New Release');

INSERT INTO orders (customer_id, sales_rep_id, order_status, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country, freight_charge, discount_amount, tax_amount, payment_method)
VALUES (1001, 3, 'COMPLETED', '123 Tech Parkway', 'Austin', 'TX', '78701', 'USA', 150.00, 50.00, 200.00, 'CREDIT_CARD');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage, line_total, fulfillment_status)
VALUES (1, 1, 2, 2499.99, 0.00, 4999.98, 'FULFILLED');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage, line_total, fulfillment_status)
VALUES (1, 2, 5, 599.99, 5.00, 2849.95, 'FULFILLED');

INSERT INTO audit_log (table_name, operation_type, record_id, old_data, new_data)
VALUES ('products', 'INSERT', 1, NULL, 'Product Enterprise Server Blade X100 created with SKU HW-SRV-X100')