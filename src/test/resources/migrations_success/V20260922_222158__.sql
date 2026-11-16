DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS reporting_user;
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id INTEGER,
    manager_id INTEGER,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    project_status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_allocated >= 0),
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id),
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES projects (project_id)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INTEGER,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id INTEGER,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','SHIPPED','DELIVERED','CANCELLED','RETURNED')),
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_purchase NUMERIC(10,2) NOT NULL CHECK (unit_price_at_purchase >= 0),
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE employees ADD COLUMN department_notes TEXT;
ALTER TABLE projects ADD COLUMN internal_reference_code VARCHAR(50);
ALTER TABLE products ADD COLUMN supplier_reference VARCHAR(80);
ALTER TABLE customers ADD COLUMN preferred_contact_method VARCHAR(30) DEFAULT 'EMAIL';
ALTER TABLE orders ADD COLUMN shipping_address TEXT;

COMMENT ON TABLE departments IS 'Stores organizational department information and budgets';
COMMENT ON TABLE employees IS 'Stores employee personal and employment information';
COMMENT ON TABLE projects IS 'Stores project metadata and lifecycle status';
COMMENT ON TABLE employee_projects IS 'Association table linking employees to projects with allocation details';
COMMENT ON TABLE categories IS 'Hierarchical product category definitions';
COMMENT ON TABLE products IS 'Catalog of sellable products with pricing and stock';
COMMENT ON TABLE customers IS 'Registered customer records with loyalty tracking';
COMMENT ON TABLE orders IS 'Customer order headers with status and totals';
COMMENT ON TABLE order_items IS 'Line item details for each customer order';
COMMENT ON TABLE audit_log IS 'Generic audit trail for tracked table changes';

GRANT USAGE ON SCHEMA public TO hr_admin, app_readonly, app_readwrite, reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON categories TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite;

GRANT SELECT ON audit_log TO reporting_user;
GRANT SELECT ON audit_log TO hr_admin;
GRANT INSERT ON audit_log TO app_readwrite;
GRANT INSERT ON audit_log TO hr_admin;

REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

REVOKE ALL PRIVILEGES ON departments FROM app_readwrite;
REVOKE ALL PRIVILEGES ON employees FROM app_readwrite;
REVOKE ALL PRIVILEGES ON projects FROM app_readwrite;
REVOKE ALL PRIVILEGES ON employee_projects FROM app_readwrite;

REVOKE ALL PRIVILEGES ON categories FROM hr_admin;
REVOKE ALL PRIVILEGES ON products FROM hr_admin;
REVOKE ALL PRIVILEGES ON customers FROM hr_admin;
REVOKE ALL PRIVILEGES ON orders FROM hr_admin;
REVOKE ALL PRIVILEGES ON order_items FROM hr_admin;