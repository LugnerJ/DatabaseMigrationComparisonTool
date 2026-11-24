DROP DATABASE IF EXISTS corporate_operations_db;
CREATE DATABASE corporate_operations_db;

DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_read_only_role;
CREATE ROLE hr_read_only_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_write_only_role;
CREATE ROLE hr_write_only_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_admin_role;
CREATE ROLE sales_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_read_only_role;
CREATE ROLE sales_read_only_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

COMMIT;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(150),
    annual_budget NUMERIC(16,2) DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) CHECK (salary >= 0),
    department_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0,
    department_id INTEGER,
    status VARCHAR(30) DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100),
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    loyalty_points INTEGER DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INTEGER,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER,
    order_date TIMESTAMP NOT NULL DEFAULT NOW(),
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_address TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data TEXT,
    new_data TEXT
);

COMMIT;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

COMMIT;

REVOKE ALL ON departments, employees, projects, employee_projects FROM hr_read_only_role;
REVOKE ALL ON departments, employees, projects, employee_projects FROM hr_write_only_role;
REVOKE ALL ON customers, categories, products, orders, order_items FROM sales_read_only_role;
REVOKE ALL ON customers, categories, products, orders, order_items FROM sales_admin_role;

GRANT SELECT ON departments, employees, projects, employee_projects, audit_log TO hr_read_only_role;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, employee_projects TO hr_write_only_role;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_write_only_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_write_only_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_write_only_role;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, audit_log TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin_role;

GRANT SELECT ON customers, categories, products, orders, order_items TO sales_read_only_role;

GRANT ALL PRIVILEGES ON customers, categories, products, orders, order_items TO sales_admin_role;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO sales_admin_role;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO sales_admin_role;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO sales_admin_role;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_admin_role;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO sales_admin_role;

COMMIT;

INSERT INTO departments (department_name, location, annual_budget)
VALUES
    ('Human Resources', 'Berlin', 250000.00),
    ('Sales', 'Munich', 500000.00),
    ('Engineering', 'Hamburg', 950000.00),
    ('Marketing', 'Cologne', 300000.00);

INSERT INTO categories (category_name, description)
VALUES
    ('Electronics', 'Devices and gadgets'),
    ('Furniture', 'Office and home furniture'),
    ('Software', 'Digital licenses and subscriptions');

COMMIT;