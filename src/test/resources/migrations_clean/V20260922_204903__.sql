-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships, and grants permissions
-- Safe to re-run: drops existing objects before creating them again
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS migration_admin_user;
CREATE ROLE migration_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS migration_readwrite_user;
CREATE ROLE migration_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS migration_readonly_user;
CREATE ROLE migration_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_location VARCHAR(150),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL CHECK (budget >= 0),
    department_id INTEGER REFERENCES departments(department_id),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100) NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_email VARCHAR(150),
    phone_number VARCHAR(30),
    country VARCHAR(80),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT NOW(),
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    change_quantity INTEGER NOT NULL,
    change_reason VARCHAR(200),
    changed_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- SECTION 4: SCHEMA-LEVEL PERMISSIONS
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO migration_admin_user;
GRANT USAGE ON SCHEMA public TO migration_readwrite_user;
GRANT USAGE ON SCHEMA public TO migration_readonly_user;

-- ----------------------------------------------------------------------------
-- SECTION 5: TABLE-LEVEL PERMISSIONS FOR ADMIN USER
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON departments TO migration_admin_user;
GRANT ALL PRIVILEGES ON employees TO migration_admin_user;
GRANT ALL PRIVILEGES ON projects TO migration_admin_user;
GRANT ALL PRIVILEGES ON employee_projects TO migration_admin_user;
GRANT ALL PRIVILEGES ON suppliers TO migration_admin_user;
GRANT ALL PRIVILEGES ON products TO migration_admin_user;
GRANT ALL PRIVILEGES ON customers TO migration_admin_user;
GRANT ALL PRIVILEGES ON orders TO migration_admin_user;
GRANT ALL PRIVILEGES ON order_items TO migration_admin_user;
GRANT ALL PRIVILEGES ON inventory_logs TO migration_admin_user;

-- ----------------------------------------------------------------------------
-- SECTION 6: TABLE-LEVEL PERMISSIONS FOR READWRITE USER
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_logs TO migration_readwrite_user;

-- ----------------------------------------------------------------------------
-- SECTION 7: TABLE-LEVEL PERMISSIONS FOR READONLY USER
-- ----------------------------------------------------------------------------

GRANT SELECT ON departments TO migration_readonly_user;
GRANT SELECT ON employees TO migration_readonly_user;
GRANT SELECT ON projects TO migration_readonly_user;
GRANT SELECT ON employee_projects TO migration_readonly_user;
GRANT SELECT ON suppliers TO migration_readonly_user;
GRANT SELECT ON products TO migration_readonly_user;
GRANT SELECT ON customers TO migration_readonly_user;
GRANT SELECT ON orders TO migration_readonly_user;
GRANT SELECT ON order_items TO migration_readonly_user;
GRANT SELECT ON inventory_logs TO migration_readonly_user;

-- ----------------------------------------------------------------------------
-- SECTION 8: SEQUENCE PERMISSIONS
-- ----------------------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly_user;